# CloudSense Support & Complaint Tickets API — Frontend Developer Guide

This document explains how to integrate the **CloudSense Support Ticket System** (`WS_Complain_Raise_Ticket_Function`) into the CloudSense Frontend (User Portal + Admin Dashboard).

It covers **single-issue tickets**, **multi-issue / multi-device tickets**, **batch ticket submission**, **chat messages**, **S3 file attachments**, and **admin status management**.

---

## 1. Base Configuration & Authentication

* **Base URL:** `https://hd20svxcbh.execute-api.us-east-1.amazonaws.com`
* **Protocol:** HTTPS (Amazon API Gateway HTTP API v2)
* **Authorizer:** Cognito JWT Authorizer (`313zup`) on all `/tickets*` routes
* **Error Response Format:** All `4xx` / `5xx` errors return JSON with **`{"error": "..."}`** (note: uses `"error"`, not `"message"`).

### Required Auth Header (All `/tickets*` Endpoints)
```http
Authorization: Bearer <COGNITO_ID_TOKEN>
```
> **Important Rules:**
> 1. Send the **Cognito ID Token** containing valid `sub` and `email` claims (`401` if missing/invalid).
> 2. **Admin Role Check:** Backend recognizes **only** `"Admin"` inside `cognito:groups`. *(Groups like `Support` or `SuperAdmin` are not treated as admin.)*
>    * **Normal User:** Can create tickets, view/reply/upload attachments **only** on their own tickets (`404 Ticket not found` if accessing someone else's ticket).
>    * **Admin (`"Admin"` group):** Can view all users' tickets, filter by status, reply on any ticket, and change ticket status.
> 3. **CORS Note:** API Gateway CORS allows `*` + `https://www.cloudsensevis.com`, while the Lambda response header currently returns `CORS_ORIGIN = https://www.cloudsensevis.com` on actual Lambda responses. Test browser calls on `https://www.cloudsensevis.com` (or ask backend to set `CORS_ORIGIN=*` if testing from `localhost`).

---

## 2. Endpoints Overview

| Method & Path | Purpose | Who Can Call |
| :--- | :--- | :---: |
| `POST /tickets` | Create a ticket (single, multi-issue/device, or batch of `1..25` tickets) | Any Logged-in User |
| `GET /tickets` | List tickets (newest first, cursor pagination) | User (own) / Admin (all) |
| `GET /tickets/{ticketId}` | Get ticket details + full S3 chat/event history + attachment URLs | Owner / Admin |
| `POST /tickets/{ticketId}/attachments/presign` | Get 5-min S3 presigned `PUT` URL to upload image/PDF | Owner / Admin |
| `POST /tickets/{ticketId}/messages` | Add a chat reply + up to 5 uploaded attachments (`CLOSED` blocked) | Owner / Admin |
| `PATCH /tickets/{ticketId}/status` | Update ticket status + optional internal/public note | **Admin Only (`403`)** |

---

## 3. Allowed Constants & Limits

* **`issueType` / `issueTypes` Values:**
  * `"RAIN_GAUGE_ISSUE"`
  * `"DEVICE_OFFLINE"`
  * `"INACCURATE_READINGS"`
  * `"BATTERY_SOLAR_ISSUE"`
  * `"PHYSICAL_DAMAGE"`
  * `"OTHER"` *(requires `customIssue`, max `180` chars; ignored if `"OTHER"` is not selected)*
* **`status` Values:** `"OPEN"`, `"IN_PROGRESS"`, `"WAITING_FOR_USER"`, `"RESOLVED"`, `"CLOSED"`, `"REOPENED"`
* **Limits:**
  * `subject`: `1..180` chars (required)
  * `description`: `1..12000` chars (required)
  * `deviceId` / each `deviceIds` entry: `1..180` chars (max `25` devices per ticket)
  * Batch size (`POST /tickets`): `1..25` tickets per request
  * Attachments per message: max `5` files (`1 byte .. 10 MB`), allowed MIME types: `image/jpeg`, `image/png`, `image/webp`, `application/pdf`

---

## 4. Endpoint Details & Examples

### A. Create Ticket — Single, Multi-Issue, or Batch (`POST /tickets`)

#### Option 1 — Legacy Single Issue / Single Device *(Backward Compatible)*
```json
{
  "subject": "Rain gauge stuck at 0",
  "description": "No rainfall recorded even during heavy rain.",
  "issueType": "RAIN_GAUGE_ISSUE",
  "deviceId": "AWS_101",
  "urgent": false
}
```

#### Option 2 — Single Ticket with Multiple Issues & Multiple Devices *(New)*
Use **`issueTypes`** (array) and optionally **`deviceIds`** (array):
```json
{
  "subject": "Station 101 multiple faults",
  "description": "Station is offline since morning and solar cable is damaged.",
  "issueTypes": ["DEVICE_OFFLINE", "BATTERY_SOLAR_ISSUE", "OTHER"],
  "customIssue": "Solar panel cable cut",
  "deviceIds": ["AWS_101", "AWS_102"],
  "urgent": true
}
```
* **Response (`201 Created`):**
```json
{
  "message": "Ticket created successfully",
  "ticketId": "TKT-2026-A1B2C3D4E5F6",
  "status": "OPEN",
  "issueType": "DEVICE_OFFLINE, BATTERY_SOLAR_ISSUE, OTHER",
  "issueTypes": ["DEVICE_OFFLINE", "BATTERY_SOLAR_ISSUE", "OTHER"],
  "deviceId": "AWS_101, AWS_102",
  "deviceIds": ["AWS_101", "AWS_102"]
}
```
*(Sends confirmation email to user and alert email to `annam.aicloud@gmail.com`.)*

#### Option 3 — Batch Create Multiple Tickets in One Call (`1..25` Tickets) *(New)*
Pass `{"tickets": [ ... ]}` (or a top-level JSON array `[{...}, {...}]`):
```json
{
  "tickets": [
    {
      "subject": "Station 101 offline & battery",
      "description": "No data since 6 AM and voltage dropped.",
      "issueTypes": ["DEVICE_OFFLINE", "BATTERY_SOLAR_ISSUE"],
      "deviceId": "AWS_101",
      "urgent": true
    },
    {
      "subject": "Station 102 wrong temperature",
      "description": "Temperature showing -50C constantly.",
      "issueType": "INACCURATE_READINGS",
      "deviceId": "AWS_102",
      "urgent": false
    }
  ]
}
```
* **Atomic Validation:** All items are validated upfront. If item #2 has an error, the entire request fails with `400` (`"tickets[1]: Invalid issueType: ..."`) and **0** tickets are created.
* **Consolidated Email:** Sends **1 summary email** to the user and **1 summary email** to the support team (avoids email spam).
* **Response (`201 Created`):**
```json
{
  "message": "2 tickets created successfully",
  "count": 2,
  "tickets": [
    {
      "ticketId": "TKT-2026-A1B2C3D4E5F6",
      "status": "OPEN",
      "deviceId": "AWS_101",
      "deviceIds": ["AWS_101"],
      "issueType": "DEVICE_OFFLINE, BATTERY_SOLAR_ISSUE",
      "issueTypes": ["DEVICE_OFFLINE", "BATTERY_SOLAR_ISSUE"]
    },
    {
      "ticketId": "TKT-2026-F6E5D4C3B2A1",
      "status": "OPEN",
      "deviceId": "AWS_102",
      "deviceIds": ["AWS_102"],
      "issueType": "INACCURATE_READINGS",
      "issueTypes": ["INACCURATE_READINGS"]
    }
  ]
}
```

---

### B. List Tickets (`GET /tickets`)
Returns newest-first tickets using DynamoDB GSIs (`CreatedAt` IST descending).

* **Query Parameters:**
  * `limit`: integer `1..100` (default `25`)
  * `nextToken`: cursor from previous response for pagination
  * `status`: *(Admin only)* `"ALL"`, `"OPEN"`, `"IN_PROGRESS"`, `"WAITING_FOR_USER"`, `"RESOLVED"`, `"CLOSED"`, `"REOPENED"`

* **Example Request:**
```http
GET https://hd20svxcbh.execute-api.us-east-1.amazonaws.com/tickets?status=OPEN&limit=25
Authorization: Bearer <COGNITO_ID_TOKEN>
```

* **Example Response (`200 OK`):**
```json
{
  "tickets": [
    {
      "TicketId": "TKT-2026-A1B2C3D4E5F6",
      "EntityType": "TICKET",
      "UserId": "sub-...",
      "UserName": "Customer Name",
      "UserEmail": "user@example.com",
      "Email": "user@example.com",
      "DeviceId": "AWS_101, AWS_102",
      "DeviceIds": ["AWS_101", "AWS_102"],
      "Subject": "Station 101 multiple faults",
      "IssueType": "DEVICE_OFFLINE, BATTERY_SOLAR_ISSUE",
      "IssueTypes": ["DEVICE_OFFLINE", "BATTERY_SOLAR_ISSUE"],
      "Urgent": true,
      "Status": "OPEN",
      "CreatedAt": "2026-12-05 12:15:00",
      "UpdatedAt": "2026-12-05 12:15:00",
      "LastMessageAt": "2026-12-05 12:15:00"
    }
  ],
  "nextToken": null,
  "count": 1
}
```
> **UI Tip:** Render `IssueTypes` (or fallback to `IssueType.split(', ')` for older tickets) as multiple colored badges/chips, and `DeviceIds` (or fallback to `[DeviceId]`) in the Admin & User tables.

---

### C. Get Ticket Details & History (`GET /tickets/{ticketId}`)
Fetches full ticket record + chronological S3 event history (`TICKET_CREATED`, `MESSAGE`, `STATUS_CHANGED`).

* **Optional Query Parameter:** `historyLimit` (`1..500`, default `200`)
* **Response (`200 OK`):**
```json
{
  "ticket": {
    "TicketId": "TKT-2026-A1B2C3D4E5F6",
    "Status": "OPEN",
    "IssueType": "DEVICE_OFFLINE, BATTERY_SOLAR_ISSUE",
    "IssueTypes": ["DEVICE_OFFLINE", "BATTERY_SOLAR_ISSUE"],
    "DeviceId": "AWS_101",
    "DeviceIds": ["AWS_101"]
  },
  "events": [
    {
      "ticketId": "TKT-2026-A1B2C3D4E5F6",
      "eventId": "...",
      "eventType": "TICKET_CREATED",
      "senderName": "Customer Name",
      "senderEmail": "user@example.com",
      "senderRole": "USER",
      "deviceId": "AWS_101",
      "deviceIds": ["AWS_101"],
      "issueType": "DEVICE_OFFLINE, BATTERY_SOLAR_ISSUE",
      "issueTypes": ["DEVICE_OFFLINE", "BATTERY_SOLAR_ISSUE"],
      "message": "Full complaint description...",
      "timestamp": "2026-12-05 12:15:00",
      "attachments": []
    }
  ]
}
```
* For any attachment in an event, the backend automatically attaches a `downloadUrl` (`urlExpiresIn: 900` seconds = 15 mins; images open `inline`, PDFs use `attachment`).

---

### D. Upload Attachment — 2-Step Flow

#### Step 1: Request Presigned URL (`POST /tickets/{ticketId}/attachments/presign`)
```json
{
  "filename": "damaged_solar.jpg",
  "contentType": "image/jpeg",
  "size": 245760
}
```
* **Response (`200 OK`):**
```json
{
  "uploadUrl": "https://ws-support-tickets.s3.amazonaws.com/...",
  "attachment": {
    "attachmentId": "...",
    "key": "tickets/2026/TKT-2026-A1B2C3D4E5F6/attachments/....jpg",
    "filename": "damaged_solar.jpg",
    "contentType": "image/jpeg",
    "maxBytes": 10485760
  },
  "expiresIn": 300
}
```

#### Step 2: Upload Binary File to S3 (`PUT <uploadUrl>`)
* Call `PUT` directly to `uploadUrl` (within `300` seconds) with raw file bytes and **exact headers**:
  * `Content-Type: <same contentType>`
  * `x-amz-server-side-encryption: AES256`
* **Do NOT** send `Authorization: Bearer ...` on the S3 `PUT` call.

---

### E. Add Message / Reply (`POST /tickets/{ticketId}/messages`)
Adds a reply from either the ticket owner (`senderRole: "USER"`) or Admin (`senderRole: "ADMIN"`). Fails with **`409 Conflict`** if ticket status is `"CLOSED"`.

```json
{
  "message": "Attaching photo of the solar panel connector.",
  "attachments": [
    {
      "attachmentId": "...",
      "key": "tickets/2026/TKT-2026-A1B2C3D4E5F6/attachments/....jpg",
      "filename": "damaged_solar.jpg",
      "contentType": "image/jpeg"
    }
  ]
}
```
* `attachments` is optional (max `5` objects; every `key` must start with `tickets/{year}/{ticketId}/attachments/`).
* **Response (`201 Created`):**
```json
{
  "message": "Message added successfully",
  "eventId": "...",
  "timestamp": "2026-12-05 12:30:10"
}
```

---

### F. Update Ticket Status (`PATCH /tickets/{ticketId}/status`) — **Admin Only**
Non-admin callers receive **`403 Forbidden`**. Setting status to **`RESOLVED`** automatically sends an SES resolution email to the ticket owner.

```json
{
  "status": "RESOLVED",
  "note": "Replaced solar cable and confirmed station online."
}
```
* `note` is optional (`<= 2000` chars).
* **Response (`200 OK`):**
```json
{
  "message": "Status updated",
  "ticketId": "TKT-2026-A1B2C3D4E5F6",
  "status": "RESOLVED"
}
```

---

## 5. Quick Frontend Checklist

1. **Multi-Select Issues UI:** Let users select 1 or more issue checkboxes (`ALLOWED_ISSUE_TYPES`) and send `issueTypes: [...]` in `POST /tickets`. Show the `customIssue` input whenever `"OTHER"` is checked.
2. **Multi-Ticket Submission UI:** If the user fills multiple separate complaint cards (e.g., for different stations), send them in one batch call `{"tickets": [...]}` (`1..25` items) so only 1 consolidated confirmation email is sent.
3. **Display Backward Compatibility:** Read `(ticket.IssueTypes ?? ticket.IssueType.split(', '))` and `(ticket.DeviceIds ?? [ticket.DeviceId])` so both old single-issue tickets and new multi-issue/device tickets render cleanly.
4. **Error Parsing:** Always read `response.error` (not `response.message`) on `4xx`/`5xx` responses.
