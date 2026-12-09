import 'dart:async';
import 'dart:convert';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_sense_webapp/src/utils/prefix_mapping.dart';

class AdminNotificationSummary {
  final int offline;
  final int recovered;
  final int weakSignal;
  final int battery;
  final int critical;

  const AdminNotificationSummary({
    this.offline = 0,
    this.recovered = 0,
    this.weakSignal = 0,
    this.battery = 0,
    this.critical = 0,
  });

  factory AdminNotificationSummary.fromJson(Map<String, dynamic> json) {
    return AdminNotificationSummary(
      offline: int.tryParse((json['offline'] ?? 0).toString()) ?? 0,
      recovered: int.tryParse((json['recovered'] ?? 0).toString()) ?? 0,
      weakSignal: int.tryParse((json['weakSignal'] ?? 0).toString()) ?? 0,
      battery: int.tryParse((json['battery'] ?? 0).toString()) ?? 0,
      critical: int.tryParse((json['critical'] ?? 0).toString()) ?? 0,
    );
  }
}

class AdminNotificationItem {
  final String notificationId;
  final String sortKey;
  final String deviceIdTopic;
  final String deviceId;
  final String alertType;
  final String severity;
  final String state;
  final String district;
  final String city;
  final String title;
  final String message;
  final Map<String, dynamic> metrics;
  final String createdAt;
  bool isRead;

  AdminNotificationItem({
    required this.notificationId,
    required this.sortKey,
    required this.deviceIdTopic,
    required this.deviceId,
    required this.alertType,
    required this.severity,
    required this.state,
    required this.district,
    required this.city,
    required this.title,
    required this.message,
    required this.metrics,
    required this.createdAt,
    required this.isRead,
  });

  factory AdminNotificationItem.fromJson(Map<String, dynamic> json) {
    final rawMetrics = json['metrics'];
    return AdminNotificationItem(
      notificationId: (json['notificationId'] ?? '').toString(),
      sortKey: (json['sortKey'] ?? '').toString(),
      deviceIdTopic: (json['deviceIdTopic'] ?? '').toString(),
      deviceId: (json['deviceId'] ?? '').toString(),
      alertType: (json['alertType'] ?? '').toString(),
      severity: (json['severity'] ?? 'INFO').toString().toUpperCase(),
      state: (json['state'] ?? '').toString(),
      district: (json['district'] ?? '').toString(),
      city: (json['city'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      message: (json['message'] ?? '').toString(),
      metrics: rawMetrics is Map ? Map<String, dynamic>.from(rawMetrics) : const {},
      createdAt: (json['createdAt'] ?? '').toString(),
      isRead: json['isRead'] == true,
    );
  }
}

/// Manages Internal Admin Fleet Notifications & Role-Aware FCM Registration
/// via `https://o24r1vgega.execute-api.us-east-1.amazonaws.com`.
class AdminNotificationService extends ChangeNotifier {
  static final AdminNotificationService _instance = AdminNotificationService._internal();
  factory AdminNotificationService() => _instance;
  AdminNotificationService._internal();

  static const String baseUrl = 'https://o24r1vgega.execute-api.us-east-1.amazonaws.com';

  /// Resolves the canonical internal sensor name (e.g. `WJ023`, `NA013`) from
  /// `deviceId` and `deviceIdTopic`.
  static String resolveSensorName(String deviceId, String deviceIdTopic) {
    final topic = deviceIdTopic.trim();
    String? sensorName = DevicePrefixUtils.getSensorNameFromTopic(topic);
    if ((sensorName == null || sensorName.isEmpty) && topic.contains('#')) {
      final topicPath = topic.split('#').sublist(1).join('#');
      if (topicPath.isNotEmpty) {
        final resolved = DevicePrefixUtils.resolveSensorName(deviceId, topicPath);
        if (resolved.isNotEmpty) sensorName = resolved;
      }
    }
    if ((sensorName == null || sensorName.isEmpty) &&
        topic.contains('WS/SSMet_0126') &&
        deviceId.isNotEmpty) {
      sensorName = 'WJ${deviceId.padLeft(3, '0')}';
    }
    return (sensorName != null && sensorName.isNotEmpty) ? sensorName : deviceId;
  }

  /// Replaces a raw numeric `deviceId` in a notification title with its full
  /// user-facing display name (e.g. `NA-013`, `ANNAM-05`).
  static String formatNotificationTitle(
    String title,
    String deviceId,
    String deviceIdTopic,
  ) {
    final sensorName = resolveSensorName(deviceId, deviceIdTopic);
    final displayName = DevicePrefixUtils.toAnnamDisplayName(sensorName);
    if (displayName.isEmpty || deviceId.isEmpty || displayName == deviceId) {
      return title;
    }
    final pattern = RegExp(': ${RegExp.escape(deviceId)}(?=\\s|\$|\\()');
    if (pattern.hasMatch(title)) {
      return title.replaceFirst(pattern, ': $displayName');
    }
    return '$title ($displayName)';
  }

  /// Builds route arguments for `/admin/devicegraph`, or `null` if no device ID.
  static ({String deviceName, String sequentialName})? buildDeviceGraphTarget(
    String deviceId,
    String deviceIdTopic,
  ) {
    final targetDeviceName = resolveSensorName(deviceId, deviceIdTopic);
    if (targetDeviceName.isEmpty) return null;
    final topic = deviceIdTopic.trim();
    final mapping = DevicePrefixUtils.mapCategoryAndPrefix(
      topic.contains('WS/SSMet_0126') ? topic : '0#$topic',
    );
    return (deviceName: targetDeviceName, sequentialName: mapping.category);
  }

  bool _isAdminUser = false;
  bool _isLoading = false;
  String? _error;
  int _unreadCount = 0;
  AdminNotificationSummary _summary = const AdminNotificationSummary();
  List<AdminNotificationItem> _notifications = [];
  Set<String>? _dismissedIds;
  Set<String> get _safeDismissedIds => _dismissedIds ??= <String>{};
  String? _loadedDismissedKey;
  Timer? _pollTimer;

  Future<String> _getDismissedStorageKey() async {
    final prefs = await SharedPreferences.getInstance();
    final email = (prefs.getString('email') ?? 'default').trim().toLowerCase();
    return 'dismissed_admin_notifs_$email';
  }

  Future<void> _loadDismissedIds() async {
    final key = await _getDismissedStorageKey();
    if (_loadedDismissedKey == key) return;
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(key) ?? const <String>[];
    _safeDismissedIds
      ..clear()
      ..addAll(saved);
    _loadedDismissedKey = key;
  }

  /// Hides a notification from the current user's feed (persisted locally per
  /// admin email in SharedPreferences) and marks it read on the backend if unread.
  Future<void> dismissNotification(AdminNotificationItem item) async {
    await _loadDismissedIds();
    final id = item.notificationId;
    if (id.isNotEmpty) {
      final dismissed = _safeDismissedIds;
      dismissed.add(id);
      final prefs = await SharedPreferences.getInstance();
      final key = _loadedDismissedKey ?? await _getDismissedStorageKey();
      // Keep the stored list bounded (latest 500 dismissed IDs)
      final list = dismissed.length > 500
          ? dismissed.skip(dismissed.length - 500).toList()
          : dismissed.toList();
      await prefs.setStringList(key, list);
    }

    _notifications.removeWhere((n) => n.notificationId == id && n.sortKey == item.sortKey);
    if (!item.isRead && _unreadCount > 0) {
      _unreadCount--;
    }
    notifyListeners();

    if (!item.isRead && id.isNotEmpty) {
      await markAsRead([id]);
    }
  }

  bool get isAdminUser => _isAdminUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get unreadCount => _unreadCount;
  AdminNotificationSummary get summary => _summary;
  List<AdminNotificationItem> get notifications => List.unmodifiable(_notifications);

  Future<String?> _getIdToken({bool forceRefresh = false}) async {
    try {
      final session = await Amplify.Auth.fetchAuthSession(
        options: forceRefresh
            ? const FetchAuthSessionOptions(forceRefresh: true)
            : null,
      );
      if (session is CognitoAuthSession) {
        final raw = session.userPoolTokensResult.value.idToken.raw;
        if (raw.isNotEmpty) return raw;
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[AdminNotifications] Token fetch error: $e');
    }
    return null;
  }

  bool _hasAdminGroupClaim(String token) {
    try {
      final parts = token.split('.');
      if (parts.length >= 2) {
        final normalized = base64Url.normalize(parts[1]);
        final payload = utf8.decode(base64Url.decode(normalized));
        final claims = jsonDecode(payload) as Map<String, dynamic>;
        final rawGroups = claims['cognito:groups'];
        List<String> groups = [];
        if (rawGroups is List) {
          groups = rawGroups.map((g) => g.toString()).toList();
        } else if (rawGroups is String) {
          groups = rawGroups.split(',').map((g) => g.trim()).toList();
        }
        return groups.contains('Admin');
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[AdminNotifications] JWT decode error: $e');
    }
    return false;
  }

  /// Checks Cognito ID Token `cognito:groups` claim for `"Admin"`.
  /// If not found in the cached token, forces a session refresh once so newly
  /// assigned group memberships (or mobile cached tokens) are picked up.
  Future<bool> checkCognitoAdminGroup() async {
    String? token = await _getIdToken();
    if (token == null || token.isEmpty) {
      token = await _getIdToken(forceRefresh: true);
    }
    if (token == null || token.isEmpty) {
      _setAdminState(false);
      return false;
    }

    bool isAdmin = _hasAdminGroupClaim(token);
    if (!isAdmin) {
      final refreshed = await _getIdToken(forceRefresh: true);
      if (refreshed != null && refreshed.isNotEmpty) {
        isAdmin = _hasAdminGroupClaim(refreshed);
      }
    }
    _setAdminState(isAdmin);
    return isAdmin;
  }

  void _setAdminState(bool value) {
    if (_isAdminUser != value) {
      _isAdminUser = value;
      if (!value) {
        _unreadCount = 0;
        _notifications = [];
        _summary = const AdminNotificationSummary();
        stopPolling();
      }
      notifyListeners();
    }
  }

  /// Initializes admin check and starts 90-second polling if user is in `Admin` group.
  Future<void> initAndStartPolling() async {
    final isAdmin = await checkCognitoAdminGroup();
    if (!isAdmin) return;
    await fetchNotifications();
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(seconds: 90), (_) {
      fetchNotifications(silent: true);
    });
  }

  void stopPolling() {
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  /// GET /notifications
  Future<void> fetchNotifications({
    int limit = 30,
    String? alertType,
    String? severity,
    String? state,
    bool unreadOnly = false,
    bool silent = false,
  }) async {
    if (!_isAdminUser) {
      final isAdmin = await checkCognitoAdminGroup();
      if (!isAdmin) return;
    }

    final token = await _getIdToken();
    if (token == null) return;

    if (!silent) {
      _isLoading = true;
      _error = null;
      notifyListeners();
    }

    try {
      final params = <String, String>{
        'limit': limit.clamp(1, 100).toString(),
        if (alertType != null && alertType.isNotEmpty) 'alertType': alertType,
        if (severity != null && severity.isNotEmpty) 'severity': severity,
        if (state != null && state.isNotEmpty) 'state': state,
        if (unreadOnly) 'unreadOnly': 'true',
      };

      final uri = Uri.parse('$baseUrl/notifications').replace(queryParameters: params);
      final resp = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ).timeout(const Duration(seconds: 20));

      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body) as Map<String, dynamic>;
        _unreadCount = int.tryParse((data['unreadCount'] ?? 0).toString()) ?? 0;
        if (data['summary'] is Map) {
          _summary = AdminNotificationSummary.fromJson(
            Map<String, dynamic>.from(data['summary'] as Map),
          );
        }
        await _loadDismissedIds();
        final rawList = data['notifications'];
        if (rawList is List) {
          _notifications = rawList
              .whereType<Map>()
              .map((e) => AdminNotificationItem.fromJson(Map<String, dynamic>.from(e)))
              .where((item) => item.notificationId.isEmpty || !_safeDismissedIds.contains(item.notificationId))
              .toList();
        }
        _error = null;
      } else if (resp.statusCode == 403) {
        _setAdminState(false);
      } else {
        _error = 'Failed to load notifications (HTTP ${resp.statusCode})';
      }
    } catch (e) {
      if (!silent) _error = 'Failed to load notifications: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// PATCH /notifications/read (specific IDs)
  Future<void> markAsRead(List<String> notificationIds) async {
    if (notificationIds.isEmpty) return;
    final token = await _getIdToken();
    if (token == null) return;

    try {
      final resp = await http
          .patch(
            Uri.parse('$baseUrl/notifications/read'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
            body: jsonEncode({'notificationIds': notificationIds}),
          )
          .timeout(const Duration(seconds: 15));

      if (resp.statusCode == 200) {
        int decremented = 0;
        for (final item in _notifications) {
          if (notificationIds.contains(item.notificationId) && !item.isRead) {
            item.isRead = true;
            decremented++;
          }
        }
        _unreadCount = (_unreadCount - decremented).clamp(0, 9999);
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[AdminNotifications] markAsRead error: $e');
    }
  }

  /// PATCH /notifications/read (markAll: true)
  Future<void> markAllAsRead() async {
    final token = await _getIdToken();
    if (token == null) return;

    try {
      final resp = await http
          .patch(
            Uri.parse('$baseUrl/notifications/read'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
            body: jsonEncode({'markAll': true}),
          )
          .timeout(const Duration(seconds: 15));

      if (resp.statusCode == 200) {
        for (final item in _notifications) {
          item.isRead = true;
        }
        _unreadCount = 0;
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[AdminNotifications] markAllAsRead error: $e');
    }
  }

  /// POST /notifications/fcm (subscribe or unsubscribe)
  Future<bool> registerFcmToken(String fcmToken, {String action = 'subscribe'}) async {
    if (fcmToken.trim().isEmpty) return false;
    print('[AdminNotifications] FCM Token ($action): $fcmToken');
    final token = await _getIdToken();
    if (token == null) {
      print('[AdminNotifications] Cognito ID Token is null — skipping FCM $action');
      return false;
    }
    print('[AdminNotifications] Cognito ID Token: $token');

    try {
      final resp = await http
          .post(
            Uri.parse('$baseUrl/notifications/fcm'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'fcmToken': fcmToken,
              'action': action,
            }),
          )
          .timeout(const Duration(seconds: 15));

      print('[AdminNotifications] FCM $action => HTTP ${resp.statusCode}: ${resp.body}');
      return resp.statusCode == 200;
    } catch (e) {
      print('[AdminNotifications] FCM $action error: $e');
      return false;
    }
  }
}
