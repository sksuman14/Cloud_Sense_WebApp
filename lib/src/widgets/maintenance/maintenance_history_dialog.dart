import 'package:flutter/material.dart';
import 'package:cloud_sense_webapp/src/services/ws_maintenance_api_service.dart';

/// Dialog displaying maintenance audit history reports from /{State}/report.csv.
class MaintenanceHistoryDialog extends StatefulWidget {
  final String state;
  final String? sensorId;
  final Map<String, String> hardwareChangeBySensor;
  final bool isDarkMode;

  const MaintenanceHistoryDialog({
    super.key,
    required this.state,
    this.sensorId,
    this.hardwareChangeBySensor = const {},
    required this.isDarkMode,
  });

  @override
  State<MaintenanceHistoryDialog> createState() =>
      _MaintenanceHistoryDialogState();
}

class _MaintenanceHistoryDialogState extends State<MaintenanceHistoryDialog> {
  bool _isLoading = true;
  List<Map<String, dynamic>> _reports = [];
  String? _error;
  String _historyFilter = 'ALL'; // 'ALL', 'FIX', 'VERIFY'

  @override
  void initState() {
    super.initState();
    _fetchHistory();
  }

  Future<void> _fetchHistory() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final reports = await WsMaintenanceApiService.fetchReports(
        state: widget.state,
        sensorId: widget.sensorId,
      );
      if (!mounted) return;
      setState(() {
        _reports = reports;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Failed to load history: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;
    final cardBg = isDark ? const Color(0xFF162332) : Colors.white;
    final textStrong =
        isDark ? const Color(0xFFF1F5F9) : const Color(0xFF0F172A);
    final textSubtle =
        isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

    final filteredReports = _reports.where((r) {
      if (_historyFilter == 'ALL') return true;
      final a = (r['Action'] ?? '').toString().toUpperCase();
      return a == _historyFilter;
    }).toList();

    return Dialog(
      backgroundColor: cardBg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800, maxHeight: 620),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0284C7).withOpacity(0.18),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.history_edu_rounded,
                              color: Color(0xFF0284C7), size: 20),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            widget.sensorId != null
                                ? 'History: ${widget.sensorId}'
                                : 'Maintenance History (${widget.state})',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: textStrong,
                                fontWeight: FontWeight.bold,
                                fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Filter Tabs (All / FIX / VERIFY)
              Row(
                children: [
                  _buildTabPill('ALL', 'All (${_reports.length})', isDark),
                  const SizedBox(width: 6),
                  _buildTabPill('FIX', 'FIX Actions', isDark,
                      color: const Color(0xFFF97316)),
                  const SizedBox(width: 6),
                  _buildTabPill('VERIFY', 'VERIFY Actions', isDark,
                      color: const Color(0xFF10B981)),
                ],
              ),
              if (widget.sensorId != null &&
                  (widget.hardwareChangeBySensor[widget.sensorId!] ?? '')
                      .isNotEmpty) ...[
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0284C7).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color: const Color(0xFF0284C7).withOpacity(0.35)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.memory_rounded,
                          size: 16, color: Color(0xFF0284C7)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Hardware Change: ${widget.hardwareChangeBySensor[widget.sensorId!]}',
                          style: TextStyle(
                            color: textStrong,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const Divider(height: 20),

              // List of reports
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _error != null
                        ? Center(
                            child: Text(_error!,
                                style:
                                    const TextStyle(color: Color(0xFFEF4444))))
                        : filteredReports.isEmpty
                            ? Center(
                                child: Text(
                                  'No maintenance history records found.',
                                  style: TextStyle(
                                      color: textSubtle, fontSize: 13),
                                ),
                              )
                            : ListView.separated(
                                itemCount: filteredReports.length,
                                separatorBuilder: (_, __) =>
                                    const Divider(height: 1),
                                itemBuilder: (context, idx) {
                                  final r = filteredReports[idx];
                                  final sid = (r['Sensor ID'] ?? '').toString();
                                  final param =
                                      (r['Affected Parameter'] ?? '').toString();
                                  final action = (r['Action'] ?? '')
                                      .toString()
                                      .toUpperCase();
                                  final by =
                                      (r['Performed By'] ?? '').toString();
                                  final timestamp =
                                      (r['Action Timestamp'] ?? '').toString();
                                  final remarks =
                                      (r['Remarks'] ?? '').toString().trim();
                                  final rawHw = r['Hardware Change'] ??
                                      r['hardwareChange'];
                                  final rowHw = rawHw is List
                                      ? rawHw
                                          .map((e) => e.toString().trim())
                                          .where((e) => e.isNotEmpty)
                                          .join(', ')
                                      : (rawHw ?? '').toString().trim();
                                  final isFix = action == 'FIX';
                                  final hardwareChange = rowHw.isNotEmpty
                                      ? rowHw
                                      : (isFix
                                          ? (widget.hardwareChangeBySensor[
                                                  sid] ??
                                              '')
                                          : '');

                                  return ListTile(
                                    dense: true,
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    leading: Container(
                                      padding: const EdgeInsets.all(7),
                                      decoration: BoxDecoration(
                                        color: (isFix
                                                ? const Color(0xFFF97316)
                                                : const Color(0xFF10B981))
                                            .withOpacity(0.18),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Icon(
                                        isFix
                                            ? Icons.build_rounded
                                            : Icons.verified_rounded,
                                        size: 16,
                                        color: isFix
                                            ? const Color(0xFFF97316)
                                            : const Color(0xFF10B981),
                                      ),
                                    ),
                                    title: Text(
                                      '$action: $param',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: isFix
                                            ? const Color(0xFFF97316)
                                            : const Color(0xFF10B981),
                                        fontSize: 13,
                                      ),
                                    ),
                                    subtitle: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'Sensor: $sid • By: $by',
                                          style: TextStyle(
                                              color: textSubtle, fontSize: 11),
                                        ),
                                        if (hardwareChange.isNotEmpty)
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 2),
                                            child: Text(
                                              'Hardware Change: $hardwareChange',
                                              style: TextStyle(
                                                color: textStrong,
                                                fontSize: 11,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                        if (remarks.isNotEmpty)
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 2),
                                            child: Text(
                                              'Remarks: $remarks',
                                              style: TextStyle(
                                                color: textStrong,
                                                fontSize: 11,
                                                fontStyle: FontStyle.italic,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                    trailing: Text(
                                      timestamp,
                                      style: TextStyle(
                                          color: textSubtle, fontSize: 11),
                                    ),
                                  );
                                },
                              ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabPill(String key, String title, bool isDark, {Color? color}) {
    final isSelected = _historyFilter == key;
    final activeColor = color ?? const Color(0xFF0284C7);

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => setState(() => _historyFilter = key),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected
              ? activeColor.withOpacity(isDark ? 0.25 : 0.15)
              : (isDark ? const Color(0xFF0F1722) : const Color(0xFFF1F5F9)),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? activeColor : Colors.transparent,
            width: 1.2,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected
                ? activeColor
                : (isDark ? Colors.white70 : Colors.black87),
          ),
        ),
      ),
    );
  }
}
