import 'package:flutter/material.dart';
import 'package:cloud_sense_webapp/src/models/complaint_model.dart';
import 'package:cloud_sense_webapp/src/services/complaint_service.dart';

/// Dialog displaying a linked Support Ticket from the Master Maintenance Sheet,
/// allowing the admin to inspect details or mark the ticket RESOLVED.
class MaintenanceTicketDetailDialog extends StatelessWidget {
  final String ticketId;
  final String? adminEmail;
  final bool isDarkMode;
  final VoidCallback onResolved;

  const MaintenanceTicketDetailDialog({
    super.key,
    required this.ticketId,
    this.adminEmail,
    required this.isDarkMode,
    required this.onResolved,
  });

  static Future<void> show(
    BuildContext context, {
    required String ticketId,
    String? adminEmail,
    required bool isDarkMode,
    required VoidCallback onResolved,
  }) {
    return showDialog<void>(
      context: context,
      builder: (ctx) => MaintenanceTicketDetailDialog(
        ticketId: ticketId,
        adminEmail: adminEmail,
        isDarkMode: isDarkMode,
        onResolved: onResolved,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cardBg = isDarkMode ? const Color(0xFF162332) : Colors.white;
    final textStrong =
        isDarkMode ? const Color(0xFFF1F5F9) : const Color(0xFF0F172A);
    final textSubtle =
        isDarkMode ? const Color(0xFF94A3B8) : const Color(0xFF64748B);

    return FutureBuilder<ComplaintTicket?>(
      future: ComplaintService().getComplaintById(ticketId),
      builder: (ctx, snapshot) {
        return AlertDialog(
          backgroundColor: cardBg,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          title: Row(
            children: [
              const Icon(Icons.confirmation_number_rounded,
                  color: Color(0xFFA855F7), size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: SelectableText(
                  ticketId,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: textStrong,
                  ),
                ),
              ),
            ],
          ),
          content: SizedBox(
            width: 460,
            child: snapshot.connectionState == ConnectionState.waiting
                ? const SizedBox(
                    height: 100,
                    child: Center(child: CircularProgressIndicator()),
                  )
                : snapshot.hasError || snapshot.data == null
                    ? Text(
                        snapshot.hasError
                            ? 'Failed to load ticket: ${snapshot.error}'
                            : 'Ticket $ticketId not found.',
                        style: const TextStyle(
                            color: Color(0xFFEF4444), fontSize: 13),
                      )
                    : _buildContent(context, snapshot.data!, textStrong, textSubtle),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildContent(
    BuildContext rootContext,
    ComplaintTicket ticket,
    Color textStrong,
    Color textSubtle,
  ) {
    bool isResolving = false;
    return StatefulBuilder(
      builder: (ctx, setLocalState) => SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: ticket.status.color.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(8),
                    border:
                        Border.all(color: ticket.status.color.withOpacity(0.5)),
                  ),
                  child: Text(
                    ticket.status.label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: ticket.status.color,
                    ),
                  ),
                ),
                ...ticket.effectiveCategories.map((cat) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: cat.color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        ticket.labelForCategory(cat),
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: cat.color),
                      ),
                    )),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              ticket.subject,
              style: TextStyle(
                  color: textStrong, fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              'By: ${ticket.userEmail} • Device: ${ticket.effectiveDeviceIdTopics.isNotEmpty ? ticket.effectiveDeviceIdTopics.join(", ") : ticket.deviceId}',
              style: TextStyle(color: textSubtle, fontSize: 11.5),
            ),
            if (ticket.description.isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isDarkMode
                      ? const Color(0xFF0F1722)
                      : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: isDarkMode ? Colors.white12 : Colors.black12),
                ),
                child: Text(
                  ticket.description,
                  style:
                      TextStyle(color: textStrong, fontSize: 12.5, height: 1.4),
                ),
              ),
            ],
            if (ticket.status != ComplaintStatus.resolved &&
                ticket.status != ComplaintStatus.closed) ...[
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    foregroundColor: Colors.white,
                  ),
                  icon: isResolving
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2),
                        )
                      : const Icon(Icons.check_circle_outline_rounded,
                          size: 16),
                  label: Text(
                      isResolving ? 'Resolving...' : 'Mark Ticket Resolved'),
                  onPressed: isResolving
                      ? null
                      : () async {
                          setLocalState(() => isResolving = true);
                          try {
                            await ComplaintService().updateComplaintStatus(
                              ticketId: ticket.ticketId,
                              status: ComplaintStatus.resolved,
                              optionalResolutionNote:
                                  'Resolved from Master Maintenance Sheet',
                              adminEmail: adminEmail,
                            );
                            if (rootContext.mounted) {
                              Navigator.pop(rootContext);
                              ScaffoldMessenger.of(rootContext).showSnackBar(
                                SnackBar(
                                  backgroundColor: const Color(0xFF10B981),
                                  content: Text(
                                      'Ticket ${ticket.ticketId} marked RESOLVED'),
                                ),
                              );
                            }
                            onResolved();
                          } catch (e) {
                            setLocalState(() => isResolving = false);
                            if (rootContext.mounted) {
                              ScaffoldMessenger.of(rootContext).showSnackBar(
                                SnackBar(
                                  backgroundColor: const Color(0xFFEF4444),
                                  content: Text('Failed to resolve ticket: $e'),
                                ),
                              );
                            }
                          }
                        },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
