import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:universal_html/html.dart' as html;

class AudienceUser {
  final String email;
  final String name;

  const AudienceUser({
    required this.email,
    required this.name,
  });

  factory AudienceUser.fromJson(Map<String, dynamic> json) {
    return AudienceUser(
      email: (json['email'] ?? '').toString().trim(),
      name: (json['name'] ?? '').toString().trim(),
    );
  }
}

class AudienceSummary {
  final int totalUnique;
  final int safeCount;
  final int excludedCount;
  final Map<String, int> excludedBreakdown;
  final List<AudienceUser> users;

  const AudienceSummary({
    required this.totalUnique,
    required this.safeCount,
    required this.excludedCount,
    required this.excludedBreakdown,
    required this.users,
  });

  factory AudienceSummary.fromJson(Map<String, dynamic> json) {
    final rawBreakdown = json['excludedBreakdown'];
    final Map<String, int> breakdown = {};
    if (rawBreakdown is Map) {
      rawBreakdown.forEach((k, v) {
        breakdown[k.toString()] = int.tryParse(v.toString()) ?? 0;
      });
    }

    final rawUsers = json['users'];
    final List<AudienceUser> parsedUsers = [];
    if (rawUsers is List) {
      for (final item in rawUsers) {
        if (item is Map) {
          final u = AudienceUser.fromJson(Map<String, dynamic>.from(item));
          if (u.email.isNotEmpty) parsedUsers.add(u);
        }
      }
    }

    return AudienceSummary(
      totalUnique: int.tryParse((json['totalUnique'] ?? 0).toString()) ?? 0,
      safeCount: int.tryParse((json['safeCount'] ?? 0).toString()) ?? 0,
      excludedCount: int.tryParse((json['excludedCount'] ?? 0).toString()) ?? 0,
      excludedBreakdown: breakdown,
      users: parsedUsers,
    );
  }
}

class PresignResult {
  final String uploadUrl;
  final String attachmentS3Bucket;
  final String attachmentS3Key;
  final String attachmentFilename;
  final int expiresIn;

  const PresignResult({
    required this.uploadUrl,
    required this.attachmentS3Bucket,
    required this.attachmentS3Key,
    required this.attachmentFilename,
    required this.expiresIn,
  });

  factory PresignResult.fromJson(Map<String, dynamic> json) {
    return PresignResult(
      uploadUrl: (json['uploadUrl'] ?? '').toString(),
      attachmentS3Bucket: (json['attachmentS3Bucket'] ?? '').toString(),
      attachmentS3Key: (json['attachmentS3Key'] ?? '').toString(),
      attachmentFilename: (json['attachmentFilename'] ?? '').toString(),
      expiresIn: int.tryParse((json['expiresIn'] ?? 300).toString()) ?? 300,
    );
  }
}

class EmailCampaign {
  final String campaignId;
  final String subject;
  final String targetGroup;
  final String status;
  final int totalRecipients;
  final int sentCount;
  final int failedCount;
  final String? attachmentS3Key;
  final String? attachmentFilename;
  final String? createdBy;
  final String? createdAt;
  final String? updatedAt;
  final String? completedAt;

  const EmailCampaign({
    required this.campaignId,
    required this.subject,
    required this.targetGroup,
    required this.status,
    required this.totalRecipients,
    required this.sentCount,
    required this.failedCount,
    this.attachmentS3Key,
    this.attachmentFilename,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
    this.completedAt,
  });

  int get progressPercent {
    if (totalRecipients <= 0) return status.toUpperCase() == 'COMPLETED' ? 100 : 0;
    final pct = (((sentCount + failedCount) / totalRecipients) * 100).round();
    return pct.clamp(0, 100);
  }

  double get progressFraction {
    if (totalRecipients <= 0) return status.toUpperCase() == 'COMPLETED' ? 1.0 : 0.0;
    return ((sentCount + failedCount) / totalRecipients).clamp(0.0, 1.0);
  }

  factory EmailCampaign.fromJson(Map<String, dynamic> json) {
    return EmailCampaign(
      campaignId: (json['campaignId'] ?? '').toString(),
      subject: (json['subject'] ?? '').toString(),
      targetGroup: (json['targetGroup'] ?? '').toString(),
      status: (json['status'] ?? 'SENDING').toString(),
      totalRecipients: int.tryParse((json['totalRecipients'] ?? 0).toString()) ?? 0,
      sentCount: int.tryParse((json['sentCount'] ?? 0).toString()) ?? 0,
      failedCount: int.tryParse((json['failedCount'] ?? 0).toString()) ?? 0,
      attachmentS3Key: json['attachmentS3Key']?.toString(),
      attachmentFilename: json['attachmentFilename']?.toString(),
      createdBy: json['createdBy']?.toString(),
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
      completedAt: json['completedAt']?.toString(),
    );
  }
}

class EmailCampaignService {
  static const String baseUrl = 'https://j9fawr4dab.execute-api.us-east-1.amazonaws.com';
  static const int maxAttachmentBytes = 7340032; // 7 MB max per docs

  static Future<String> _getIdToken() async {
    final session = await Amplify.Auth.fetchAuthSession();
    if (session is CognitoAuthSession) {
      final token = session.userPoolTokensResult.value.idToken.raw;
      if (token.isNotEmpty) return token;
    }
    throw Exception('Authentication required. Please sign in again.');
  }

  static Future<Map<String, String>> _authHeaders() async {
    final token = await _getIdToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  static String _extractError(http.Response resp) {
    String detail = '';
    try {
      final decoded = jsonDecode(resp.body);
      if (decoded is Map) {
        detail = (decoded['message'] ?? decoded['error'] ?? '').toString();
      }
    } catch (_) {}
    if (resp.statusCode == 401) {
      return detail.isNotEmpty ? detail : 'Unauthorized (401): Please sign in again.';
    }
    if (resp.statusCode == 403) {
      return detail.isNotEmpty ? detail : 'Forbidden (403): Admin Cognito group required.';
    }
    if (resp.statusCode == 404) {
      return detail.isNotEmpty ? detail : 'Not found (404).';
    }
    return detail.isNotEmpty ? detail : 'HTTP ${resp.statusCode}: ${resp.body}';
  }

  /// GET /campaigns/audience
  static Future<AudienceSummary> fetchAudience({bool includeUsers = true}) async {
    final headers = await _authHeaders();
    final uri = Uri.parse(
      '$baseUrl/campaigns/audience${includeUsers ? '?includeUsers=true' : ''}',
    );
    final resp = await http.get(uri, headers: headers).timeout(const Duration(seconds: 25));
    if (resp.statusCode != 200) {
      throw Exception(_extractError(resp));
    }
    final data = jsonDecode(resp.body) as Map<String, dynamic>;
    return AudienceSummary.fromJson(data);
  }

  /// POST /campaigns/presign
  static Future<PresignResult> presignAttachment({
    required String filename,
    required String contentType,
    required int size,
  }) async {
    if (size < 1 || size > maxAttachmentBytes) {
      throw Exception('Attachment size must be between 1 byte and 7 MB.');
    }
    final headers = await _authHeaders();
    final resp = await http
        .post(
          Uri.parse('$baseUrl/campaigns/presign'),
          headers: headers,
          body: jsonEncode({
            'filename': filename,
            'contentType': contentType,
            'size': size,
          }),
        )
        .timeout(const Duration(seconds: 20));
    if (resp.statusCode != 200) {
      throw Exception(_extractError(resp));
    }
    final data = jsonDecode(resp.body) as Map<String, dynamic>;
    return PresignResult.fromJson(data);
  }

  /// Step 2: PUT file directly to S3 presigned URL with AES256 encryption header.
  static Future<void> uploadAttachmentToS3({
    required String uploadUrl,
    required String contentType,
    required Uint8List bytes,
  }) async {
    if (kIsWeb) {
      final completer = Completer<int>();
      final xhr = html.HttpRequest();
      xhr.open('PUT', uploadUrl, async: true);
      xhr.setRequestHeader('Content-Type', contentType);
      xhr.setRequestHeader('x-amz-server-side-encryption', 'AES256');
      xhr.onLoad.listen((_) {
        if (!completer.isCompleted) completer.complete(xhr.status ?? 0);
      });
      xhr.onError.listen((_) {
        if (!completer.isCompleted) completer.complete(xhr.status ?? 0);
      });
      xhr.send(html.Blob([bytes], contentType));
      final status = await completer.future.timeout(const Duration(seconds: 45));
      if (status < 200 || status >= 300) {
        throw Exception('S3 attachment upload failed (HTTP $status).');
      }
      return;
    }

    final resp = await http
        .put(
          Uri.parse(uploadUrl),
          headers: {
            'Content-Type': contentType,
            'x-amz-server-side-encryption': 'AES256',
          },
          body: bytes,
        )
        .timeout(const Duration(seconds: 45));
    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      throw Exception('S3 attachment upload failed (HTTP ${resp.statusCode}).');
    }
  }

  /// POST /campaigns/send
  static Future<EmailCampaign> sendCampaign({
    required String subject,
    required String htmlBody,
    String? textBody,
    required String targetGroup,
    List<String>? recipients,
    List<String>? testEmails,
    String? ctaLabel,
    String? ctaUrl,
    bool rawHtml = false,
    String? attachmentS3Bucket,
    String? attachmentS3Key,
    String? attachmentFilename,
  }) async {
    final headers = await _authHeaders();
    final payload = <String, dynamic>{
      'subject': subject.trim(),
      'htmlBody': htmlBody,
      if (textBody != null && textBody.trim().isNotEmpty) 'textBody': textBody.trim(),
      'targetGroup': targetGroup,
      if (recipients != null && recipients.isNotEmpty) 'recipients': recipients,
      if (testEmails != null && testEmails.isNotEmpty) 'testEmails': testEmails,
      if (ctaLabel != null && ctaLabel.trim().isNotEmpty) 'ctaLabel': ctaLabel.trim(),
      if (ctaUrl != null && ctaUrl.trim().isNotEmpty) 'ctaUrl': ctaUrl.trim(),
      if (rawHtml) 'rawHtml': true,
      if (attachmentS3Bucket != null && attachmentS3Bucket.isNotEmpty)
        'attachmentS3Bucket': attachmentS3Bucket,
      if (attachmentS3Key != null && attachmentS3Key.isNotEmpty)
        'attachmentS3Key': attachmentS3Key,
      if (attachmentFilename != null && attachmentFilename.isNotEmpty)
        'attachmentFilename': attachmentFilename,
    };

    final resp = await http
        .post(
          Uri.parse('$baseUrl/campaigns/send'),
          headers: headers,
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 25));

    if (resp.statusCode != 202 && resp.statusCode != 200) {
      throw Exception(_extractError(resp));
    }

    final data = jsonDecode(resp.body) as Map<String, dynamic>;
    return EmailCampaign(
      campaignId: (data['campaignId'] ?? '').toString(),
      subject: subject.trim(),
      targetGroup: targetGroup,
      status: (data['status'] ?? 'SENDING').toString(),
      totalRecipients: int.tryParse((data['totalRecipients'] ?? 0).toString()) ?? 0,
      sentCount: 0,
      failedCount: 0,
      attachmentS3Key: attachmentS3Key,
      attachmentFilename: attachmentFilename,
    );
  }

  /// GET /campaigns/{campaignId}
  static Future<EmailCampaign> getCampaignProgress(String campaignId) async {
    final headers = await _authHeaders();
    final resp = await http
        .get(Uri.parse('$baseUrl/campaigns/${Uri.encodeComponent(campaignId)}'), headers: headers)
        .timeout(const Duration(seconds: 20));
    if (resp.statusCode != 200) {
      throw Exception(_extractError(resp));
    }
    final data = jsonDecode(resp.body) as Map<String, dynamic>;
    final campaignJson = data['campaign'] is Map
        ? Map<String, dynamic>.from(data['campaign'] as Map)
        : data;
    return EmailCampaign.fromJson(campaignJson);
  }

  /// GET /campaigns
  static Future<List<EmailCampaign>> listCampaigns() async {
    final headers = await _authHeaders();
    final resp = await http
        .get(Uri.parse('$baseUrl/campaigns'), headers: headers)
        .timeout(const Duration(seconds: 20));
    if (resp.statusCode != 200) {
      throw Exception(_extractError(resp));
    }
    final data = jsonDecode(resp.body) as Map<String, dynamic>;
    final raw = data['campaigns'];
    if (raw is! List) return [];
    return raw
        .whereType<Map>()
        .map((e) => EmailCampaign.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
