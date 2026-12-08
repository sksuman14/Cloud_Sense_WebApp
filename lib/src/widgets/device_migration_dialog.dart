import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_sense_webapp/src/services/device_migration_service.dart';

/// Admin dialog to copy/migrate a sensor's historical DynamoDB & S3 data
/// from an old Device ID to a new Device ID via `DeviceMigrationService`.
class DeviceMigrationDialog extends StatefulWidget {
  final String? initialOldDeviceId;
  final String? initialNewDeviceId;
  final String? initialTopic;

  const DeviceMigrationDialog({
    super.key,
    this.initialOldDeviceId,
    this.initialNewDeviceId,
    this.initialTopic,
  });

  static Future<String?> show(
    BuildContext context, {
    String? initialOldDeviceId,
    String? initialNewDeviceId,
    String? initialTopic,
  }) {
    return showDialog<String?>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => DeviceMigrationDialog(
        initialOldDeviceId: initialOldDeviceId,
        initialNewDeviceId: initialNewDeviceId,
        initialTopic: initialTopic,
      ),
    );
  }

  @override
  State<DeviceMigrationDialog> createState() => _DeviceMigrationDialogState();
}

class _DeviceMigrationDialogState extends State<DeviceMigrationDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _oldIdController;
  late final TextEditingController _newIdController;
  late final TextEditingController _topicController;
  late final TextEditingController _newTopicController;
  bool _newTopicManuallyEdited = false;

  bool? _includeHistory; // Required Yes/No choice
  String? _mode; // 'full' or 'partial'
  DateTime? _startDateTime;
  DateTime? _endDateTime;

  bool _showConfirmation = false;
  bool _isSubmitting = false;
  String? _errorMessage;

  DeviceMigrationJob? _job;
  Timer? _pollTimer;

  @override
  void initState() {
    super.initState();
    final rawTopic = (widget.initialTopic ?? '').trim();
    final cleanTopic = rawTopic.contains('#')
        ? rawTopic.split('#').last.trim()
        : rawTopic;
    final rawOld = (widget.initialOldDeviceId ?? '').trim();
    final inferredOld = rawOld.isNotEmpty
        ? rawOld
        : (rawTopic.contains('#') ? rawTopic.split('#').first.trim() : '');

    _oldIdController = TextEditingController(text: inferredOld);
    _newIdController = TextEditingController(text: (widget.initialNewDeviceId ?? '').trim());
    _topicController = TextEditingController(text: cleanTopic);
    _newTopicController = TextEditingController(
      text: _newIdController.text.trim().isNotEmpty
          ? DeviceMigrationService.deriveNewTopic(cleanTopic, _newIdController.text.trim())
          : '',
    );
  }

  void _syncNewTopic() {
    if (_newTopicManuallyEdited) return;
    final newId = _newIdController.text.trim();
    final topic = _topicController.text.trim();
    _newTopicController.text = newId.isNotEmpty && topic.isNotEmpty
        ? DeviceMigrationService.deriveNewTopic(topic, newId)
        : '';
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _oldIdController.dispose();
    _newIdController.dispose();
    _topicController.dispose();
    _newTopicController.dispose();
    super.dispose();
  }

  String _formatDateTime(DateTime dt) =>
      DateFormat('yyyy-MM-dd HH:mm:ss').format(dt);

  Future<void> _pickDateTime({required bool isStart}) async {
    final now = DateTime.now();
    final initial = isStart
        ? (_startDateTime ?? now.subtract(const Duration(days: 7)))
        : (_endDateTime ?? now);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: now.add(const Duration(days: 1)),
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: isStart
          ? TimeOfDay.fromDateTime(_startDateTime ?? DateTime(pickedDate.year, pickedDate.month, pickedDate.day, 0, 0))
          : TimeOfDay.fromDateTime(_endDateTime ?? DateTime(pickedDate.year, pickedDate.month, pickedDate.day, 23, 59)),
    );

    final resolvedTime = pickedTime ??
        (isStart
            ? const TimeOfDay(hour: 0, minute: 0)
            : const TimeOfDay(hour: 23, minute: 59));

    final combined = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      resolvedTime.hour,
      resolvedTime.minute,
      isStart ? 0 : 59,
    );

    setState(() {
      if (isStart) {
        _startDateTime = combined;
      } else {
        _endDateTime = combined;
      }
      _errorMessage = null;
    });
  }

  bool _validateForm() {
    if (!(_formKey.currentState?.validate() ?? false)) return false;

    final oldId = _oldIdController.text.trim();
    final newId = _newIdController.text.trim();
    final topic = _topicController.text.trim();

    if (oldId == newId) {
      setState(() => _errorMessage = 'Old Device ID and New Device ID must be different.');
      return false;
    }
    final topicLast = topic.split('/').last.trim();
    final oldSuffix = oldId.split('_').last.trim();
    final topicMatches = topic.endsWith(oldId) ||
        (topicLast.isNotEmpty && oldSuffix.isNotEmpty && topicLast == oldSuffix);
    if (!topicMatches) {
      setState(() => _errorMessage = 'Topic ("$topic") must end with "$oldId" or "$oldSuffix".');
      return false;
    }
    if (_includeHistory == null) {
      setState(() => _errorMessage = 'Please select Yes or No for "Include history data?".');
      return false;
    }
    if (_includeHistory == true) {
      if (_mode != 'full' && _mode != 'partial') {
        setState(() => _errorMessage = 'Please select Full or Partial history mode.');
        return false;
      }
      if (_mode == 'partial') {
        if (_startDateTime == null || _endDateTime == null) {
          setState(() => _errorMessage = 'Please select both Start Date and End Date for partial history.');
          return false;
        }
        if (_startDateTime!.isAfter(_endDateTime!)) {
          setState(() => _errorMessage = 'Start Date cannot be after End Date.');
          return false;
        }
      }
    }

    setState(() => _errorMessage = null);
    return true;
  }

  Future<void> _submitMigration() async {
    if (_isSubmitting) return;
    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      final job = await DeviceMigrationService.submitMigration(
        oldDeviceId: _oldIdController.text.trim(),
        newDeviceId: _newIdController.text.trim(),
        topic: _topicController.text.trim(),
        newTopic: _newTopicController.text.trim(),
        includeHistory: _includeHistory!,
        mode: _includeHistory == true ? _mode : null,
        startdate: (_includeHistory == true && _mode == 'partial' && _startDateTime != null)
            ? _formatDateTime(_startDateTime!)
            : null,
        enddate: (_includeHistory == true && _mode == 'partial' && _endDateTime != null)
            ? _formatDateTime(_endDateTime!)
            : null,
      );

      if (!mounted) return;
      setState(() {
        _job = job;
        _isSubmitting = false;
      });

      if (!job.isTerminal) {
        _startPolling(job.migrationId);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _showConfirmation = false;
        _errorMessage = e.toString().replaceAll('Exception: ', '');
      });
    }
  }

  void _startPolling(String migrationId) {
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
      try {
        final updated = await DeviceMigrationService.getMigrationStatus(migrationId);
        if (!mounted) return;
        setState(() => _job = updated);
        if (updated.isTerminal) {
          _pollTimer?.cancel();
        }
      } catch (e) {
        if (!mounted) return;
        setState(() {
          _errorMessage = 'Status check warning: ${e.toString().replaceAll('Exception: ', '')}';
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? const Color(0xFF162332) : Colors.white;
    final textStrong = isDark ? const Color(0xFFF1F5F9) : const Color(0xFF0F172A);
    final textSubtle = isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final borderColor = isDark ? const Color(0xFF24364A) : const Color(0xFFE2E8F0);

    return Dialog(
      backgroundColor: cardBg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560, maxHeight: 740),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0284C7).withOpacity(0.16),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.swap_horiz_rounded, color: Color(0xFF0284C7), size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Device ID Copy / Migration',
                          style: TextStyle(color: textStrong, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          'Copy historical DynamoDB & S3 data to a new Device ID',
                          style: TextStyle(color: textSubtle, fontSize: 11.5),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: _isSubmitting ? null : () => Navigator.pop(context),
                  ),
                ],
              ),
              const Divider(height: 22),

              if (_errorMessage != null) ...[
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF4444).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.4)),
                  ),
                  child: Text(
                    _errorMessage!,
                    style: const TextStyle(color: Color(0xFFEF4444), fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ],

              Flexible(
                child: SingleChildScrollView(
                  child: _job != null
                      ? _buildProgressView(_job!, isDark, textStrong, textSubtle, borderColor)
                      : (_showConfirmation
                          ? _buildConfirmationView(isDark, textStrong, textSubtle, borderColor)
                          : _buildFormView(isDark, textStrong, textSubtle, borderColor)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormView(bool isDark, Color textStrong, Color textSubtle, Color borderColor) {
    final fillColor = isDark ? const Color(0xFF0F1722) : const Color(0xFFF8FAFC);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _oldIdController,
            style: TextStyle(color: textStrong, fontSize: 13),
            decoration: InputDecoration(
              labelText: 'Old Device ID *',
              hintText: 'e.g. 616 or AWS_143',
              labelStyle: TextStyle(color: textSubtle, fontSize: 12),
              prefixIcon: const Icon(Icons.sensors_off_rounded, size: 18),
              filled: true,
              fillColor: fillColor,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Old Device ID is required' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _newIdController,
            onChanged: (_) => setState(_syncNewTopic),
            style: TextStyle(color: textStrong, fontSize: 13),
            decoration: InputDecoration(
              labelText: 'New Device ID *',
              hintText: 'e.g. 617 or WS_1000',
              labelStyle: TextStyle(color: textSubtle, fontSize: 12),
              prefixIcon: const Icon(Icons.sensors_rounded, size: 18),
              filled: true,
              fillColor: fillColor,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'New Device ID is required' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _topicController,
            onChanged: (_) => setState(_syncNewTopic),
            style: TextStyle(color: textStrong, fontSize: 13, fontFamily: 'monospace'),
            decoration: InputDecoration(
              labelText: 'Complete Topic * (must end with Old Device ID)',
              hintText: 'e.g. WS/Kerala/13',
              labelStyle: TextStyle(color: textSubtle, fontSize: 12),
              prefixIcon: const Icon(Icons.topic_outlined, size: 18),
              filled: true,
              fillColor: fillColor,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Topic is required' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _newTopicController,
            onChanged: (_) => _newTopicManuallyEdited = true,
            style: TextStyle(color: textStrong, fontSize: 13, fontFamily: 'monospace'),
            decoration: InputDecoration(
              labelText: 'New Topic *',
              hintText: 'e.g. WS/Kerala/1000',
              labelStyle: TextStyle(color: textSubtle, fontSize: 12),
              prefixIcon: const Icon(Icons.drive_file_rename_outline_rounded, size: 18),
              filled: true,
              fillColor: fillColor,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'New Topic is required' : null,
          ),
          const SizedBox(height: 16),

          Text(
            'Include history data? *',
            style: TextStyle(color: textStrong, fontWeight: FontWeight.bold, fontSize: 13),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: RadioListTile<bool>(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text('No', style: TextStyle(color: textStrong, fontSize: 13)),
                  value: false,
                  groupValue: _includeHistory,
                  onChanged: (val) => setState(() {
                    _includeHistory = val;
                    _mode = null;
                    _startDateTime = null;
                    _endDateTime = null;
                    _errorMessage = null;
                  }),
                ),
              ),
              Expanded(
                child: RadioListTile<bool>(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text('Yes', style: TextStyle(color: textStrong, fontSize: 13)),
                  value: true,
                  groupValue: _includeHistory,
                  onChanged: (val) => setState(() {
                    _includeHistory = val;
                    _errorMessage = null;
                  }),
                ),
              ),
            ],
          ),

          if (_includeHistory == true) ...[
            const SizedBox(height: 10),
            Text(
              'History Mode *',
              style: TextStyle(color: textStrong, fontWeight: FontWeight.bold, fontSize: 13),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text('Full History', style: TextStyle(color: textStrong, fontSize: 13)),
                    value: 'full',
                    groupValue: _mode,
                    onChanged: (val) => setState(() {
                      _mode = val;
                      _startDateTime = null;
                      _endDateTime = null;
                      _errorMessage = null;
                    }),
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text('Partial Range', style: TextStyle(color: textStrong, fontSize: 13)),
                    value: 'partial',
                    groupValue: _mode,
                    onChanged: (val) => setState(() {
                      _mode = val;
                      _errorMessage = null;
                    }),
                  ),
                ),
              ],
            ),
            if (_mode == 'partial') ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _pickDateTime(isStart: true),
                      icon: const Icon(Icons.calendar_today_rounded, size: 14),
                      label: Text(
                        _startDateTime != null
                            ? _formatDateTime(_startDateTime!)
                            : 'Start Date & Time *',
                        style: const TextStyle(fontSize: 11.5),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _pickDateTime(isStart: false),
                      icon: const Icon(Icons.event_rounded, size: 14),
                      label: Text(
                        _endDateTime != null
                            ? _formatDateTime(_endDateTime!)
                            : 'End Date & Time *',
                        style: const TextStyle(fontSize: 11.5),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],

          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0284C7),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.preview_rounded, size: 16),
                label: const Text('Review & Confirm'),
                onPressed: () {
                  if (_validateForm()) {
                    setState(() => _showConfirmation = true);
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmationView(bool isDark, Color textStrong, Color textSubtle, Color borderColor) {
    final historyLabel = _includeHistory == false
        ? 'No (Skip history copy)'
        : (_mode == 'full'
            ? 'Yes — Full History'
            : 'Yes — Partial (${_formatDateTime(_startDateTime!)} to ${_formatDateTime(_endDateTime!)})');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Confirm Device ID Copy Request',
          style: TextStyle(color: textStrong, fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0F1722) : const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _summaryRow('Old Device ID', _oldIdController.text.trim(), textSubtle, textStrong),
              const SizedBox(height: 6),
              _summaryRow('New Device ID', _newIdController.text.trim(), textSubtle, textStrong),
              const SizedBox(height: 6),
              _summaryRow('Topic', _topicController.text.trim(), textSubtle, textStrong),
              const SizedBox(height: 6),
              _summaryRow('New Topic', _newTopicController.text.trim(), textSubtle, textStrong),
              const SizedBox(height: 6),
              _summaryRow('Include History', historyLabel, textSubtle, textStrong),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Source DynamoDB records and S3 objects will be retained and never overwritten.',
          style: TextStyle(color: textSubtle, fontSize: 11.5),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: _isSubmitting ? null : () => setState(() => _showConfirmation = false),
              child: const Text('Back'),
            ),
            const SizedBox(width: 8),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                foregroundColor: Colors.white,
              ),
              icon: _isSubmitting
                  ? const SizedBox(
                      width: 15,
                      height: 15,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : const Icon(Icons.check_circle_outline_rounded, size: 16),
              label: Text(_isSubmitting ? 'Submitting...' : 'Confirm & Start'),
              onPressed: _isSubmitting ? null : _submitMigration,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProgressView(
    DeviceMigrationJob job,
    bool isDark,
    Color textStrong,
    Color textSubtle,
    Color borderColor,
  ) {
    final Color statusColor;
    switch (job.status) {
      case 'COMPLETED':
        statusColor = const Color(0xFF10B981);
        break;
      case 'COMPLETED_WITH_ERRORS':
        statusColor = const Color(0xFFF59E0B);
        break;
      case 'FAILED':
        statusColor = const Color(0xFFEF4444);
        break;
      default:
        statusColor = const Color(0xFF0284C7);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.18),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: statusColor),
              ),
              child: Text(
                job.status,
                style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 11.5),
              ),
            ),
            const SizedBox(width: 10),
            if (!job.isTerminal)
              const SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          'Migration ID: ${job.migrationId}',
          style: TextStyle(color: textSubtle, fontSize: 11.5, fontFamily: 'monospace'),
        ),
        if (job.stage != null || job.tableName != null) ...[
          const SizedBox(height: 4),
          Text(
            'Stage: ${job.stage ?? '-'}  •  Table: ${job.tableName ?? '-'}',
            style: TextStyle(color: textStrong, fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
        if (job.message != null && job.message!.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(job.message!, style: TextStyle(color: textStrong, fontSize: 12.5)),
        ],
        if (job.error != null && job.error!.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text('Error: ${job.error}', style: const TextStyle(color: Color(0xFFEF4444), fontSize: 12)),
        ],
        if (job.includeHistory) ...[
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0F1722) : const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('DynamoDB Counters', style: TextStyle(color: textStrong, fontWeight: FontWeight.bold, fontSize: 12.5)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 12,
                  runSpacing: 6,
                  children: [
                    _counterChip('Copied', job.copiedCount, const Color(0xFF10B981)),
                    _counterChip('Already Copied', job.alreadyCopiedCount, const Color(0xFF0284C7)),
                    _counterChip('Conflicts', job.conflictCount, const Color(0xFFF59E0B)),
                    _counterChip('Skipped', job.skippedCount, textSubtle),
                    _counterChip('Failed', job.failedCount, const Color(0xFFEF4444)),
                  ],
                ),
                const Divider(height: 18),
                Text('S3 Aggregate Counters (7d / 30d / 3m)', style: TextStyle(color: textStrong, fontWeight: FontWeight.bold, fontSize: 12.5)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 12,
                  runSpacing: 6,
                  children: [
                    _counterChip('S3 Copied', job.s3CopiedCount, const Color(0xFF10B981)),
                    _counterChip('S3 Already Copied', job.s3AlreadyCopiedCount, const Color(0xFF0284C7)),
                    _counterChip('S3 Skipped', job.s3SkippedCount, textSubtle),
                    _counterChip('S3 Failed', job.s3FailedCount, const Color(0xFFEF4444)),
                  ],
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 18),
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0284C7),
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(
              context,
              job.newDeviceId ?? _newIdController.text.trim(),
            ),
            child: Text(job.isTerminal ? 'Close' : 'Close (Runs in Background)'),
          ),
        ),
      ],
    );
  }

  Widget _summaryRow(String label, String value, Color subtle, Color strong) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 115,
          child: Text('$label:', style: TextStyle(color: subtle, fontSize: 12, fontWeight: FontWeight.w600)),
        ),
        Expanded(
          child: Text(value, style: TextStyle(color: strong, fontSize: 12.5, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  Widget _counterChip(String label, int value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.14),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(
        '$label: $value',
        style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }
}
