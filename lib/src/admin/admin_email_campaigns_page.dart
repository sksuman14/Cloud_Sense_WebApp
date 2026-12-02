import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:cloud_sense_webapp/main.dart';
import 'package:cloud_sense_webapp/src/views/home/home_theme.dart';
import 'package:cloud_sense_webapp/src/services/email_campaign_service.dart';
import 'package:cloud_sense_webapp/src/widgets/web_context_menu.dart';

class AdminEmailCampaignsPage extends StatefulWidget {
  final String? adminEmail;
  final bool isDarkMode;

  const AdminEmailCampaignsPage({
    super.key,
    this.adminEmail,
    required this.isDarkMode,
  });

  @override
  State<AdminEmailCampaignsPage> createState() => _AdminEmailCampaignsPageState();
}

class _AdminEmailCampaignsPageState extends State<AdminEmailCampaignsPage> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();
  final TextEditingController _ctaLabelController =
      TextEditingController(text: 'Open CloudSense Vis Portal →');
  final TextEditingController _ctaUrlController =
      TextEditingController(text: 'https://www.cloudsensevis.com');
  final TextEditingController _testEmailsController = TextEditingController();
  final TextEditingController _userSearchController = TextEditingController();

  String _targetGroup = 'TEST'; // TEST, CUSTOM, INTERNAL_TEAM, ALL_CLOUDSENSE
  bool _rawHtml = false;
  final Set<String> _selectedCustomEmails = {};

  // Attachment state
  Uint8List? _attachmentBytes;
  String? _attachmentName;
  String? _attachmentMime;

  // Data state
  AudienceSummary? _audience;
  bool _isLoadingAudience = true;
  String? _audienceError;

  List<EmailCampaign> _campaigns = [];
  bool _isLoadingHistory = true;
  String? _historyError;

  // Sending & live polling
  bool _isSending = false;
  EmailCampaign? _activeCampaign;
  Timer? _pollTimer;

  @override
  void initState() {
    super.initState();
    if (widget.adminEmail != null && widget.adminEmail!.trim().isNotEmpty) {
      _testEmailsController.text = widget.adminEmail!.trim();
    }
    _loadInitialData();
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _subjectController.dispose();
    _bodyController.dispose();
    _ctaLabelController.dispose();
    _ctaUrlController.dispose();
    _testEmailsController.dispose();
    _userSearchController.dispose();
    super.dispose();
  }

  Future<void> _loadInitialData() async {
    await Future.wait([
      _loadAudience(),
      _loadCampaignHistory(),
    ]);
  }

  Future<void> _loadAudience() async {
    setState(() {
      _isLoadingAudience = true;
      _audienceError = null;
    });
    try {
      final summary = await EmailCampaignService.fetchAudience(includeUsers: true);
      if (!mounted) return;
      setState(() {
        _audience = summary;
        _isLoadingAudience = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _audienceError = e.toString().replaceAll('Exception: ', '');
        _isLoadingAudience = false;
      });
    }
  }

  Future<void> _loadCampaignHistory() async {
    setState(() {
      _isLoadingHistory = true;
      _historyError = null;
    });
    try {
      final list = await EmailCampaignService.listCampaigns();
      if (!mounted) return;
      setState(() {
        _campaigns = list;
        _isLoadingHistory = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _historyError = e.toString().replaceAll('Exception: ', '');
        _isLoadingHistory = false;
      });
    }
  }

  Future<void> _pickAttachment() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'png', 'jpg', 'jpeg'],
        withData: true,
      );
      if (result == null || result.files.isEmpty) return;
      final file = result.files.first;
      final bytes = file.bytes;
      if (bytes == null || bytes.isEmpty) {
        _showSnack('Selected file is empty.', isError: true);
        return;
      }
      if (bytes.length > EmailCampaignService.maxAttachmentBytes) {
        _showSnack('Attachment exceeds 7 MB limit.', isError: true);
        return;
      }
      final ext = (file.extension ?? file.name.split('.').last).toLowerCase();
      String mime = 'application/pdf';
      if (ext == 'png') mime = 'image/png';
      if (ext == 'jpg' || ext == 'jpeg') mime = 'image/jpeg';

      setState(() {
        _attachmentBytes = bytes;
        _attachmentName = file.name;
        _attachmentMime = mime;
      });
    } catch (e) {
      _showSnack('Failed to pick file: $e', isError: true);
    }
  }

  String _buildHtmlFromInput(String raw) {
    if (_rawHtml) return raw;
    final paragraphs = raw
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .map((line) => '<p>${const HtmlEscape().convert(line)}</p>')
        .join('');
    return paragraphs.isEmpty ? '<p></p>' : paragraphs;
  }

  Future<void> _handleSend() async {
    final subject = _subjectController.text.trim();
    final bodyRaw = _bodyController.text.trim();

    if (subject.isEmpty) {
      _showSnack('Please enter an email subject.', isError: true);
      return;
    }
    if (subject.length > 200) {
      _showSnack('Subject must be 200 characters or fewer.', isError: true);
      return;
    }
    if (bodyRaw.isEmpty) {
      _showSnack('Please enter the email message body.', isError: true);
      return;
    }

    List<String>? testEmails;
    List<String>? customRecipients;

    if (_targetGroup == 'TEST') {
      testEmails = _testEmailsController.text
          .split(RegExp(r'[,;\s]+'))
          .map((e) => e.trim())
          .where((e) => e.contains('@'))
          .toList();
      if (testEmails.isEmpty) {
        _showSnack('Enter at least one valid test email address.', isError: true);
        return;
      }
    } else if (_targetGroup == 'CUSTOM') {
      if (_selectedCustomEmails.isEmpty) {
        _showSnack('Select at least one recipient user.', isError: true);
        return;
      }
      customRecipients = _selectedCustomEmails.toList();
    } else if (_targetGroup == 'ALL_CLOUDSENSE') {
      final safeCount = _audience?.safeCount ?? 0;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Confirm Rollout Broadcast'),
          content: Text(
            'Send "$subject" to all ${safeCount > 0 ? safeCount : "verified"} CloudSense users?\n\nThis action queues emails immediately.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0284C7)),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Send to All Users', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
    }

    setState(() => _isSending = true);

    try {
      String? s3Bucket;
      String? s3Key;
      String? s3Filename;

      if (_attachmentBytes != null && _attachmentName != null && _attachmentMime != null) {
        final presign = await EmailCampaignService.presignAttachment(
          filename: _attachmentName!,
          contentType: _attachmentMime!,
          size: _attachmentBytes!.length,
        );
        await EmailCampaignService.uploadAttachmentToS3(
          uploadUrl: presign.uploadUrl,
          contentType: _attachmentMime!,
          bytes: _attachmentBytes!,
        );
        s3Bucket = presign.attachmentS3Bucket;
        s3Key = presign.attachmentS3Key;
        s3Filename = presign.attachmentFilename;
      }

      final queued = await EmailCampaignService.sendCampaign(
        subject: subject,
        htmlBody: _buildHtmlFromInput(bodyRaw),
        textBody: _rawHtml ? null : bodyRaw,
        targetGroup: _targetGroup,
        recipients: customRecipients,
        testEmails: testEmails,
        ctaLabel: _ctaLabelController.text,
        ctaUrl: _ctaUrlController.text,
        rawHtml: _rawHtml,
        attachmentS3Bucket: s3Bucket,
        attachmentS3Key: s3Key,
        attachmentFilename: s3Filename,
      );

      if (!mounted) return;
      setState(() {
        _isSending = false;
        _activeCampaign = queued;
      });
      _showSnack('Campaign queued (${queued.totalRecipients} recipients).');
      _startPolling(queued.campaignId);
      _loadCampaignHistory();
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSending = false);
      _showSnack(e.toString().replaceAll('Exception: ', ''), isError: true);
    }
  }

  void _startPolling(String campaignId) {
    _pollTimer?.cancel();
    if (campaignId.isEmpty) return;

    _pollTimer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      if (!mounted) {
        timer.cancel();
        return;
      }
      try {
        final updated = await EmailCampaignService.getCampaignProgress(campaignId);
        if (!mounted) return;
        setState(() => _activeCampaign = updated);
        final st = updated.status.toUpperCase();
        if (st == 'COMPLETED' || st == 'FAILED') {
          timer.cancel();
          _loadCampaignHistory();
        }
      } catch (_) {}
    });
  }

  void _showSnack(String msg, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: isError ? const Color(0xFFEF4444) : const Color(0xFF10B981),
        behavior: SnackBarBehavior.floating,
        content: Text(msg, style: const TextStyle(fontWeight: FontWeight.w600)),
      ),
    );
  }

  String _formatDate(String? raw) {
    if (raw == null || raw.isEmpty) return '-';
    try {
      final dt = DateTime.parse(raw).toLocal();
      return DateFormat('dd MMM yyyy, hh:mm a').format(dt);
    } catch (_) {
      return raw;
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = widget.isDarkMode;
    try {
      isDark = Provider.of<ThemeProvider>(context).isDarkMode;
    } catch (_) {}

    final bgColor = isDark ? const Color(0xFF0A121A) : const Color(0xFFF1F5F9);
    final cardBg = isDark ? const Color(0xFF132230) : Colors.white;
    final surfaceBg = isDark ? const Color(0xFF0F1A24) : const Color(0xFFF8FAFC);
    final borderColor = isDark ? const Color(0xFF24364A) : const Color(0xFFE2E8F0);
    final textStrong = isDark ? const Color(0xFFF1F5F9) : const Color(0xFF0F172A);
    final textSubtle = isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    final appBarColor = isDark ? const Color(0xFF101B26) : const Color(0xFF0284C7);
    final isMobile = MediaQuery.of(context).size.width < 760;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: appBarColor,
        leading: WebContextMenuLink(
          routePath: '/admin',
          label: 'Admin Dashboard',
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
            tooltip: 'Back to Admin Dashboard',
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.campaign_rounded, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                isMobile ? 'Email Campaigns' : 'CloudSense Email & Rollout Portal',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: isMobile ? 16 : 19,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh Audience & Campaigns',
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
            onPressed: _loadInitialData,
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 12 : 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildAudienceSummaryBar(
                    isDark: isDark,
                    cardBg: cardBg,
                    borderColor: borderColor,
                    textStrong: textStrong,
                    textSubtle: textSubtle,
                  ),
                  const SizedBox(height: 16),
                  if (_activeCampaign != null) ...[
                    _buildLiveProgressCard(
                      campaign: _activeCampaign!,
                      isDark: isDark,
                      cardBg: cardBg,
                      borderColor: borderColor,
                      textStrong: textStrong,
                      textSubtle: textSubtle,
                    ),
                    const SizedBox(height: 16),
                  ],
                  _buildComposeCard(
                    isDark: isDark,
                    isMobile: isMobile,
                    cardBg: cardBg,
                    surfaceBg: surfaceBg,
                    borderColor: borderColor,
                    textStrong: textStrong,
                    textSubtle: textSubtle,
                  ),
                  const SizedBox(height: 16),
                  _buildCampaignHistoryCard(
                    isDark: isDark,
                    cardBg: cardBg,
                    surfaceBg: surfaceBg,
                    borderColor: borderColor,
                    textStrong: textStrong,
                    textSubtle: textSubtle,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAudienceSummaryBar({
    required bool isDark,
    required Color cardBg,
    required Color borderColor,
    required Color textStrong,
    required Color textSubtle,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: _isLoadingAudience
          ? Row(
              children: [
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 10),
                Text('Loading verified CloudSense audience...',
                    style: TextStyle(color: textSubtle, fontSize: 12.5)),
              ],
            )
          : _audienceError != null
              ? Row(
                  children: [
                    const Icon(Icons.error_outline, color: Color(0xFFEF4444), size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(_audienceError!,
                          style: const TextStyle(color: Color(0xFFEF4444), fontSize: 12)),
                    ),
                    TextButton(onPressed: _loadAudience, child: const Text('Retry')),
                  ],
                )
              : Wrap(
                  spacing: 14,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.verified_user_rounded,
                            color: Color(0xFF10B981), size: 18),
                        const SizedBox(width: 6),
                        Text(
                          '${_audience?.safeCount ?? 0} Verified Recipients',
                          style: TextStyle(
                            color: textStrong,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    _statBadge(
                      'Total Unique: ${_audience?.totalUnique ?? 0}',
                      const Color(0xFF0284C7),
                    ),
                    Tooltip(
                      message: _audience?.excludedBreakdown.entries
                              .map((e) => '${e.key}: ${e.value}')
                              .join('\n') ??
                          'Filtered invalid/unconfirmed/suppressed addresses',
                      child: _statBadge(
                        'Filtered Out: ${_audience?.excludedCount ?? 0}',
                        const Color(0xFFF59E0B),
                      ),
                    ),
                    Text(
                      'Auto Welcome Emails active on Cognito PostConfirmation',
                      style: TextStyle(color: textSubtle, fontSize: 11.5),
                    ),
                  ],
                ),
    );
  }

  Widget _statBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.45)),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 11.5, fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _buildLiveProgressCard({
    required EmailCampaign campaign,
    required bool isDark,
    required Color cardBg,
    required Color borderColor,
    required Color textStrong,
    required Color textSubtle,
  }) {
    final isDone = campaign.status.toUpperCase() == 'COMPLETED';
    final color = isDone ? const Color(0xFF10B981) : const Color(0xFF0284C7);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.5), width: 1.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(isDone ? Icons.check_circle_rounded : Icons.send_rounded,
                  color: color, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${isDone ? "Completed" : "Sending"}: ${campaign.subject}',
                  style: TextStyle(color: textStrong, fontWeight: FontWeight.bold, fontSize: 13.5),
                ),
              ),
              Text(
                '${campaign.progressPercent}% (${campaign.sentCount + campaign.failedCount}/${campaign.totalRecipients})',
                style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: 12.5),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: campaign.progressFraction,
              minHeight: 8,
              backgroundColor: borderColor,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Campaign ID: ${campaign.campaignId} • Sent: ${campaign.sentCount} • Failed: ${campaign.failedCount}',
            style: TextStyle(color: textSubtle, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildComposeCard({
    required bool isDark,
    required bool isMobile,
    required Color cardBg,
    required Color surfaceBg,
    required Color borderColor,
    required Color textStrong,
    required Color textSubtle,
  }) {
    final safeCount = _audience?.safeCount ?? 0;
    final allUsers = _audience?.users ?? [];
    final q = _userSearchController.text.trim().toLowerCase();
    final filteredUsers = q.isEmpty
        ? allUsers
        : allUsers
            .where((u) =>
                u.email.toLowerCase().contains(q) || u.name.toLowerCase().contains(q))
            .toList();

    return Container(
      padding: EdgeInsets.all(isMobile ? 14 : 20),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Compose Email Campaign / Update Rollout',
            style: TextStyle(color: textStrong, fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),

          // Target Group Selector
          Text('Target Audience',
              style: TextStyle(color: textSubtle, fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _targetPill('TEST', 'Test Email', Icons.science_outlined),
              _targetPill('CUSTOM', 'Custom Users', Icons.group_add_outlined),
              _targetPill('INTERNAL_TEAM', 'Internal Team', Icons.badge_outlined),
              _targetPill('ALL_CLOUDSENSE', 'All $safeCount Verified Users',
                  Icons.public_rounded),
            ],
          ),
          const SizedBox(height: 14),

          if (_targetGroup == 'TEST') ...[
            TextField(
              controller: _testEmailsController,
              style: TextStyle(color: textStrong, fontSize: 13),
              decoration: InputDecoration(
                labelText: 'Test Recipient Email(s) (comma-separated)',
                labelStyle: TextStyle(color: textSubtle, fontSize: 12),
                prefixIcon: const Icon(Icons.alternate_email_rounded, size: 18),
                filled: true,
                fillColor: surfaceBg,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 12),
          ],

          if (_targetGroup == 'CUSTOM') ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: surfaceBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: borderColor),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Select Recipients (${_selectedCustomEmails.length} selected)',
                        style: TextStyle(
                            color: textStrong, fontWeight: FontWeight.w700, fontSize: 12.5),
                      ),
                      if (_selectedCustomEmails.isNotEmpty)
                        TextButton(
                          onPressed: () => setState(() => _selectedCustomEmails.clear()),
                          child: const Text('Clear'),
                        ),
                    ],
                  ),
                  TextField(
                    controller: _userSearchController,
                    onChanged: (_) => setState(() {}),
                    style: TextStyle(color: textStrong, fontSize: 12.5),
                    decoration: InputDecoration(
                      hintText: 'Search users by email or name...',
                      hintStyle: TextStyle(color: textSubtle, fontSize: 12),
                      prefixIcon: const Icon(Icons.search, size: 18),
                      isDense: true,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 190),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: filteredUsers.length,
                      itemBuilder: (ctx, i) {
                        final u = filteredUsers[i];
                        final checked = _selectedCustomEmails.contains(u.email);
                        return CheckboxListTile(
                          dense: true,
                          value: checked,
                          controlAffinity: ListTileControlAffinity.leading,
                          title: Text(u.email, style: TextStyle(color: textStrong, fontSize: 12)),
                          subtitle: u.name.isNotEmpty
                              ? Text(u.name, style: TextStyle(color: textSubtle, fontSize: 11))
                              : null,
                          onChanged: (val) {
                            setState(() {
                              if (val == true) {
                                _selectedCustomEmails.add(u.email);
                              } else {
                                _selectedCustomEmails.remove(u.email);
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
            const SizedBox(height: 12),
          ],

          // Subject
          TextField(
            controller: _subjectController,
            maxLength: 200,
            style: TextStyle(color: textStrong, fontSize: 13),
            decoration: InputDecoration(
              labelText: 'Email Subject *',
              hintText: 'e.g. New Feature Live: Support & Complaint Portal',
              labelStyle: TextStyle(color: textSubtle, fontSize: 12),
              filled: true,
              fillColor: surfaceBg,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
          const SizedBox(height: 8),

          // Message Body
          TextField(
            controller: _bodyController,
            minLines: 4,
            maxLines: 10,
            style: TextStyle(color: textStrong, fontSize: 13),
            decoration: InputDecoration(
              labelText: _rawHtml ? 'Raw HTML Body *' : 'Message Body *',
              hintText: _rawHtml
                  ? '<p>Hello,</p><p>Write full HTML here...</p>'
                  : 'Write your update announcement here...',
              labelStyle: TextStyle(color: textSubtle, fontSize: 12),
              alignLabelWithHint: true,
              filled: true,
              fillColor: surfaceBg,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
          const SizedBox(height: 8),

          SwitchListTile(
            dense: true,
            contentPadding: EdgeInsets.zero,
            title: Text('Use Raw HTML (bypass CloudSense header/footer wrapper)',
                style: TextStyle(color: textStrong, fontSize: 12.5)),
            value: _rawHtml,
            onChanged: (v) => setState(() => _rawHtml = v),
          ),

          if (!_rawHtml) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ctaLabelController,
                    style: TextStyle(color: textStrong, fontSize: 12.5),
                    decoration: InputDecoration(
                      labelText: 'CTA Button Label',
                      labelStyle: TextStyle(color: textSubtle, fontSize: 11.5),
                      isDense: true,
                      filled: true,
                      fillColor: surfaceBg,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _ctaUrlController,
                    style: TextStyle(color: textStrong, fontSize: 12.5),
                    decoration: InputDecoration(
                      labelText: 'CTA Button URL',
                      labelStyle: TextStyle(color: textSubtle, fontSize: 11.5),
                      isDense: true,
                      filled: true,
                      fillColor: surfaceBg,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 14),

          // Attachment & Send Row
          Wrap(
            spacing: 12,
            runSpacing: 10,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: _isSending ? null : _pickAttachment,
                    icon: const Icon(Icons.attach_file_rounded, size: 17),
                    label: Text(
                      _attachmentName == null
                          ? 'Attach PDF / Image (Max 7 MB)'
                          : '${_attachmentName!} (${(_attachmentBytes!.length / 1024).toStringAsFixed(0)} KB)',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  if (_attachmentName != null)
                    IconButton(
                      tooltip: 'Remove attachment',
                      icon: const Icon(Icons.close, size: 18, color: Color(0xFFEF4444)),
                      onPressed: _isSending
                          ? null
                          : () => setState(() {
                                _attachmentBytes = null;
                                _attachmentName = null;
                                _attachmentMime = null;
                              }),
                    ),
                ],
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _targetGroup == 'ALL_CLOUDSENSE'
                      ? const Color(0xFF10B981)
                      : const Color(0xFF0284C7),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: _isSending ? null : _handleSend,
                icon: _isSending
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Icon(Icons.send_rounded, size: 17),
                label: Text(
                  _isSending ? 'Queueing...' : 'Send Campaign',
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _targetPill(String value, String label, IconData icon) {
    final selected = _targetGroup == value;
    final color = value == 'ALL_CLOUDSENSE'
        ? const Color(0xFF10B981)
        : const Color(0xFF0284C7);
    return ChoiceChip(
      selected: selected,
      showCheckmark: false,
      avatar: Icon(icon, size: 15, color: selected ? Colors.white : color),
      label: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
      selectedColor: color,
      labelStyle: TextStyle(color: selected ? Colors.white : null),
      onSelected: (_) => setState(() => _targetGroup = value),
    );
  }

  Widget _buildCampaignHistoryCard({
    required bool isDark,
    required Color cardBg,
    required Color surfaceBg,
    required Color borderColor,
    required Color textStrong,
    required Color textSubtle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Campaigns (${_campaigns.length})',
                style: TextStyle(color: textStrong, fontSize: 15, fontWeight: FontWeight.w800),
              ),
              IconButton(
                tooltip: 'Refresh History',
                icon: Icon(Icons.refresh_rounded, size: 18, color: textSubtle),
                onPressed: _loadCampaignHistory,
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (_isLoadingHistory)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_historyError != null)
            Text(_historyError!,
                style: const TextStyle(color: Color(0xFFEF4444), fontSize: 12))
          else if (_campaigns.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text('No campaigns sent yet.', style: TextStyle(color: textSubtle)),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _campaigns.length,
              separatorBuilder: (_, __) => Divider(color: borderColor, height: 12),
              itemBuilder: (ctx, i) {
                final c = _campaigns[i];
                final isCompleted = c.status.toUpperCase() == 'COMPLETED';
                final statusColor =
                    isCompleted ? const Color(0xFF10B981) : const Color(0xFFF59E0B);
                return ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    c.subject,
                    style: TextStyle(color: textStrong, fontWeight: FontWeight.w700, fontSize: 13),
                  ),
                  subtitle: Text(
                    'Target: ${c.targetGroup} • Sent: ${c.sentCount}/${c.totalRecipients} • Failed: ${c.failedCount} • ${_formatDate(c.createdAt)}',
                    style: TextStyle(color: textSubtle, fontSize: 11.5),
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: statusColor),
                    ),
                    child: Text(
                      c.status,
                      style: TextStyle(
                          color: statusColor, fontSize: 10.5, fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
