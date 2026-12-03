import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_sense_webapp/src/services/admin_notification_service.dart';
import 'package:cloud_sense_webapp/src/utils/navigation_utils.dart';
import 'package:cloud_sense_webapp/src/utils/prefix_mapping.dart';

/// Topbar Notification Bell Icon + Badge for Cognito `Admin` group users.
/// Automatically hides itself for non-admin users.
class AdminNotificationBell extends StatefulWidget {
  final Color iconColor;

  const AdminNotificationBell({
    super.key,
    this.iconColor = Colors.white,
  });

  @override
  State<AdminNotificationBell> createState() => _AdminNotificationBellState();
}

class _AdminNotificationBellState extends State<AdminNotificationBell> {
  final AdminNotificationService _service = AdminNotificationService();

  @override
  void initState() {
    super.initState();
    _service.initAndStartPolling();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _service,
      builder: (context, _) {
        if (!_service.isAdminUser) return const SizedBox.shrink();

        final unread = _service.unreadCount;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              tooltip: 'Internal Fleet Alerts',
              icon: Icon(Icons.notifications_rounded, color: widget.iconColor),
              onPressed: () {
                _service.fetchNotifications();
                showDialog(
                  context: context,
                  builder: (_) => const _AdminNotificationDialog(),
                );
              },
            ),
            if (unread > 0)
              Positioned(
                top: 4,
                right: 4,
                child: IgnorePointer(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Center(
                      child: Text(
                        unread > 99 ? '99+' : '$unread',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _AdminNotificationDialog extends StatefulWidget {
  const _AdminNotificationDialog();

  @override
  State<_AdminNotificationDialog> createState() => _AdminNotificationDialogState();
}

class _AdminNotificationDialogState extends State<_AdminNotificationDialog> {
  final AdminNotificationService _service = AdminNotificationService();
  ScrollController? _filterScrollController;
  ScrollController get _safeFilterScrollController =>
      _filterScrollController ??= ScrollController();
  String _selectedFilter = 'ALL'; // ALL, UNREAD, DEVICE_OFFLINE, BACK_ONLINE, WEAK_SIGNAL, BATTERY_DEGRADATION

  @override
  void dispose() {
    _filterScrollController?.dispose();
    super.dispose();
  }

  String _resolveSensorName(AdminNotificationItem n) {
    final topic = n.deviceIdTopic;
    String? sensorName = DevicePrefixUtils.getSensorNameFromTopic(topic);
    if ((sensorName == null || sensorName.isEmpty) && topic.contains('#')) {
      final topicPath = topic.split('#').sublist(1).join('#');
      if (topicPath.isNotEmpty) {
        final resolved = DevicePrefixUtils.resolveSensorName(n.deviceId, topicPath);
        if (resolved.isNotEmpty) sensorName = resolved;
      }
    }
    if ((sensorName == null || sensorName.isEmpty) &&
        topic.contains('WS/SSMet_0126') &&
        n.deviceId.isNotEmpty) {
      sensorName = 'WJ${n.deviceId.padLeft(3, '0')}';
    }
    return (sensorName != null && sensorName.isNotEmpty) ? sensorName : n.deviceId;
  }

  String _formatNotificationTitle(AdminNotificationItem n) {
    final sensorName = _resolveSensorName(n);
    final displayName = DevicePrefixUtils.toAnnamDisplayName(sensorName);
    if (displayName.isEmpty || n.deviceId.isEmpty || displayName == n.deviceId) {
      return n.title;
    }
    final pattern = RegExp(': ${RegExp.escape(n.deviceId)}(?=\\s|\$|\\()');
    if (pattern.hasMatch(n.title)) {
      return n.title.replaceFirst(pattern, ': $displayName');
    }
    return '${n.title} ($displayName)';
  }

  void _navigateToDeviceGraph(AdminNotificationItem n) {
    if (!n.isRead && n.notificationId.isNotEmpty) {
      _service.markAsRead([n.notificationId]);
    }
    Navigator.pop(context);

    final topic = n.deviceIdTopic;
    final targetDeviceName = _resolveSensorName(n);

    if (targetDeviceName.isEmpty) {
      NavigationUtils.navigateTo(context, '/admin/health');
      return;
    }

    final mapping = DevicePrefixUtils.mapCategoryAndPrefix(
      topic.contains('WS/SSMet_0126') ? topic : '0#$topic',
    );

    NavigationUtils.navigateTo(
      context,
      '/admin/devicegraph',
      arguments: {
        'deviceName': targetDeviceName,
        'sequentialName': mapping.category,
        'backgroundImagePath': 'assets/backgroundd.jpg',
      },
    );
  }

  Color _severityColor(String severity) {
    switch (severity.toUpperCase()) {
      case 'CRITICAL':
        return const Color(0xFFEF4444);
      case 'WARNING':
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF10B981);
    }
  }

  IconData _alertIcon(String alertType) {
    switch (alertType) {
      case 'DEVICE_OFFLINE':
        return Icons.wifi_off_rounded;
      case 'BACK_ONLINE':
        return Icons.wifi_rounded;
      case 'WEAK_SIGNAL':
        return Icons.signal_cellular_alt_1_bar_rounded;
      case 'BATTERY_DEGRADATION':
        return Icons.battery_alert_rounded;
      default:
        return Icons.notifications_active_rounded;
    }
  }

  String _formatTimestamp(String raw) {
    if (raw.isEmpty) return '-';
    try {
      final dt = DateTime.parse(raw).toLocal();
      return DateFormat('dd MMM, hh:mm a').format(dt);
    } catch (_) {
      return raw;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF132230) : Colors.white;
    final surfaceBg = isDark ? const Color(0xFF0F1A24) : const Color(0xFFF8FAFC);
    final borderColor = isDark ? const Color(0xFF24364A) : const Color(0xFFE2E8F0);
    final textStrong = isDark ? const Color(0xFFF1F5F9) : const Color(0xFF0F172A);
    final textSubtle = isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < 520;
    final dialogW = screenW < 640 ? screenW - 20 : 580.0;

    return Dialog(
      backgroundColor: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 16, vertical: 20),
      child: Container(
        width: dialogW,
        constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.85),
        child: AnimatedBuilder(
          animation: _service,
          builder: (context, _) {
            final summary = _service.summary;
            final items = _service.notifications.where((n) {
              if (_selectedFilter == 'UNREAD') return !n.isRead;
              if (_selectedFilter != 'ALL') return n.alertType == _selectedFilter;
              return true;
            }).toList();

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Responsive Header
                Container(
                  padding: EdgeInsets.fromLTRB(
                      isMobile ? 14 : 16, 12, isMobile ? 6 : 10, 10),
                  decoration: BoxDecoration(
                    color: surfaceBg,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    border: Border(bottom: BorderSide(color: borderColor)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.notifications_active_rounded,
                              color: Color(0xFF0284C7), size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    isMobile ? 'Fleet Alerts' : 'Internal Fleet Alerts',
                                    style: TextStyle(
                                      color: textStrong,
                                      fontWeight: FontWeight.w800,
                                      fontSize: isMobile ? 14.5 : 15,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: (_service.unreadCount > 0
                                            ? const Color(0xFFEF4444)
                                            : const Color(0xFF0284C7))
                                        .withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    '${_service.unreadCount} unread',
                                    style: TextStyle(
                                      color: _service.unreadCount > 0
                                          ? const Color(0xFFEF4444)
                                          : const Color(0xFF0284C7),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (!isMobile && _service.unreadCount > 0)
                            TextButton.icon(
                              onPressed: _service.markAllAsRead,
                              icon: const Icon(Icons.done_all_rounded, size: 15),
                              label: const Text('Mark all read', style: TextStyle(fontSize: 11.5)),
                            ),
                          IconButton(
                            tooltip: 'Refresh',
                            padding: EdgeInsets.all(isMobile ? 6 : 8),
                            constraints: const BoxConstraints(),
                            icon: Icon(Icons.refresh_rounded, size: 19, color: textSubtle),
                            onPressed: () => _service.fetchNotifications(),
                          ),
                          IconButton(
                            padding: EdgeInsets.all(isMobile ? 6 : 8),
                            constraints: const BoxConstraints(),
                            icon: Icon(Icons.close, size: 19, color: textSubtle),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          // Expanded(
                          //   child: Text(
                          //     'Auto-monitored every 15 mins • 30-day retention',
                          //     style: TextStyle(color: textSubtle, fontSize: 10.5),
                          //   ),
                          // ),
                          if (isMobile && _service.unreadCount > 0)
                            TextButton.icon(
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              onPressed: _service.markAllAsRead,
                              icon: const Icon(Icons.done_all_rounded, size: 14),
                              label: const Text('Mark all read', style: TextStyle(fontSize: 11)),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Summary Strip & Filters (touch, mouse-drag, mouse-wheel, and scrollbar)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: borderColor)),
                  ),
                  child: Listener(
                    onPointerSignal: (event) {
                      final controller = _safeFilterScrollController;
                      if (event is PointerScrollEvent && controller.hasClients) {
                        final delta = event.scrollDelta.dy != 0
                            ? event.scrollDelta.dy
                            : event.scrollDelta.dx;
                        final target = (controller.offset + delta)
                            .clamp(
                              0.0,
                              controller.position.maxScrollExtent,
                            );
                        controller.jumpTo(target);
                      }
                    },
                    child: ScrollConfiguration(
                      behavior: const MaterialScrollBehavior().copyWith(
                        dragDevices: {
                          PointerDeviceKind.touch,
                          PointerDeviceKind.mouse,
                          PointerDeviceKind.trackpad,
                          PointerDeviceKind.stylus,
                        },
                      ),
                      child: Scrollbar(
                        controller: _safeFilterScrollController,
                        thumbVisibility: true,
                        thickness: 3,
                        radius: const Radius.circular(4),
                        child: SingleChildScrollView(
                          controller: _safeFilterScrollController,
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              _filterChip('ALL', 'All (${_service.notifications.length})'),
                              const SizedBox(width: 6),
                              _filterChip('UNREAD', 'Unread (${_service.unreadCount})'),
                              const SizedBox(width: 6),
                              _filterChip('DEVICE_OFFLINE', 'Offline (${summary.offline})'),
                              const SizedBox(width: 6),
                              _filterChip('WEAK_SIGNAL', 'Weak Signal (${summary.weakSignal})'),
                              const SizedBox(width: 6),
                              _filterChip('BATTERY_DEGRADATION', 'Battery (${summary.battery})'),
                              const SizedBox(width: 6),
                              _filterChip('BACK_ONLINE', 'Recovered (${summary.recovered})'),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Body
                Flexible(
                  child: _service.isLoading
                      ? const Padding(
                          padding: EdgeInsets.all(36),
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : _service.error != null
                          ? Padding(
                              padding: const EdgeInsets.all(24),
                              child: Center(
                                child: Text(
                                  _service.error!,
                                  style: const TextStyle(color: Color(0xFFEF4444)),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            )
                          : items.isEmpty
                              ? Padding(
                                  padding: const EdgeInsets.all(36),
                                  child: Center(
                                    child: Text(
                                      'No notifications in this category.',
                                      style: TextStyle(color: textSubtle, fontSize: 13),
                                    ),
                                  ),
                                )
                              : ListView.separated(
                                  shrinkWrap: true,
                                  padding: const EdgeInsets.all(12),
                                  itemCount: items.length,
                                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                                  itemBuilder: (ctx, i) {
                                    final n = items[i];
                                    final sevColor = _severityColor(n.severity);
                                    final loc = [n.city, n.district, n.state]
                                        .where((e) => e.isNotEmpty)
                                        .join(', ');

                                    return InkWell(
                                      borderRadius: BorderRadius.circular(10),
                                      onTap: () => _navigateToDeviceGraph(n),
                                      child: Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: n.isRead
                                              ? surfaceBg.withOpacity(0.6)
                                              : sevColor.withOpacity(isDark ? 0.12 : 0.06),
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(
                                            color: n.isRead
                                                ? borderColor
                                                : sevColor.withOpacity(0.45),
                                          ),
                                        ),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                color: sevColor.withOpacity(0.16),
                                                shape: BoxShape.circle,
                                              ),
                                              child: Icon(_alertIcon(n.alertType),
                                                  size: 17, color: sevColor),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          _formatNotificationTitle(n),
                                                          style: TextStyle(
                                                            color: textStrong,
                                                            fontWeight: n.isRead
                                                                ? FontWeight.w600
                                                                : FontWeight.w800,
                                                            fontSize: 12.5,
                                                          ),
                                                        ),
                                                      ),
                                                      if (!n.isRead)
                                                        Container(
                                                          width: 8,
                                                          height: 8,
                                                          margin: const EdgeInsets.only(left: 6),
                                                          decoration: BoxDecoration(
                                                            color: sevColor,
                                                            shape: BoxShape.circle,
                                                          ),
                                                        ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 3),
                                                  Text(
                                                    n.message,
                                                    style: TextStyle(
                                                        color: textSubtle, fontSize: 11.5),
                                                  ),
                                                  const SizedBox(height: 5),
                                                  Wrap(
                                                    spacing: 8,
                                                    children: [
                                                      Text(
                                                        n.severity,
                                                        style: TextStyle(
                                                          color: sevColor,
                                                          fontSize: 10,
                                                          fontWeight: FontWeight.w800,
                                                        ),
                                                      ),
                                                      if (loc.isNotEmpty)
                                                        Text(loc,
                                                            style: TextStyle(
                                                                color: textSubtle, fontSize: 10)),
                                                      Text(
                                                        _formatTimestamp(n.createdAt),
                                                        style: TextStyle(
                                                            color: textSubtle, fontSize: 10),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _filterChip(String key, String label) {
    final selected = _selectedFilter == key;
    return ChoiceChip(
      selected: selected,
      showCheckmark: false,
      visualDensity: VisualDensity.compact,
      label: Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
      selectedColor: const Color(0xFF0284C7),
      labelStyle: TextStyle(color: selected ? Colors.white : null),
      onSelected: (_) => setState(() => _selectedFilter = key),
    );
  }
}
