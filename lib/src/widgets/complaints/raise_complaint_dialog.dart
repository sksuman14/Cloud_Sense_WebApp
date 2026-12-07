import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:provider/provider.dart';
import 'package:cloud_sense_webapp/main.dart';
import 'package:cloud_sense_webapp/src/models/complaint_model.dart';
import 'package:cloud_sense_webapp/src/services/complaint_service.dart';
import 'package:cloud_sense_webapp/src/services/complaint_notification_service.dart';
import 'package:cloud_sense_webapp/src/utils/prefix_mapping.dart';

/// Draft state for a single ticket card inside RaiseComplaintDialog.
class _TicketDraft {
  final Set<String> selectedDevices;
  final Set<ComplaintCategory> selectedCategories;
  final TextEditingController customCategoryController;
  final TextEditingController subjectController;
  final TextEditingController descriptionController;
  final List<PlatformFile> attachedFiles;
  bool isUrgent;

  _TicketDraft({
    required String initialDevice,
  })  : selectedDevices = {initialDevice},
        selectedCategories = {ComplaintCategory.rainGaugeIssue},
        customCategoryController = TextEditingController(),
        subjectController = TextEditingController(),
        descriptionController = TextEditingController(),
        attachedFiles = [],
        isUrgent = false;

  void dispose() {
    customCategoryController.dispose();
    subjectController.dispose();
    descriptionController.dispose();
  }
}

/// Clean, user-friendly issue reporting dialog for CloudSense WebApp.
/// Supports single-issue, multi-issue (`issueTypes`), multi-device (`deviceIds`),
/// and batch ticket submission (`{"tickets": [...]}` up to 25 tickets).
class RaiseComplaintDialog extends StatefulWidget {
  final String? initialDeviceId;
  final String? initialDeviceTopic;
  final String? initialLocation;
  final List<String> availableDevices;
  final Map<String, String> deviceTopicMap;
  final Map<String, dynamic>? initialTelemetry;
  final Function(ComplaintTicket)? onSubmitted;

  const RaiseComplaintDialog({
    super.key,
    this.initialDeviceId,
    this.initialDeviceTopic,
    this.initialLocation,
    this.availableDevices = const [],
    this.deviceTopicMap = const {},
    this.initialTelemetry,
    this.onSubmitted,
  });

  static Future<ComplaintTicket?> show(
    BuildContext context, {
    String? initialDeviceId,
    String? initialDeviceTopic,
    String? initialLocation,
    List<String> availableDevices = const [],
    Map<String, String> deviceTopicMap = const {},
    Map<String, dynamic>? initialTelemetry,
  }) {
    return showDialog<ComplaintTicket>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => RaiseComplaintDialog(
        initialDeviceId: initialDeviceId,
        initialDeviceTopic: initialDeviceTopic,
        initialLocation: initialLocation,
        availableDevices: availableDevices,
        deviceTopicMap: deviceTopicMap,
        initialTelemetry: initialTelemetry,
      ),
    );
  }

  @override
  State<RaiseComplaintDialog> createState() => _RaiseComplaintDialogState();
}

class _RaiseComplaintDialogState extends State<RaiseComplaintDialog> {
  static const int _maxBatchTickets = 25;
  static const int _maxDevicesPerTicket = 25;
  static const int _maxAttachmentsPerTicket = 5;
  static const int _maxAttachmentBytes = 10 * 1024 * 1024; // 10 MB

  final _formKey = GlobalKey<FormState>();
  final List<_TicketDraft> _drafts = [];

  bool _isSubmitting = false;
  String? _errorMessage;

  String _toDisplayName(String raw) {
    if (raw.isEmpty || raw == 'General / All Devices') return raw;
    final display = DevicePrefixUtils.toAnnamDisplayName(raw);
    return display.isNotEmpty ? display : raw;
  }

  List<String> get _sortedAvailableDevices {
    final rawDevices = <String>{
      ...widget.availableDevices,
      if (widget.initialDeviceId != null) widget.initialDeviceId!,
    }.where((d) => d.trim().isNotEmpty).toList();

    final formattedSet = <String>{};
    for (final d in rawDevices) {
      formattedSet.add(_toDisplayName(d));
    }
    if (formattedSet.isEmpty) {
      formattedSet.add('General / All Devices');
    }

    final devices = formattedSet.toList();
    devices.sort((a, b) {
      if (a == 'General / All Devices') return -1;
      if (b == 'General / All Devices') return 1;
      final regExp = RegExp(r'(\d+|\D+)');
      final matchesA = regExp.allMatches(a).map((m) => m.group(0)!).toList();
      final matchesB = regExp.allMatches(b).map((m) => m.group(0)!).toList();
      final len = matchesA.length < matchesB.length ? matchesA.length : matchesB.length;
      for (int i = 0; i < len; i++) {
        final partA = matchesA[i];
        final partB = matchesB[i];
        final numA = int.tryParse(partA);
        final numB = int.tryParse(partB);
        if (numA != null && numB != null) {
          final cmp = numA.compareTo(numB);
          if (cmp != 0) return cmp;
        } else {
          final cmp = partA.compareTo(partB);
          if (cmp != 0) return cmp;
        }
      }
      return matchesA.length.compareTo(matchesB.length);
    });
    return devices;
  }

  String get _defaultDevice {
    if (widget.initialDeviceId != null && widget.initialDeviceId!.isNotEmpty) {
      return _toDisplayName(widget.initialDeviceId!);
    }
    return _sortedAvailableDevices.first;
  }

  @override
  void initState() {
    super.initState();
    _drafts.add(_TicketDraft(initialDevice: _defaultDevice));
  }

  @override
  void dispose() {
    for (final d in _drafts) {
      d.dispose();
    }
    super.dispose();
  }

  void _addDraft() {
    if (_drafts.length >= _maxBatchTickets) return;
    setState(() {
      _drafts.add(_TicketDraft(initialDevice: _defaultDevice));
      _errorMessage = null;
    });
  }

  void _removeDraft(int index) {
    if (_drafts.length <= 1) return;
    setState(() {
      final removed = _drafts.removeAt(index);
      removed.dispose();
      _errorMessage = null;
    });
  }

  Future<void> _pickAttachments(_TicketDraft draft) async {
    try {
      final remaining = _maxAttachmentsPerTicket - draft.attachedFiles.length;
      if (remaining <= 0) {
        setState(() {
          _errorMessage = 'Maximum $_maxAttachmentsPerTicket attachments allowed per ticket.';
        });
        return;
      }

      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'webp', 'pdf'],
        allowMultiple: true,
        withData: true,
      );

      if (result != null && result.files.isNotEmpty) {
        final List<PlatformFile> validFiles = [];
        for (final f in result.files) {
          final size = f.bytes?.length ?? f.size;
          if (size <= 0) continue;
          if (size > _maxAttachmentBytes) {
            setState(() {
              _errorMessage = '"${f.name}" exceeds the 10 MB attachment limit.';
            });
            continue;
          }
          validFiles.add(f);
          if (draft.attachedFiles.length + validFiles.length >= _maxAttachmentsPerTicket) {
            break;
          }
        }
        if (validFiles.isNotEmpty) {
          setState(() {
            draft.attachedFiles.addAll(validFiles);
          });
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFFEF4444),
            content: Text('Could not open files: $e'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _removeAttachment(_TicketDraft draft, int index) {
    setState(() {
      draft.attachedFiles.removeAt(index);
    });
  }

  String? _resolveDeviceIdTopic(String device) {
    final fromMap = widget.deviceTopicMap[device];
    if (fromMap != null && fromMap.contains('#')) {
      return fromMap;
    }
    if (widget.initialDeviceTopic != null &&
        widget.initialDeviceTopic!.contains('#')) {
      return widget.initialDeviceTopic;
    }
    return null;
  }

  int get _totalTicketCount =>
      _drafts.fold<int>(0, (sum, d) => sum + (d.selectedDevices.isEmpty ? 1 : d.selectedDevices.length));

  String _generateSubject(_TicketDraft draft, {String? singleDevice}) {
    if (draft.subjectController.text.trim().isNotEmpty) {
      return draft.subjectController.text.trim();
    }
    final devicesLabel = singleDevice ?? draft.selectedDevices.join(', ');
    if (draft.selectedCategories.contains(ComplaintCategory.other) &&
        draft.customCategoryController.text.trim().isNotEmpty &&
        draft.selectedCategories.length == 1) {
      return draft.customCategoryController.text.trim();
    }
    final firstCat = draft.selectedCategories.first;
    return '${firstCat.label} on $devicesLabel';
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    for (int i = 0; i < _drafts.length; i++) {
      final d = _drafts[i];
      final prefix = _drafts.length > 1 ? 'Ticket #${i + 1}: ' : '';
      if (d.selectedDevices.isEmpty) {
        setState(() => _errorMessage = '${prefix}Please select at least one device.');
        return;
      }
      if (d.selectedCategories.isEmpty) {
        setState(() => _errorMessage = '${prefix}Please select at least one issue type.');
        return;
      }
      if (d.selectedCategories.contains(ComplaintCategory.other) &&
          d.customCategoryController.text.trim().isEmpty) {
        setState(() => _errorMessage = '${prefix}Please specify the custom issue.');
        return;
      }
    }

    final totalTickets = _totalTicketCount;
    if (totalTickets > _maxBatchTickets) {
      setState(() => _errorMessage =
          'Total tickets across all selected devices cannot exceed $_maxBatchTickets (currently $totalTickets).');
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      final email = userProvider.userEmail ?? 'user@cloudsense.com';
      final name = userProvider.userName ?? email.split('@').first;

      if (totalTickets == 1) {
        final d = _drafts.first;
        final categories = d.selectedCategories.toList();
        final device = d.selectedDevices.first;
        final resolvedTopic = _resolveDeviceIdTopic(device);
        final uploadPayloads = d.attachedFiles
            .map((f) => AttachmentUploadPayload.fromPlatformFile(f))
            .toList();

        final ticket = await ComplaintService().submitComplaint(
          userEmail: email,
          userName: name,
          deviceId: device,
          deviceIds: [device],
          deviceIdTopic: resolvedTopic,
          deviceIdTopics: resolvedTopic != null ? [resolvedTopic] : const [],
          deviceTopic: resolvedTopic ?? widget.initialDeviceTopic,
          location: widget.initialLocation,
          category: categories.first,
          categories: categories,
          isCustomCategory: categories.contains(ComplaintCategory.other),
          customCategoryText: categories.contains(ComplaintCategory.other)
              ? d.customCategoryController.text.trim()
              : null,
          priority: d.isUrgent ? ComplaintPriority.critical : ComplaintPriority.medium,
          subject: _generateSubject(d, singleDevice: device),
          description: d.descriptionController.text.trim(),
          files: uploadPayloads,
        );

        ComplaintNotificationService().markAsSeenByUser(ticket.ticketId);

        if (mounted) {
          widget.onSubmitted?.call(ticket);
          Navigator.of(context).pop(ticket);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: const Color(0xFF10B981),
              behavior: SnackBarBehavior.floating,
              content: Row(
                children: [
                  const Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Issue submitted! Ticket #${ticket.ticketId}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      } else {
        // Expand each selected device into its own separate ticket in the batch
        // so Admin sees and manages every device's ticket independently.
        final List<BatchTicketInput> batchItems = [];
        for (final d in _drafts) {
          final categories = d.selectedCategories.toList();
          final uploadPayloads = d.attachedFiles
              .map((f) => AttachmentUploadPayload.fromPlatformFile(f))
              .toList();

          for (final device in d.selectedDevices) {
            final resolvedTopic = _resolveDeviceIdTopic(device);
            batchItems.add(
              BatchTicketInput(
                deviceId: device,
                deviceIds: [device],
                deviceIdTopic: resolvedTopic,
                deviceIdTopics: resolvedTopic != null ? [resolvedTopic] : const [],
                category: categories.first,
                categories: categories,
                customCategoryText: categories.contains(ComplaintCategory.other)
                    ? d.customCategoryController.text.trim()
                    : null,
                priority: d.isUrgent ? ComplaintPriority.critical : ComplaintPriority.medium,
                subject: _generateSubject(d, singleDevice: device),
                description: d.descriptionController.text.trim(),
                files: uploadPayloads,
              ),
            );
          }
        }

        final createdTickets = await ComplaintService().submitBatchComplaints(
          userEmail: email,
          userName: name,
          items: batchItems,
        );

        for (final t in createdTickets) {
          ComplaintNotificationService().markAsSeenByUser(t.ticketId);
          widget.onSubmitted?.call(t);
        }

        if (mounted) {
          Navigator.of(context).pop(createdTickets.isNotEmpty ? createdTickets.first : null);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: const Color(0xFF10B981),
              behavior: SnackBarBehavior.floating,
              content: Row(
                children: [
                  const Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '${createdTickets.length} tickets submitted! Consolidated confirmation email sent.',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
          _errorMessage = e.toString().replaceAll('Exception: ', '');
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    final bgColor = isDark ? const Color(0xFF0F1E2E) : Colors.white;
    final cardBg = isDark ? const Color(0xFF162A3F) : const Color(0xFFF8FAFC);
    final borderColor = isDark
        ? const Color(0xFF0284C7).withOpacity(0.25)
        : const Color(0xFFE2E8F0);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 24,
        vertical: 20,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 580,
          maxHeight: screenHeight * 0.9,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: borderColor, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.45 : 0.12),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Header ──
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  decoration: BoxDecoration(
                    color: cardBg,
                    border: Border(bottom: BorderSide(color: borderColor)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0284C7).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.report_problem_rounded,
                          color: Color(0xFF0284C7),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _totalTicketCount > 1
                                  ? 'Report Issues ($_totalTicketCount Separate Tickets)'
                                  : 'Report an Issue',
                              style: TextStyle(
                                fontFamily: 'OpenSans',
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                            Text(
                              _totalTicketCount > 1
                                  ? 'Creates 1 separate ticket per device with 1 summary email'
                                  : 'Select one or more issues & devices, or add another ticket',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: isDark ? Colors.white60 : Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.close_rounded,
                          size: 20,
                          color: isDark ? Colors.white60 : Colors.black54,
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        tooltip: 'Close',
                      ),
                    ],
                  ),
                ),

                // ── Body ──
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (_errorMessage != null) ...[
                            Container(
                              padding: const EdgeInsets.all(10),
                              margin: const EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEF4444).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: const Color(0xFFEF4444).withOpacity(0.3),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.error_outline_rounded,
                                      color: Color(0xFFEF4444), size: 16),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      _errorMessage!,
                                      style: const TextStyle(
                                        color: Color(0xFFEF4444),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],

                          ...List.generate(_drafts.length, (idx) {
                            return _buildDraftCard(idx, _drafts[idx], isDark, cardBg, borderColor);
                          }),

                          if (_drafts.length < _maxBatchTickets) ...[
                            const SizedBox(height: 4),
                            OutlinedButton.icon(
                              onPressed: _isSubmitting ? null : _addDraft,
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: const Color(0xFF0284C7).withOpacity(0.5)),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              icon: const Icon(Icons.add_circle_outline_rounded,
                                  size: 16, color: Color(0xFF0284C7)),
                              label: Text(
                                'Add Another Ticket (${_drafts.length}/$_maxBatchTickets)',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0284C7),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),

                // ── Footer ──
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  decoration: BoxDecoration(
                    color: cardBg,
                    border: Border(top: BorderSide(color: borderColor)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            color: isDark ? Colors.white60 : Colors.black54,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: _isSubmitting ? null : _handleSubmit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0284C7),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        icon: _isSubmitting
                            ? const SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.send_rounded, size: 15),
                        label: Text(
                          _isSubmitting
                              ? 'Sending...'
                              : (_totalTicketCount > 1
                                  ? 'Submit $_totalTicketCount Tickets'
                                  : 'Submit Report'),
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDraftCard(
    int index,
    _TicketDraft draft,
    bool isDark,
    Color cardBg,
    Color borderColor,
  ) {
    final showCardWrapper = _drafts.length > 1;
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showCardWrapper) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Ticket #${index + 1}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0284C7),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline_rounded,
                    size: 18, color: Color(0xFFEF4444)),
                tooltip: 'Remove Ticket',
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: _isSubmitting ? null : () => _removeDraft(index),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],

        // 1. Device Selection (single or multi-device up to 25)
        _buildSimpleLabel(
          _sortedAvailableDevices.length > 1
              ? 'Select Device(s) * (${draft.selectedDevices.length} selected)'
              : 'Select Device *',
          isDark,
        ),
        const SizedBox(height: 5),
        _buildDeviceSelector(draft, isDark),

        const SizedBox(height: 14),

        // 2. Multi-Select Issues (Checkboxes / FilterChips)
        _buildSimpleLabel('What is the issue? (Select 1 or more) *', isDark),
        const SizedBox(height: 6),
        _buildMultiIssueSelector(draft, isDark),

        // 3. Dynamic "Other" Field
        if (draft.selectedCategories.contains(ComplaintCategory.other)) ...[
          const SizedBox(height: 12),
          _buildSimpleLabel('Specify the custom issue *', isDark),
          const SizedBox(height: 5),
          TextFormField(
            controller: draft.customCategoryController,
            maxLength: 180,
            style: TextStyle(
              fontSize: 13,
              color: isDark ? Colors.white : Colors.black87,
            ),
            decoration: _inputDecoration(
              hint: 'e.g. Wire cut by animal, solar panel cable damaged',
              isDark: isDark,
            ).copyWith(counterText: ''),
            validator: (val) {
              if (draft.selectedCategories.contains(ComplaintCategory.other) &&
                  (val == null || val.trim().isEmpty)) {
                return 'Please write your custom issue';
              }
              return null;
            },
          ),
        ],

        const SizedBox(height: 14),

        // 4. Subject Textfield
        _buildSimpleLabel('Subject *', isDark),
        const SizedBox(height: 5),
        TextFormField(
          controller: draft.subjectController,
          maxLength: 180,
          style: TextStyle(
            fontSize: 13,
            color: isDark ? Colors.white : Colors.black87,
          ),
          decoration: _inputDecoration(
            hint: 'e.g. Rain gauge not recording precipitation, Sensor offline',
            isDark: isDark,
          ).copyWith(counterText: ''),
          validator: (val) {
            if (val == null || val.trim().isEmpty) {
              return 'Please enter a subject';
            }
            return null;
          },
        ),

        const SizedBox(height: 14),

        // 5. Description
        _buildSimpleLabel('Describe what happened *', isDark),
        const SizedBox(height: 5),
        TextFormField(
          controller: draft.descriptionController,
          maxLines: 3,
          maxLength: 12000,
          style: TextStyle(
            fontSize: 13,
            color: isDark ? Colors.white : Colors.black87,
          ),
          decoration: _inputDecoration(
            hint: 'Explain what you noticed, when it started...',
            isDark: isDark,
          ).copyWith(counterText: ''),
          validator: (val) {
            if (val == null || val.trim().isEmpty) {
              return 'Please describe the issue';
            }
            return null;
          },
        ),

        const SizedBox(height: 14),

        // 6. Attachments (Images / PDF, max 5)
        _buildAttachmentsRow(draft, isDark),

        const SizedBox(height: 12),

        // 7. Urgent Checkbox
        InkWell(
          onTap: () => setState(() => draft.isUrgent = !draft.isUrgent),
          borderRadius: BorderRadius.circular(6),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                SizedBox(
                  width: 22,
                  height: 22,
                  child: Checkbox(
                    value: draft.isUrgent,
                    activeColor: const Color(0xFFEF4444),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    onChanged: (val) => setState(() => draft.isUrgent = val ?? false),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Mark as Urgent',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: draft.isUrgent
                        ? const Color(0xFFEF4444)
                        : (isDark ? Colors.white70 : Colors.black87),
                  ),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    '(station completely down or critical)',
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? Colors.white38 : Colors.black38,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    if (!showCardWrapper) return content;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: content,
    );
  }

  Widget _buildSimpleLabel(String label, bool isDark) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
        color: isDark ? Colors.white70 : const Color(0xFF334155),
      ),
    );
  }

  Future<void> _openDeviceSelector(_TicketDraft draft) async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final devices = _sortedAvailableDevices;
    final tempSelected = Set<String>.from(draft.selectedDevices);
    String searchQuery = '';

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocalState) {
          final filtered = searchQuery.trim().isEmpty
              ? devices
              : devices.where((d) {
                  final q = searchQuery.trim().toLowerCase();
                  final devTopic = (_resolveDeviceIdTopic(d) ?? '').toLowerCase();
                  return d.toLowerCase().contains(q) || devTopic.contains(q);
                }).toList();

          return AlertDialog(
            backgroundColor: isDark ? const Color(0xFF0F1E2E) : Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            titlePadding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
            contentPadding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Select Device(s)',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                Text(
                  '${tempSelected.length}/$_maxDevicesPerTicket',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white54 : Colors.black54,
                  ),
                ),
              ],
            ),
            content: SizedBox(
              width: 380,
              height: 380,
              child: Column(
                children: [
                  TextField(
                    autofocus: true,
                    style: TextStyle(
                      fontSize: 13,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                    decoration: _inputDecoration(
                      hint: 'Search device ID...',
                      isDark: isDark,
                    ).copyWith(
                      prefixIcon: const Icon(Icons.search_rounded, size: 18),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                    ),
                    onChanged: (val) => setLocalState(() => searchQuery = val),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: filtered.isEmpty
                        ? Center(
                            child: Text(
                              'No devices match "$searchQuery"',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: isDark ? Colors.white54 : Colors.black54,
                              ),
                            ),
                          )
                        : ListView.separated(
                            itemCount: filtered.length,
                            separatorBuilder: (_, __) => Divider(
                              height: 1,
                              color: isDark ? Colors.white10 : Colors.black12,
                            ),
                            itemBuilder: (_, idx) {
                              final d = filtered[idx];
                              final devTopic = _resolveDeviceIdTopic(d);
                              final checked = tempSelected.contains(d);
                              return CheckboxListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                activeColor: const Color(0xFF0284C7),
                                controlAffinity: ListTileControlAffinity.leading,
                                title: Text(
                                  d,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: checked
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: isDark ? Colors.white : Colors.black87,
                                  ),
                                ),
                                subtitle: (devTopic != null && devTopic.isNotEmpty)
                                    ? Text(
                                        devTopic,
                                        style: TextStyle(
                                          fontFamily: 'monospace',
                                          fontSize: 10.5,
                                          color: isDark
                                              ? Colors.white54
                                              : Colors.black54,
                                        ),
                                      )
                                    : null,
                                value: checked,
                                onChanged: (val) {
                                  setLocalState(() {
                                    if (val == true) {
                                      if (tempSelected.length <
                                          _maxDevicesPerTicket) {
                                        tempSelected.add(d);
                                      }
                                    } else if (tempSelected.length > 1) {
                                      tempSelected.remove(d);
                                    }
                                  });
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  setLocalState(() {
                    tempSelected
                      ..clear()
                      ..add(_defaultDevice);
                  });
                },
                child: const Text('Reset'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0284C7),
                  foregroundColor: Colors.white,
                ),
                onPressed: tempSelected.isEmpty
                    ? null
                    : () {
                        setState(() {
                          draft.selectedDevices
                            ..clear()
                            ..addAll(tempSelected);
                        });
                        Navigator.pop(ctx);
                      },
                child: const Text('Done'),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDeviceSelector(_TicketDraft draft, bool isDark) {
    final selectedList = draft.selectedDevices.toList();
    final singleTopic = selectedList.length == 1
        ? _resolveDeviceIdTopic(selectedList.first)
        : null;
    final summaryText = selectedList.isEmpty
        ? 'Select device(s)...'
        : selectedList.length <= 2
            ? selectedList.join(', ')
            : '${selectedList.length} devices selected (${selectedList.take(2).join(', ')}...)';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: _isSubmitting ? null : () => _openDeviceSelector(draft),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF162A3F) : const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: isDark ? Colors.white12 : Colors.black12),
            ),
            child: Row(
              children: [
                const Icon(Icons.sensors_rounded,
                    size: 16, color: Color(0xFF0284C7)),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        summaryText,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      if (singleTopic != null && singleTopic.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          singleTopic,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 10.5,
                            color: isDark ? Colors.white60 : Colors.black54,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Icon(Icons.search_rounded,
                    size: 16, color: isDark ? Colors.white54 : Colors.black45),
                const SizedBox(width: 4),
                Icon(Icons.arrow_drop_down_rounded,
                    color: isDark ? Colors.white60 : Colors.black54),
              ],
            ),
          ),
        ),
        if (selectedList.length > 1) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: selectedList.map((d) {
              final devTopic = _resolveDeviceIdTopic(d);
              return InputChip(
                label: Text(
                  (devTopic != null && devTopic.isNotEmpty)
                      ? '$d ($devTopic)'
                      : d,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0284C7),
                  ),
                ),
                visualDensity: VisualDensity.compact,
                backgroundColor: const Color(0xFF0284C7).withOpacity(0.14),
                deleteIconColor: const Color(0xFF0284C7),
                side: BorderSide(
                    color: const Color(0xFF0284C7).withOpacity(0.4)),
                onDeleted: _isSubmitting
                    ? null
                    : () {
                        setState(() {
                          draft.selectedDevices.remove(d);
                        });
                      },
              );
            }).toList(),
          ),
        ],
      ],
    );
  }

  Widget _buildMultiIssueSelector(_TicketDraft draft, bool isDark) {
    final options = [
      (ComplaintCategory.rainGaugeIssue, 'Rain Gauge Issue'),
      (ComplaintCategory.connectivityOffline, 'Device Offline'),
      (ComplaintCategory.sensorInaccuracy, 'Inaccurate Readings'),
      (ComplaintCategory.powerBattery, 'Battery / Solar Issue'),
      (ComplaintCategory.hardwareDamage, 'Physical Damage'),
      (ComplaintCategory.other, 'Other (Custom)'),
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((opt) {
        final cat = opt.$1;
        final label = opt.$2;
        final isSelected = draft.selectedCategories.contains(cat);
        return FilterChip(
          avatar: Icon(cat.icon, size: 15, color: cat.color),
          label: Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected
                  ? cat.color
                  : (isDark ? Colors.white70 : Colors.black87),
            ),
          ),
          selected: isSelected,
          selectedColor: cat.color.withOpacity(0.18),
          checkmarkColor: cat.color,
          backgroundColor: isDark ? const Color(0xFF162A3F) : const Color(0xFFF1F5F9),
          side: BorderSide(
            color: isSelected
                ? cat.color.withOpacity(0.6)
                : (isDark ? Colors.white12 : Colors.black12),
          ),
          onSelected: (val) {
            setState(() {
              if (val) {
                draft.selectedCategories.add(cat);
              } else if (draft.selectedCategories.length > 1) {
                draft.selectedCategories.remove(cat);
                if (cat == ComplaintCategory.other) {
                  draft.customCategoryController.clear();
                }
              }
            });
          },
        );
      }).toList(),
    );
  }

  Widget _buildAttachmentsRow(_TicketDraft draft, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: _isSubmitting ? null : () => _pickAttachments(draft),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                side: BorderSide(color: const Color(0xFF0284C7).withOpacity(0.4)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.attach_file_rounded,
                  size: 15, color: Color(0xFF0284C7)),
              label: const Text(
                'Attach Photo / PDF',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0284C7),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                draft.attachedFiles.isEmpty
                    ? 'Optional (max $_maxAttachmentsPerTicket files, 10 MB each)'
                    : '${draft.attachedFiles.length}/$_maxAttachmentsPerTicket file(s) attached',
                style: TextStyle(
                  fontSize: 11.5,
                  color: isDark ? Colors.white54 : Colors.black45,
                ),
              ),
            ),
          ],
        ),
        if (draft.attachedFiles.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: draft.attachedFiles.asMap().entries.map((entry) {
              final idx = entry.key;
              final file = entry.value;
              final isPdf = (file.extension ?? '').toLowerCase() == 'pdf' ||
                  file.name.toLowerCase().endsWith('.pdf');
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF162A3F) : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: isDark ? Colors.white24 : Colors.black12),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: isPdf
                        ? const Center(
                            child: Icon(Icons.picture_as_pdf_rounded,
                                size: 24, color: Color(0xFFEF4444)),
                          )
                        : (file.bytes != null
                            ? Image.memory(file.bytes!, fit: BoxFit.cover)
                            : const Icon(Icons.image, size: 22)),
                  ),
                  Positioned(
                    top: -5,
                    right: -5,
                    child: GestureDetector(
                      onTap: () => _removeAttachment(draft, idx),
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Color(0xFFEF4444),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.close, size: 12, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ],
    );
  }

  InputDecoration _inputDecoration({required String hint, required bool isDark}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontSize: 12,
        color: isDark ? Colors.white38 : Colors.black38,
      ),
      filled: true,
      fillColor: isDark ? const Color(0xFF162A3F) : const Color(0xFFF1F5F9),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: isDark ? Colors.white12 : Colors.black12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: isDark ? Colors.white12 : Colors.black12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF0284C7), width: 1.5),
      ),
    );
  }
}
