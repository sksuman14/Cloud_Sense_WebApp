import 'dart:convert';
import 'package:http/http.dart' as http;

/// Represents a Device ID Copy / Migration job returned by
/// `POST /device-migration` and `GET /device-migration/{migrationId}`.
class DeviceMigrationJob {
  final String migrationId;
  final String status; // IN_PROGRESS, COMPLETED, COMPLETED_WITH_ERRORS, FAILED
  final bool includeHistory;
  final String? mode; // full | partial
  final String? oldDeviceId;
  final String? newDeviceId;
  final String? tableName;
  final String? stage;
  final String? message;
  final String? error;
  final int copiedCount;
  final int alreadyCopiedCount;
  final int conflictCount;
  final int skippedCount;
  final int failedCount;
  final int s3CopiedCount;
  final int s3AlreadyCopiedCount;
  final int s3SkippedCount;
  final int s3FailedCount;

  const DeviceMigrationJob({
    required this.migrationId,
    required this.status,
    required this.includeHistory,
    this.mode,
    this.oldDeviceId,
    this.newDeviceId,
    this.tableName,
    this.stage,
    this.message,
    this.error,
    this.copiedCount = 0,
    this.alreadyCopiedCount = 0,
    this.conflictCount = 0,
    this.skippedCount = 0,
    this.failedCount = 0,
    this.s3CopiedCount = 0,
    this.s3AlreadyCopiedCount = 0,
    this.s3SkippedCount = 0,
    this.s3FailedCount = 0,
  });

  bool get isTerminal =>
      status == 'COMPLETED' ||
      status == 'COMPLETED_WITH_ERRORS' ||
      status == 'FAILED';

  factory DeviceMigrationJob.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic v) {
      if (v is int) return v;
      return int.tryParse(v?.toString() ?? '0') ?? 0;
    }

    return DeviceMigrationJob(
      migrationId: (json['migrationId'] ?? '').toString(),
      status: (json['status'] ?? 'IN_PROGRESS').toString().toUpperCase(),
      includeHistory: json['includeHistory'] is bool
          ? json['includeHistory'] as bool
          : json['includeHistory']?.toString().toLowerCase() == 'true',
      mode: json['mode']?.toString(),
      oldDeviceId: json['oldDeviceId']?.toString(),
      newDeviceId: json['newDeviceId']?.toString(),
      tableName: json['tableName']?.toString(),
      stage: json['stage']?.toString(),
      message: json['message']?.toString(),
      error: json['error']?.toString(),
      copiedCount: parseInt(json['copiedCount']),
      alreadyCopiedCount: parseInt(json['alreadyCopiedCount']),
      conflictCount: parseInt(json['conflictCount']),
      skippedCount: parseInt(json['skippedCount']),
      failedCount: parseInt(json['failedCount']),
      s3CopiedCount: parseInt(json['s3CopiedCount']),
      s3AlreadyCopiedCount: parseInt(json['s3AlreadyCopiedCount']),
      s3SkippedCount: parseInt(json['s3SkippedCount']),
      s3FailedCount: parseInt(json['s3FailedCount']),
    );
  }
}

/// Client for the CloudSense Device ID Copy API (`ypcjreunu9`).
class DeviceMigrationService {
  static const String baseUrl =
      'https://ypcjreunu9.execute-api.us-east-1.amazonaws.com';

  static String deriveNewTopic(String topic, String newDeviceId) {
    final cleanTopic = topic.contains('#')
        ? topic.split('#').last.trim()
        : topic.trim();
    final cleanNew = newDeviceId.trim();
    if (cleanTopic.isEmpty || cleanNew.isEmpty) return cleanTopic;
    final newSuffix = cleanNew.contains('_') ? cleanNew.split('_').last.trim() : cleanNew;
    final lastSlash = cleanTopic.lastIndexOf('/');
    if (lastSlash != -1) {
      return '${cleanTopic.substring(0, lastSlash + 1)}$newSuffix';
    }
    return newSuffix;
  }

  /// Submits a new Device ID copy request via `POST /device-migration`.
  static Future<DeviceMigrationJob> submitMigration({
    required String oldDeviceId,
    required String newDeviceId,
    required String topic,
    String? newTopic,
    required bool includeHistory,
    String? mode, // 'full' or 'partial' (only when includeHistory == true)
    String? startdate, // only when mode == 'partial'
    String? enddate, // only when mode == 'partial'
  }) async {
    final cleanOld = oldDeviceId.trim();
    final cleanNew = newDeviceId.trim();
    final cleanTopic = topic.contains('#')
        ? topic.split('#').last.trim()
        : topic.trim();

    if (cleanOld.isEmpty || cleanNew.isEmpty || cleanTopic.isEmpty) {
      throw Exception('Old Device ID, New Device ID, and Topic are required.');
    }
    if (cleanOld == cleanNew) {
      throw Exception('Old Device ID and New Device ID must be different.');
    }
    final topicLast = cleanTopic.split('/').last.trim();
    final oldSuffix = cleanOld.split('_').last.trim();
    final topicMatches = cleanTopic.endsWith(cleanOld) ||
        (topicLast.isNotEmpty && oldSuffix.isNotEmpty && topicLast == oldSuffix);
    if (!topicMatches) {
      throw Exception('The topic ("$cleanTopic") must end with "$cleanOld" or "$oldSuffix".');
    }

    final resolvedNewTopic = (newTopic != null && newTopic.trim().isNotEmpty)
        ? (newTopic.contains('#') ? newTopic.split('#').last.trim() : newTopic.trim())
        : deriveNewTopic(cleanTopic, cleanNew);

    final Map<String, dynamic> payload = {
      'oldDeviceId': cleanOld,
      'newDeviceId': cleanNew,
      'topic': cleanTopic,
      'newTopic': resolvedNewTopic,
      'includeHistory': includeHistory,
    };

    if (includeHistory) {
      final cleanMode = (mode ?? '').trim().toLowerCase();
      if (cleanMode != 'full' && cleanMode != 'partial') {
        throw Exception('Mode must be "full" or "partial" when history is included.');
      }
      payload['mode'] = cleanMode;

      if (cleanMode == 'partial') {
        final cleanStart = (startdate ?? '').trim();
        final cleanEnd = (enddate ?? '').trim();
        if (cleanStart.isEmpty || cleanEnd.isEmpty) {
          throw Exception('Start date and end date are required for partial history.');
        }
        payload['startdate'] = cleanStart;
        payload['enddate'] = cleanEnd;
      }
    }

    final res = await http
        .post(
          Uri.parse('$baseUrl/device-migration'),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 25));

    Map<String, dynamic> data = {};
    try {
      data = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (_) {
      data = {'raw': res.body};
    }

    if (res.statusCode >= 200 && res.statusCode < 300) {
      return DeviceMigrationJob.fromJson(data);
    }

    final errMsg = data['error'] ??
        data['message'] ??
        'HTTP ${res.statusCode}: ${res.body}';
    throw Exception(errMsg.toString());
  }

  /// Fetches job status & counters via `GET /device-migration/{migrationId}`.
  static Future<DeviceMigrationJob> getMigrationStatus(String migrationId) async {
    final encodedId = Uri.encodeComponent(migrationId.trim());
    final res = await http
        .get(
          Uri.parse('$baseUrl/device-migration/$encodedId'),
          headers: {'Accept': 'application/json'},
        )
        .timeout(const Duration(seconds: 20));

    Map<String, dynamic> data = {};
    try {
      data = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (_) {
      data = {'raw': res.body};
    }

    if (res.statusCode >= 200 && res.statusCode < 300) {
      return DeviceMigrationJob.fromJson(data);
    }

    final errMsg = data['error'] ??
        data['message'] ??
        'HTTP ${res.statusCode}: ${res.body}';
    throw Exception(errMsg.toString());
  }
}
