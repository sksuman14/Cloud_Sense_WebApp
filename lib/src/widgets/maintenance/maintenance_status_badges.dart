import 'package:flutter/material.dart';

/// Shared status badges for Connectivity and Data Quality used across
/// Master Maintenance Sheet rows, mobile cards, and dialogs.
class MaintenanceStatusBadges {
  static Widget buildConnectivityBadge(String? status, bool isDark) {
    final s = (status ?? '').trim().toLowerCase();
    final isOnline = s == 'online';
    final isOffline = s == 'offline';

    final Color color;
    final Color bgColor;
    final String label;

    if (isOnline) {
      color = const Color(0xFF10B981);
      bgColor = const Color(0xFF10B981).withOpacity(0.16);
      label = 'Online';
    } else if (isOffline) {
      color = const Color(0xFFEF4444);
      bgColor = const Color(0xFFEF4444).withOpacity(0.16);
      label = 'Offline';
    } else {
      color = isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
      bgColor = color.withOpacity(0.14);
      label = status != null && status.isNotEmpty ? status : 'Unknown';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  static Widget buildDataQualityBadge(String? quality, bool isDark) {
    final q = (quality ?? '').trim().toLowerCase();
    if (q.isEmpty) {
      return Text(
        '-',
        style: TextStyle(
          color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
          fontSize: 11,
        ),
      );
    }

    final isGood = q == 'good';
    final isCorrected = q == 'corrected';

    final Color color = isGood
        ? const Color(0xFF059669)
        : (isCorrected ? const Color(0xFFD97706) : const Color(0xFF64748B));
    final Color bgColor = color.withOpacity(0.15);
    final String label =
        isGood ? '✓ Good' : (isCorrected ? '⟳ Corrected' : quality!);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.35)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
