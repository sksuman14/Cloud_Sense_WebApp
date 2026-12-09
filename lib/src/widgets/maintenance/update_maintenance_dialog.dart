import 'package:flutter/material.dart';
import 'package:cloud_sense_webapp/src/models/complaint_model.dart';
import 'package:cloud_sense_webapp/src/services/complaint_service.dart';
import 'package:cloud_sense_webapp/src/services/ws_maintenance_api_service.dart';
import 'package:cloud_sense_webapp/src/widgets/device_migration_dialog.dart';
import 'package:cloud_sense_webapp/src/widgets/maintenance/maintenance_status_badges.dart';

/// Dialog allowing admin to record FIX or VERIFY action on a sensor,
/// update Deployment Date, select Hardware Change, or migrate Device ID.
class UpdateMaintenanceDialog extends StatefulWidget {
  final Map<String, dynamic> sensor;
  final String selectedState;
  final String? adminEmail;
  final bool isDarkMode;
  final bool focusRemarks;
  final VoidCallback onSuccess;

  const UpdateMaintenanceDialog({
    super.key,
    required this.sensor,
    required this.selectedState,
    this.adminEmail,
    required this.isDarkMode,
    this.focusRemarks = false,
    required this.onSuccess,
  });

  @override
  State<UpdateMaintenanceDialog> createState() =>
      _UpdateMaintenanceDialogState();
}

class _UpdateMaintenanceDialogState extends State<UpdateMaintenanceDialog>
    with SingleTickerProviderStateMixin {
  static const List<String> _hardwareChangeOptions = [
    'PCB',
    'Logger',
    'Solar Panel',
    'Rain Guage',
    'Ultrasonic',
    'Radiation Shield',
    'Sim',
    'SD Card',
  ];

  late final TextEditingController _fixedByController;
  late final TextEditingController _remarksController;
  late final TextEditingController _newDeviceIdController;
  final Set<String> _selectedFixParams = {};
  final Set<String> _selectedVerifyParams = {};
  final Set<String> _selectedHardwareChanges = {};
  bool _isSubmitting = false;
  String? _dialogError;
  late TabController _tabController;

  String? _currentDeploymentDate;
  bool _isUpdatingDate = false;

  @override
  void initState() {
    super.initState();
    _fixedByController = TextEditingController();
    _remarksController =
        TextEditingController(text: (widget.sensor['Remarks'] ?? '').toString());
    _newDeviceIdController = TextEditingController();
    _tabController = TabController(length: 2, vsync: this);

    final rawDate = (widget.sensor['Deployment Date'] ?? '').toString().trim();
    _currentDeploymentDate = rawDate.isNotEmpty ? rawDate : null;

    // Pre-select any existing Hardware Change values if they match known options
    final hwStr = (widget.sensor['Hardware Change'] ?? '').toString();
    final hwItems =
        hwStr.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty);
    for (final item in hwItems) {
      if (_hardwareChangeOptions.contains(item)) {
        _selectedHardwareChanges.add(item);
      }
    }

    // Pre-select all detected issues by default for convenience
    final issuesStr = (widget.sensor['Detected Issues'] ?? '').toString();
    final issues =
        issuesStr.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty);
    _selectedFixParams.addAll(issues);

    // Pre-select all resolved parameters for verification
    final resolvedStr = (widget.sensor['Resolved Parameters'] ?? '').toString();
    final resolved =
        resolvedStr.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty);
    _selectedVerifyParams.addAll(resolved);
  }

  @override
  void dispose() {
    _fixedByController.dispose();
    _remarksController.dispose();
    _newDeviceIdController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _updateDeploymentDate(String? newDate) async {
    setState(() => _isUpdatingDate = true);
    try {
      final sensorId = (widget.sensor['Sensor ID'] ?? '').toString();
      final district = (widget.sensor['District'] ?? '').toString();
      final state = (widget.sensor['State'] ?? widget.selectedState).toString();
      final dateToSubmit = newDate ?? '';

      await WsMaintenanceApiService.updateDeploymentDate(
        state: state,
        district: district,
        sensorId: sensorId,
        deploymentDate: dateToSubmit,
      );

      setState(() {
        _currentDeploymentDate = dateToSubmit.isEmpty ? null : dateToSubmit;
        widget.sensor['Deployment Date'] = dateToSubmit;
      });

      widget.onSuccess();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF10B981),
          content: Text(dateToSubmit.isEmpty
              ? 'Deployment date cleared for $sensorId'
              : 'Deployment date set to $dateToSubmit'),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFFEF4444),
          content: Text('Failed to update deployment date: $e'),
        ),
      );
    } finally {
      if (mounted) setState(() => _isUpdatingDate = false);
    }
  }

  Future<void> _openDeviceMigrationDialog() async {
    final sensorId = (widget.sensor['Sensor ID'] ?? '').toString().trim();
    final cleanTopic = sensorId.contains('#') ? sensorId.split('#').last : '';
    final currentDeviceId =
        (widget.sensor['Current DeviceId'] ?? '').toString().trim();
    final oldId = currentDeviceId.isNotEmpty
        ? currentDeviceId
        : (sensorId.contains('#') ? sensorId.split('#').first : sensorId);
    final migratedNewId = await DeviceMigrationDialog.show(
      context,
      initialOldDeviceId: oldId,
      initialNewDeviceId: _newDeviceIdController.text.trim(),
      initialTopic: cleanTopic,
    );
    if (migratedNewId != null && migratedNewId.trim().isNotEmpty && mounted) {
      setState(() {
        _newDeviceIdController.text = migratedNewId.trim();
      });
    }
  }

  Future<void> _openHardwareChangeSelector() async {
    final isDark = widget.isDarkMode;
    final tempSelected = Set<String>.from(_selectedHardwareChanges);

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocalState) => AlertDialog(
          backgroundColor: isDark ? const Color(0xFF162332) : Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text(
            'Select Hardware Change',
            style: TextStyle(
              color:
                  isDark ? const Color(0xFFF1F5F9) : const Color(0xFF0F172A),
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: SizedBox(
            width: 320,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: _hardwareChangeOptions.map((option) {
                  final checked = tempSelected.contains(option);
                  return CheckboxListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    activeColor: const Color(0xFF0284C7),
                    title: Text(
                      option,
                      style: TextStyle(
                        color: isDark
                            ? const Color(0xFFF1F5F9)
                            : const Color(0xFF0F172A),
                        fontSize: 13,
                      ),
                    ),
                    value: checked,
                    onChanged: (val) {
                      setLocalState(() {
                        if (val == true) {
                          tempSelected.add(option);
                        } else {
                          tempSelected.remove(option);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setLocalState(() => tempSelected.clear());
              },
              child: const Text('Clear'),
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
              onPressed: () {
                setState(() {
                  _selectedHardwareChanges
                    ..clear()
                    ..addAll(tempSelected);
                });
                Navigator.pop(ctx);
              },
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submitAction(String action) async {
    final fixedBy = _fixedByController.text.trim();
    if (fixedBy.isEmpty) {
      setState(() => _dialogError =
          'Please provide the name or email of the person performing this action.');
      return;
    }

    final params = action == 'FIX'
        ? _selectedFixParams.toList()
        : _selectedVerifyParams.toList();
    final newDeviceId = _newDeviceIdController.text.trim();
    if (params.isEmpty) {
      setState(() => _dialogError =
          'Please select at least one parameter for $action action.');
      return;
    }

    setState(() {
      _isSubmitting = true;
      _dialogError = null;
    });

    try {
      final sensorId = (widget.sensor['Sensor ID'] ?? '').toString();
      final district = (widget.sensor['District'] ?? '').toString();
      final state = (widget.sensor['State'] ?? widget.selectedState).toString();

      await WsMaintenanceApiService.recordMaintenance(
        state: state,
        district: district,
        sensorId: sensorId,
        parameters: params,
        action: action,
        fixedBy: fixedBy,
        hardwareChange: _selectedHardwareChanges.toList(),
        newDeviceId: newDeviceId,
        remarks: _remarksController.text.trim(),
      );

      if (!mounted) return;

      // Optional Post-Fix Ticket Closure Prompt
      final openTicketIds = (widget.sensor['Open Ticket IDs'] ?? '')
          .toString()
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
      final touchedTicketIssues = params.any((p) => p.startsWith('Ticket:'));
      if (openTicketIds.isNotEmpty && touchedTicketIssues) {
        final shouldResolve = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor:
                widget.isDarkMode ? const Color(0xFF162332) : Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            title: Text(
              'Resolve Linked Support Ticket(s)?',
              style: TextStyle(
                color: widget.isDarkMode
                    ? const Color(0xFFF1F5F9)
                    : const Color(0xFF0F172A),
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            content: Text(
              'This station has open support ticket(s): ${openTicketIds.join(", ")}.\n\nWould you like to mark them RESOLVED now so the customer receives a resolution email?',
              style: TextStyle(
                color: widget.isDarkMode
                    ? const Color(0xFF94A3B8)
                    : const Color(0xFF64748B),
                fontSize: 13,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Keep Open'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Mark Resolved'),
              ),
            ],
          ),
        );

        if (shouldResolve == true) {
          for (final tId in openTicketIds) {
            try {
              await ComplaintService().updateComplaintStatus(
                ticketId: tId,
                status: ComplaintStatus.resolved,
                optionalResolutionNote: _remarksController.text.trim().isNotEmpty
                    ? _remarksController.text.trim()
                    : 'Resolved via Master Maintenance Sheet ($action by $fixedBy)',
                adminEmail: widget.adminEmail,
              );
            } catch (_) {}
          }
        }
      }

      if (!mounted) return;
      Navigator.pop(context);
      widget.onSuccess();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF10B981),
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          content: Text('✓ Successfully recorded $action for $sensorId'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _dialogError = e.toString().replaceAll('Exception: ', '');
        _isSubmitting = false;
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
    final borderColor =
        isDark ? const Color(0xFF24364A) : const Color(0xFFE2E8F0);

    final sensorId = (widget.sensor['Sensor ID'] ?? '').toString();
    final city = (widget.sensor['City'] ?? '').toString();
    final district = (widget.sensor['District'] ?? '').toString();
    final state = (widget.sensor['State'] ?? widget.selectedState).toString();
    final connectivity = (widget.sensor['Connectivity Status'] ?? '').toString();
    final qualityStatus =
        (widget.sensor['Data Quality Status'] ?? '').toString();
    final issuesStr = (widget.sensor['Detected Issues'] ?? '').toString();
    final resolvedStr = (widget.sensor['Resolved Parameters'] ?? '').toString();
    final status =
        (widget.sensor['Verification Status'] ?? 'No').toString().trim();
    final isVerified = status.toLowerCase() == 'yes';

    final issuesList = issuesStr
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    final resolvedList = resolvedStr
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    return Dialog(
      backgroundColor: cardBg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620, maxHeight: 780),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0284C7).withOpacity(0.18),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.build_circle_outlined,
                        color: Color(0xFF0284C7), size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Update Maintenance Record',
                          style: TextStyle(
                              color: textStrong,
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                        Text(
                          '$city, $district ($state)',
                          style: TextStyle(color: textSubtle, fontSize: 11.5),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed:
                        _isSubmitting ? null : () => Navigator.pop(context),
                  ),
                ],
              ),
              const Divider(height: 20),

              // Error Banner if any
              if (_dialogError != null) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF4444).withOpacity(0.14),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color: const Color(0xFFEF4444).withOpacity(0.5)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline,
                          size: 18, color: Color(0xFFEF4444)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _dialogError!,
                          style: const TextStyle(
                              color: Color(0xFFEF4444),
                              fontSize: 12,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // Sensor Identification & Verification Status Banner
              LayoutBuilder(
                builder: (context, bannerConstraints) {
                  final isDialogNarrow = bannerConstraints.maxWidth < 460;
                  final sensorIdWidget = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('SENSOR ID',
                          style: TextStyle(
                              color: textSubtle,
                              fontSize: 10,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 2),
                      SelectableText(
                        sensorId,
                        style: TextStyle(
                          color: isDark
                              ? const Color(0xFF38BDF8)
                              : const Color(0xFF0284C7),
                          fontWeight: FontWeight.bold,
                          fontFamily: 'monospace',
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  );

                  final badgesWidget = Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      MaintenanceStatusBadges.buildConnectivityBadge(
                          connectivity, isDark),
                      if (qualityStatus.isNotEmpty)
                        MaintenanceStatusBadges.buildDataQualityBadge(
                            qualityStatus, isDark),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: isVerified
                              ? const Color(0xFF10B981).withOpacity(0.2)
                              : const Color(0xFFF59E0B).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: isVerified
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFFF59E0B)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isVerified
                                  ? Icons.check_circle_rounded
                                  : Icons.pending_rounded,
                              size: 12,
                              color: isVerified
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFFF59E0B),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              isVerified ? 'Fully Verified' : 'Not Verified',
                              style: TextStyle(
                                color: isVerified
                                    ? const Color(0xFF10B981)
                                    : const Color(0xFFF59E0B),
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );

                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF0F1722)
                          : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: borderColor),
                    ),
                    child: isDialogNarrow
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              sensorIdWidget,
                              const SizedBox(height: 8),
                              badgesWidget,
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: sensorIdWidget),
                              badgesWidget,
                            ],
                          ),
                  );
                },
              ),
              const SizedBox(height: 10),

              // Interactive Deployment Date Panel
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF0B131D)
                      : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: borderColor.withOpacity(0.7)),
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  runAlignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.event_available_rounded,
                          size: 16,
                          color: isDark
                              ? const Color(0xFF38BDF8)
                              : const Color(0xFF0284C7),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Deployment Date: ',
                          style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.bold,
                              color: textSubtle),
                        ),
                        Text(
                          _currentDeploymentDate != null &&
                                  _currentDeploymentDate!.isNotEmpty
                              ? _currentDeploymentDate!
                              : 'Not Deployed Yet',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: _currentDeploymentDate != null &&
                                    _currentDeploymentDate!.isNotEmpty
                                ? (isDark
                                    ? const Color(0xFF34D399)
                                    : const Color(0xFF059669))
                                : textSubtle,
                          ),
                        ),
                      ],
                    ),
                    if (_isUpdatingDate)
                      const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    else
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_currentDeploymentDate != null &&
                              _currentDeploymentDate!.isNotEmpty)
                            TextButton(
                              onPressed: () => _updateDeploymentDate(null),
                              style: TextButton.styleFrom(
                                foregroundColor: const Color(0xFFEF4444),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text('Clear',
                                  style: TextStyle(fontSize: 11)),
                            ),
                          TextButton.icon(
                            onPressed: () async {
                              DateTime initial = DateTime.now();
                              if (_currentDeploymentDate != null &&
                                  _currentDeploymentDate!.isNotEmpty) {
                                try {
                                  initial =
                                      DateTime.parse(_currentDeploymentDate!);
                                } catch (_) {}
                              }
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: initial,
                                firstDate: DateTime(2020),
                                lastDate: DateTime.now()
                                    .add(const Duration(days: 365)),
                              );
                              if (picked != null) {
                                final yyyy =
                                    picked.year.toString().padLeft(4, '0');
                                final mm =
                                    picked.month.toString().padLeft(2, '0');
                                final dd =
                                    picked.day.toString().padLeft(2, '0');
                                await _updateDeploymentDate('$yyyy-$mm-$dd');
                              }
                            },
                            icon: const Icon(Icons.edit_calendar_rounded,
                                size: 13),
                            label: Text(
                              _currentDeploymentDate != null &&
                                      _currentDeploymentDate!.isNotEmpty
                                  ? 'Change'
                                  : 'Set Date',
                              style: const TextStyle(
                                  fontSize: 11, fontWeight: FontWeight.w600),
                            ),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Action Tabs (FIX vs VERIFY)
              TabBar(
                controller: _tabController,
                indicatorColor: const Color(0xFF0284C7),
                indicatorWeight: 2.5,
                labelColor: textStrong,
                unselectedLabelColor: textSubtle,
                labelStyle:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                tabs: const [
                  Tab(
                      icon: Icon(Icons.build_rounded, size: 16),
                      text: '1. Record FIX'),
                  Tab(
                      icon: Icon(Icons.verified_rounded, size: 16),
                      text: '2. Record VERIFY'),
                ],
              ),
              const SizedBox(height: 12),

              // Performed By Input Field
              TextField(
                controller: _fixedByController,
                style: TextStyle(color: textStrong, fontSize: 12.5),
                decoration: InputDecoration(
                  labelText: 'Action Performed By (Required)',
                  hintText: 'Enter your name...',
                  hintStyle: TextStyle(
                      color: textSubtle.withOpacity(0.7), fontSize: 11.5),
                  labelStyle: TextStyle(color: textSubtle, fontSize: 11.5),
                  prefixIcon: const Icon(Icons.person_outline_rounded, size: 17),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8)),
                  filled: true,
                  fillColor: isDark
                      ? const Color(0xFF0F1722)
                      : const Color(0xFFF8FAFC),
                ),
              ),
              const SizedBox(height: 8),

              // Remarks Input Field (Optional)
              TextField(
                controller: _remarksController,
                autofocus: widget.focusRemarks,
                minLines: 1,
                maxLines: 3,
                style: TextStyle(color: textStrong, fontSize: 12.5),
                decoration: InputDecoration(
                  labelText: 'Remarks (Optional)',
                  hintText: 'Write any maintenance notes or remarks...',
                  hintStyle: TextStyle(
                      color: textSubtle.withOpacity(0.7), fontSize: 11.5),
                  labelStyle: TextStyle(color: textSubtle, fontSize: 11.5),
                  prefixIcon: const Icon(Icons.notes_rounded, size: 17),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8)),
                  filled: true,
                  fillColor: isDark
                      ? const Color(0xFF0F1722)
                      : const Color(0xFFF8FAFC),
                ),
              ),
              const SizedBox(height: 8),

              // Hardware Change Multi-Select Dropdown & New Device ID
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: InkWell(
                      onTap: _openHardwareChangeSelector,
                      borderRadius: BorderRadius.circular(8),
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: 'Hardware Change (Optional)',
                          labelStyle:
                              TextStyle(color: textSubtle, fontSize: 11.5),
                          prefixIcon:
                              const Icon(Icons.memory_rounded, size: 17),
                          suffixIcon:
                              const Icon(Icons.arrow_drop_down_rounded),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                          filled: true,
                          fillColor: isDark
                              ? const Color(0xFF0F1722)
                              : const Color(0xFFF8FAFC),
                        ),
                        child: Text(
                          _selectedHardwareChanges.isEmpty
                              ? 'Select hardware...'
                              : _selectedHardwareChanges.join(', '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: _selectedHardwareChanges.isEmpty
                                ? textSubtle.withOpacity(0.7)
                                : textStrong,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: InkWell(
                      onTap: _openDeviceMigrationDialog,
                      borderRadius: BorderRadius.circular(8),
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: 'New Device ID (Optional)',
                          labelStyle:
                              TextStyle(color: textSubtle, fontSize: 11.5),
                          prefixIcon:
                              const Icon(Icons.swap_horiz_rounded, size: 17),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                          filled: true,
                          fillColor: isDark
                              ? const Color(0xFF0F1722)
                              : const Color(0xFFF8FAFC),
                        ),
                        child: Text(
                          _newDeviceIdController.text.trim().isEmpty
                              ? 'Tap to migrate...'
                              : _newDeviceIdController.text.trim(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: _newDeviceIdController.text.trim().isEmpty
                                ? textSubtle.withOpacity(0.7)
                                : textStrong,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Tab Views
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // Tab 1: FIX
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Detected Issues to Fix:',
                                style: TextStyle(
                                    color: textStrong,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13),
                              ),
                              if (issuesList.isNotEmpty)
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      if (_selectedFixParams.length ==
                                          issuesList.length) {
                                        _selectedFixParams.clear();
                                      } else {
                                        _selectedFixParams.addAll(issuesList);
                                      }
                                    });
                                  },
                                  child: Text(
                                    _selectedFixParams.length ==
                                            issuesList.length
                                        ? 'Clear Selection'
                                        : 'Select All',
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                ),
                            ],
                          ),
                          const Text(
                            'Marking issues as fixed will add them to Resolved Parameters and set status to Not Verified pending review.',
                            style: TextStyle(color: Colors.grey, fontSize: 11),
                          ),
                          const SizedBox(height: 10),
                          if (issuesList.isEmpty)
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color:
                                    const Color(0xFF10B981).withOpacity(0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.check_circle_outline,
                                      color: Color(0xFF10B981), size: 18),
                                  SizedBox(width: 8),
                                  Text(
                                    'No active detected issues for this station.',
                                    style: TextStyle(
                                        color: Color(0xFF10B981),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12),
                                  ),
                                ],
                              ),
                            )
                          else
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: issuesList.map((issue) {
                                final isChecked =
                                    _selectedFixParams.contains(issue);
                                return FilterChip(
                                  label: Text(issue),
                                  selected: isChecked,
                                  onSelected: (val) {
                                    setState(() {
                                      if (val) {
                                        _selectedFixParams.add(issue);
                                      } else {
                                        _selectedFixParams.remove(issue);
                                      }
                                    });
                                  },
                                  selectedColor:
                                      const Color(0xFFF97316).withOpacity(0.25),
                                  checkmarkColor: const Color(0xFFF97316),
                                );
                              }).toList(),
                            ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFF97316),
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                              ),
                              icon: _isSubmitting
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                          color: Colors.white, strokeWidth: 2))
                                  : const Icon(Icons.build_rounded, size: 16),
                              label: const Text('Record FIX Action',
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              onPressed: (_isSubmitting || issuesList.isEmpty)
                                  ? null
                                  : () => _submitAction('FIX'),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Tab 2: VERIFY
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Resolved Parameters to Verify:',
                                style: TextStyle(
                                    color: textStrong,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13),
                              ),
                              if (resolvedList.isNotEmpty)
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      if (_selectedVerifyParams.length ==
                                          resolvedList.length) {
                                        _selectedVerifyParams.clear();
                                      } else {
                                        _selectedVerifyParams
                                            .addAll(resolvedList);
                                      }
                                    });
                                  },
                                  child: Text(
                                    _selectedVerifyParams.length ==
                                            resolvedList.length
                                        ? 'Clear Selection'
                                        : 'Select All',
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                ),
                            ],
                          ),
                          const Text(
                            'To set status to Verified (Yes), verify all current detected issues in one request.',
                            style: TextStyle(color: Colors.grey, fontSize: 11),
                          ),
                          const SizedBox(height: 10),
                          if (resolvedList.isEmpty)
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color:
                                    const Color(0xFFF59E0B).withOpacity(0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.info_outline_rounded,
                                      color: Color(0xFFF59E0B), size: 18),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'No resolved parameters available to verify. First record a FIX.',
                                      style: TextStyle(
                                          color: Color(0xFFF59E0B),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: resolvedList.map((param) {
                                final isChecked =
                                    _selectedVerifyParams.contains(param);
                                return FilterChip(
                                  label: Text(param),
                                  selected: isChecked,
                                  onSelected: (val) {
                                    setState(() {
                                      if (val) {
                                        _selectedVerifyParams.add(param);
                                      } else {
                                        _selectedVerifyParams.remove(param);
                                      }
                                    });
                                  },
                                  selectedColor:
                                      const Color(0xFF10B981).withOpacity(0.25),
                                  checkmarkColor: const Color(0xFF10B981),
                                );
                              }).toList(),
                            ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF10B981),
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                              ),
                              icon: _isSubmitting
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                          color: Colors.white, strokeWidth: 2))
                                  : const Icon(Icons.verified_rounded,
                                      size: 16),
                              label: const Text('Record VERIFY Action',
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              onPressed: (_isSubmitting || resolvedList.isEmpty)
                                  ? null
                                  : () => _submitAction('VERIFY'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Close Button
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed:
                      _isSubmitting ? null : () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
