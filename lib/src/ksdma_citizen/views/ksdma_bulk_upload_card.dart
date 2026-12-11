// ignore: deprecated_member_use
import 'package:universal_html/html.dart' as html;
import 'dart:convert';
import 'dart:typed_data';
import 'package:excel/excel.dart' hide Border;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/ksdma_models.dart';
import '../services/ksdma_state_service.dart';
import 'package:cloud_sense_webapp/src/utils/DeleteDevice.dart';

class KsdmaBulkUploadCard extends StatefulWidget {
  final String title;
  final String subtitle;

  const KsdmaBulkUploadCard({
    super.key,
    this.title = 'Bulk Data Upload (Multi-Station Excel / CSV)',
    this.subtitle =
        'Upload daily observations for multiple stations together (or one selected station) using a single Excel (.xlsx) or CSV file.',
  });

  @override
  State<KsdmaBulkUploadCard> createState() => _KsdmaBulkUploadCardState();
}

class _KsdmaBulkUploadCardState extends State<KsdmaBulkUploadCard> {
  static const String _allStationsValue = 'ALL_STATIONS';

  String _selectedUploadTarget = _allStationsValue;
  String? _selectedFileName;
  Uint8List? _uploadedBytes;
  bool _isProcessingUpload = false;

  void _showToast(String msg, {bool isError = false}) {
    DeleteDeviceUtils.showToastNotification(
      context: context,
      title: isError ? 'Alert' : 'Notice',
      message: msg,
      isError: isError,
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<KsdmaStateService>(context);
    final approvedManualStations = state.stations
        .where((s) =>
            !s.stationId.startsWith('WS_') &&
            s.category != StationCategory.aws &&
            s.approvalStatus == ApprovalStatus.approved)
        .toList();

    final bool hasValidSelection = _selectedUploadTarget == _allStationsValue ||
        approvedManualStations.any((s) => s.stationId == _selectedUploadTarget);
    if (!hasValidSelection) {
      _selectedUploadTarget = _allStationsValue;
    }

    final KsdmaStation? singleTargetStation = _selectedUploadTarget == _allStationsValue
        ? null
        : approvedManualStations.firstWhere(
            (s) => s.stationId == _selectedUploadTarget,
            orElse: () => approvedManualStations.first,
          );

    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.upload_file, color: Color(0xFFD97706), size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _showUploadGuideDialog(context),
                  icon: const Icon(Icons.help_outline, size: 16, color: Color(0xFFD97706)),
                  label: const Text(
                    'Upload Guide',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFFD97706)),
                  ),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              widget.subtitle,
              style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 14),

            const Text(
              'Upload Scope / Target Station:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF1E293B)),
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: _selectedUploadTarget,
              dropdownColor: Colors.white,
              style: const TextStyle(color: Color(0xFF0F172A), fontSize: 12.5, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFFF8FAFC),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFCBD5E1))),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFCBD5E1))),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFD97706))),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
              isExpanded: true,
              items: [
                const DropdownMenuItem(
                  value: _allStationsValue,
                  child: Text(
                    'All Approved Stations (Multi-Station Excel/CSV via Station ID column)',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                ...approvedManualStations.map((stn) {
                  final userPart = stn.ownerName.isNotEmpty ? stn.ownerName : 'Volunteer';
                  final locName = (stn.measurementLocation.isNotEmpty &&
                          stn.measurementLocation != 'Site' &&
                          stn.measurementLocation != 'Main Site')
                      ? ' — ${stn.measurementLocation}'
                      : '';
                  return DropdownMenuItem(
                    value: stn.stationId,
                    child: Text(
                      '$userPart | ${stn.stationId}$locName • ${stn.instrumentType.displayName} (${stn.district})',
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }),
              ],
              onChanged: (val) {
                if (val != null) setState(() => _selectedUploadTarget = val);
              },
            ),

            const SizedBox(height: 14),

            InkWell(
              onTap: _pickAndReadFile,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                decoration: BoxDecoration(
                  color: _selectedFileName != null ? const Color(0xFFF0FDF4) : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _selectedFileName != null ? const Color(0xFF16A34A) : const Color(0xFFCBD5E1),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      _selectedFileName != null ? Icons.task_alt : Icons.cloud_upload_outlined,
                      size: 34,
                      color: _selectedFileName != null ? const Color(0xFF16A34A) : const Color(0xFF64748B),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _selectedFileName ?? 'Drop Excel (.xlsx) or CSV file, or tap to choose',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: _selectedFileName != null ? const Color(0xFF15803D) : const Color(0xFF475569),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (_selectedFileName != null)
                      const Text(
                        'Tap again to change file',
                        style: TextStyle(fontSize: 10, color: Color(0xFF166534)),
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 14),

            SizedBox(
              width: double.infinity,
              height: 42,
              child: ElevatedButton.icon(
                onPressed: _isProcessingUpload
                    ? null
                    : () => _processAndSubmit(state, approvedManualStations, singleTargetStation),
                icon: _isProcessingUpload
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.file_upload, size: 18),
                label: Text(
                  _isProcessingUpload ? 'Validating & Uploading...' : 'Validate & Upload Dataset',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD97706),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _pickAndReadFile() {
    try {
      final uploadInput = html.FileUploadInputElement()..accept = '.csv,.txt,.xlsx';
      uploadInput.click();

      uploadInput.onChange.listen((e) {
        final files = uploadInput.files;
        if (files != null && files.isNotEmpty) {
          final file = files[0];
          final reader = html.FileReader();
          reader.readAsArrayBuffer(file);
          reader.onLoadEnd.listen((e) {
            final result = reader.result;
            Uint8List? bytes;
            if (result is ByteBuffer) {
              bytes = result.asUint8List();
            } else if (result is Uint8List) {
              bytes = result;
            } else if (result is List<int>) {
              bytes = Uint8List.fromList(result);
            }

            if (bytes != null) {
              setState(() {
                _selectedFileName = file.name;
                _uploadedBytes = bytes;
              });
              _showToast('File "${file.name}" loaded successfully! Ready for validation & upload.');
            }
          });
        }
      });
    } catch (e) {
      debugPrint('File picker notice: $e');
    }
  }

  List<List<String>> _extractRowsFromFile(Uint8List bytes, String fileName) {
    final isZipOrXlsx = fileName.toLowerCase().endsWith('.xlsx') ||
        (bytes.length >= 2 && bytes[0] == 0x50 && bytes[1] == 0x4B);

    if (isZipOrXlsx) {
      final excel = Excel.decodeBytes(bytes);
      if (excel.tables.isEmpty) {
        throw Exception('Excel workbook has no sheets.');
      }
      final firstSheet = excel.tables.values.first;
      final rows = <List<String>>[];
      for (final row in firstSheet.rows) {
        final parsed = row.map((cell) => (cell?.value?.toString() ?? '').trim()).toList();
        if (parsed.any((c) => c.isNotEmpty)) {
          rows.add(parsed);
        }
      }
      return rows;
    }

    final rawText = utf8.decode(bytes, allowMalformed: true).replaceAll('\uFEFF', '').replaceAll('\u200B', '').trim();
    if (rawText.isEmpty) return [];

    final lines = rawText.split(RegExp(r'\r?\n')).where((l) => l.trim().isNotEmpty).toList();
    if (lines.isEmpty) return [];

    String detectDelimiter(String sampleLine) {
      if (sampleLine.contains('\t')) return '\t';
      if (sampleLine.contains(';')) return ';';
      if (sampleLine.contains('|')) return '|';
      return ',';
    }

    final delimiter = detectDelimiter(lines[0]);
    return lines
        .map((line) => line.split(delimiter).map((c) => c.trim().replaceAll('"', '').replaceAll("'", '')).toList())
        .toList();
  }

  DateTime? _parseDate(String raw) {
    if (raw.trim().isEmpty) return null;
    final s = raw.trim();
    final iso = DateTime.tryParse(s);
    if (iso != null) return iso.toLocal();

    final datePart = s.split(RegExp(r'[\sT]+'))[0];
    final tokens = datePart.split(RegExp(r'[-/.]'));
    if (tokens.length == 3) {
      int? p1 = int.tryParse(tokens[0]);
      int? p2 = int.tryParse(tokens[1]);
      int? p3 = int.tryParse(tokens[2]);

      if (p2 == null) {
        const months = ['jan', 'feb', 'mar', 'apr', 'may', 'jun', 'jul', 'aug', 'sep', 'oct', 'nov', 'dec'];
        final monthIdx = months.indexWhere((m) => tokens[1].toLowerCase().startsWith(m));
        if (monthIdx != -1) p2 = monthIdx + 1;
      }

      if (p1 != null && p2 != null && p3 != null) {
        if (p1 > 1000) return DateTime(p1, p2, p3);
        if (p3 > 1000) {
          if (p2 > 12) return DateTime(p3, p1, p2);
          return DateTime(p3, p2, p1);
        }
        if (p3 < 100) {
          final fullYear = 2000 + p3;
          if (p2 > 12) return DateTime(fullYear, p1, p2);
          return DateTime(fullYear, p2, p1);
        }
      }
    }
    return null;
  }

  TimeOfDay _parseTime(String raw) {
    if (raw.trim().isEmpty) return const TimeOfDay(hour: 8, minute: 0);
    final match = RegExp(r'(\d{1,2}):(\d{2})').firstMatch(raw);
    if (match != null) {
      int h = int.tryParse(match.group(1)!) ?? 8;
      int m = int.tryParse(match.group(2)!) ?? 0;
      final sLower = raw.toLowerCase();
      if (sLower.contains('pm') && h < 12) h += 12;
      if (sLower.contains('am') && h == 12) h = 0;
      return TimeOfDay(hour: h.clamp(0, 23), minute: m.clamp(0, 59));
    }
    return const TimeOfDay(hour: 8, minute: 0);
  }

  Future<void> _processAndSubmit(
    KsdmaStateService state,
    List<KsdmaStation> approvedStations,
    KsdmaStation? singleTargetStation,
  ) async {
    if (_uploadedBytes == null || _uploadedBytes!.isEmpty || _selectedFileName == null) {
      _showToast('Please choose an Excel (.xlsx) or CSV file first before tapping Upload.', isError: true);
      return;
    }

    setState(() => _isProcessingUpload = true);

    try {
      final rows = _extractRowsFromFile(_uploadedBytes!, _selectedFileName!);
      if (rows.length < 2) {
        throw Exception('File is empty or missing data rows.');
      }

      final headerCols = rows[0].map((c) => c.trim().replaceAll('"', '').replaceAll("'", '').toLowerCase()).toList();
      final int stnIdIdx = headerCols.indexWhere((c) => c.contains('station') || c.contains('device') || c.contains('stn') || (c.contains('id') && !c.contains('date') && !c.contains('valid')));
      final int instTypeIdx = headerCols.indexWhere((c) => c.contains('instrument') || (c.contains('type') && !c.contains('boundary') && !c.contains('data')));
      final int dateIdx = headerCols.indexWhere((c) => (c.contains('date') || c.contains('timestamp') || c.contains('day') || c.contains('created') || c.contains('dt') || c.contains('when')) && !c.contains('type') && !c.contains('station') && !c.contains('update'));
      final int timeIdx = headerCols.indexWhere((c) => c.contains('time') && !c.contains('date') && !c.contains('timestamp'));
      final int rainIdx = headerCols.indexWhere((c) => c.contains('rain') || c.contains('precip') || c.contains('rf') || c.contains('fall') || c.contains('val') || c.contains('reading') || c.contains('mm'));
      final int maxTempIdx = headerCols.indexWhere((c) => c.contains('max') || c.contains('maxtemp') || c.contains('tmax') || (c.contains('temp') && !c.contains('min')));
      final int minTempIdx = headerCols.indexWhere((c) => c.contains('min') || c.contains('mintemp') || c.contains('tmin'));
      final int humIdx = headerCols.indexWhere((c) => c.contains('hum') || c.contains('rh') || c.contains('humidity'));
      final int riverIdx = headerCols.indexWhere((c) => c.contains('river') || c.contains('water') || c.contains('level') || c.contains('wl') || c.contains('stage'));

      final bool isMultiStationMode = singleTargetStation == null;
      if (isMultiStationMode && stnIdIdx == -1) {
        throw Exception('Multi-station upload requires a "Station ID" (or "Device ID") column in the header.');
      }

      if (singleTargetStation != null) {
        if (singleTargetStation.approvalStatus != ApprovalStatus.approved) {
          throw Exception('Operation Blocked: Station "${singleTargetStation.stationId}" is not approved.');
        }
        final hasRain = rainIdx != -1;
        final hasTemp = maxTempIdx != -1 || minTempIdx != -1;
        final hasRiver = riverIdx != -1;
        if (singleTargetStation.instrumentType == InstrumentType.rainGauge && (hasRiver || (hasTemp && !hasRain))) {
          throw Exception('Instrument Mismatch: "${singleTargetStation.stationId}" is a Rain Gauge.');
        }
        if (singleTargetStation.instrumentType == InstrumentType.riverGauge && (hasRain || hasTemp)) {
          throw Exception('Instrument Mismatch: "${singleTargetStation.stationId}" is a River Gauge.');
        }
        if (singleTargetStation.instrumentType == InstrumentType.maxMinThermometer && (hasRain || hasRiver)) {
          throw Exception('Instrument Mismatch: "${singleTargetStation.stationId}" is a Thermometer.');
        }
        if (singleTargetStation.instrumentType == InstrumentType.hygrometer && (hasRain || hasRiver || hasTemp)) {
          throw Exception('Instrument Mismatch: "${singleTargetStation.stationId}" is a Hygrometer.');
        }
      }

      final Map<String, KsdmaStation> stationLookup = {
        for (final s in state.approvedStations) s.stationId.toLowerCase(): s,
        for (final s in approvedStations) s.stationId.toLowerCase(): s,
      };

      final List<KsdmaObservation> parsedObservations = [];
      final Set<String> seenDatesInFile = {};
      final Set<String> duplicateDatesInFile = {};
      final Set<String> duplicateDatesInDb = {};
      final Set<String> uploadedStationIds = {};

      for (int i = 1; i < rows.length; i++) {
        final lineNo = i + 1;
        final row = rows[i];
        if (row.every((c) => c.trim().isEmpty)) continue;

        KsdmaStation rowStation;
        if (isMultiStationMode) {
          final rawStnId = stnIdIdx < row.length ? row[stnIdIdx].trim() : '';
          if (rawStnId.isEmpty) {
            throw Exception('Missing Station ID (Row $lineNo): Every row in multi-station mode must specify a valid Station ID.');
          }
          final matched = stationLookup[rawStnId.toLowerCase()];
          if (matched == null || matched.approvalStatus != ApprovalStatus.approved) {
            throw Exception('Invalid Station (Row $lineNo): Station "$rawStnId" not found or not approved.');
          }
          rowStation = matched;
        } else {
          rowStation = singleTargetStation;
          if (stnIdIdx != -1 && stnIdIdx < row.length) {
            final rowStnId = row[stnIdIdx].trim();
            if (rowStnId.isNotEmpty && rowStnId.toLowerCase() != singleTargetStation.stationId.toLowerCase()) {
              throw Exception('Station Mismatch (Row $lineNo): File has "$rowStnId", but "${singleTargetStation.stationId}" is selected. Switch scope to "All Approved Stations" for multi-station upload.');
            }
          }
        }

        if (instTypeIdx != -1 && instTypeIdx < row.length) {
          final rowInstType = row[instTypeIdx].trim().toLowerCase();
          if (rowInstType.isNotEmpty) {
            final targetTypeStr = rowStation.instrumentType.displayName.toLowerCase();
            if (!targetTypeStr.contains(rowInstType) && !rowInstType.contains(targetTypeStr.split(' ')[0])) {
              throw Exception('Instrument Mismatch (Row $lineNo): Row specifies "$rowInstType", but "${rowStation.stationId}" is "${rowStation.instrumentType.displayName}".');
            }
          }
        }

        String dateStr = dateIdx != -1 && dateIdx < row.length ? row[dateIdx] : '';
        DateTime? parsedDate = _parseDate(dateStr);
        if (parsedDate == null) {
          for (int c = 0; c < row.length; c++) {
            if (c != stnIdIdx && c != instTypeIdx && c != rainIdx && c != riverIdx && c != maxTempIdx && c != minTempIdx && c != humIdx) {
              final dt = _parseDate(row[c]);
              if (dt != null) {
                parsedDate = dt;
                dateStr = row[c];
                break;
              }
            }
          }
        }

        if (parsedDate == null) {
          throw Exception('Date Error (Row $lineNo): Could not parse date "$dateStr".');
        }

        final obsDate = parsedDate;
        final timeStr = timeIdx != -1 && timeIdx < row.length ? row[timeIdx] : dateStr;
        final obsTime = _parseTime(timeStr);

        final dateKey = '${rowStation.stationId}_${obsDate.year}-${obsDate.month.toString().padLeft(2, '0')}-${obsDate.day.toString().padLeft(2, '0')}';
        if (seenDatesInFile.contains(dateKey)) {
          duplicateDatesInFile.add('${rowStation.stationId} ($dateKey)');
        } else {
          seenDatesInFile.add(dateKey);
        }

        final existsInDb = state.observations.any((o) =>
            !o.isRemoved &&
            o.stationId.toLowerCase() == rowStation.stationId.toLowerCase() &&
            o.observationDate.year == obsDate.year &&
            o.observationDate.month == obsDate.month &&
            o.observationDate.day == obsDate.day);
        if (existsInDb) {
          duplicateDatesInDb.add('${rowStation.stationId} ($dateKey)');
        }

        double? rainfall = rainIdx != -1 && rainIdx < row.length ? double.tryParse(row[rainIdx]) : null;
        double? maxTemp = maxTempIdx != -1 && maxTempIdx < row.length ? double.tryParse(row[maxTempIdx]) : null;
        double? minTemp = minTempIdx != -1 && minTempIdx < row.length ? double.tryParse(row[minTempIdx]) : null;
        double? humidity = humIdx != -1 && humIdx < row.length ? double.tryParse(row[humIdx]) : null;
        double? riverLevel = riverIdx != -1 && riverIdx < row.length ? double.tryParse(row[riverIdx]) : null;

        if (rainfall != null && (rainfall < 0.0 || rainfall > 500.0)) {
          throw Exception('Data Sanity Error (Row $lineNo): Rainfall ($rainfall mm) must be 0–500 mm.');
        }
        if (maxTemp != null && (maxTemp < -5.0 || maxTemp > 50.0)) {
          throw Exception('Data Sanity Error (Row $lineNo): Max Temp ($maxTemp °C) must be -5 to 50 °C.');
        }
        if (minTemp != null && (minTemp < -5.0 || minTemp > 50.0)) {
          throw Exception('Data Sanity Error (Row $lineNo): Min Temp ($minTemp °C) must be -5 to 50 °C.');
        }
        if (humidity != null && (humidity < 0.0 || humidity > 100.0)) {
          throw Exception('Data Sanity Error (Row $lineNo): Humidity ($humidity %) must be 0–100%.');
        }
        if (riverLevel != null && (riverLevel < 0.0 || riverLevel > 100.0)) {
          throw Exception('Data Sanity Error (Row $lineNo): River Level ($riverLevel m) must be 0–100 m.');
        }

        if (rowStation.instrumentType == InstrumentType.rainGauge) {
          riverLevel = null; maxTemp = null; minTemp = null; humidity = null;
        } else if (rowStation.instrumentType == InstrumentType.riverGauge) {
          rainfall = null; maxTemp = null; minTemp = null; humidity = null;
        } else if (rowStation.instrumentType == InstrumentType.maxMinThermometer) {
          rainfall = null; riverLevel = null; humidity = null;
        } else if (rowStation.instrumentType == InstrumentType.hygrometer) {
          rainfall = null; riverLevel = null; maxTemp = null; minTemp = null;
        }

        uploadedStationIds.add(rowStation.stationId);
        parsedObservations.add(KsdmaObservation(
          observationId: 'OBS_${rowStation.stationId}_${obsDate.year}_${obsDate.month}_${obsDate.day}_${obsTime.hour}_${obsTime.minute}_$i',
          stationId: rowStation.stationId,
          submittedByUserId: state.currentUser.userId.isNotEmpty ? state.currentUser.userId : rowStation.ownerUserId,
          observationDate: obsDate,
          observationTime: obsTime,
          submissionTimestamp: DateTime(obsDate.year, obsDate.month, obsDate.day, obsTime.hour, obsTime.minute),
          rainfallMm: rainfall,
          maxTemperatureC: maxTemp,
          minTemperatureC: minTemp,
          humidityPercent: humidity,
          riverWaterLevelM: riverLevel,
          source: 'BULK_CSV_UPLOAD',
        ));
      }

      if (parsedObservations.isEmpty) {
        throw Exception('No valid data rows found in file!');
      }

      final allDupes = {...duplicateDatesInFile, ...duplicateDatesInDb}.toList();
      if (allDupes.isNotEmpty) {
        throw Exception('Duplicate Date Error: Upload CANCELLED (${allDupes.take(5).join(', ')}).');
      }

      final count = await state.addBulkObservations(parsedObservations);
      if (count == 0) {
        throw Exception('Database Upload Failed: 0 records were saved. Please check network/server status.');
      }

      setState(() {
        _selectedFileName = null;
        _uploadedBytes = null;
      });

      _showToast('Bulk Upload Successful! $count record(s) saved across ${uploadedStationIds.length} station(s).');
    } catch (e) {
      _showToast(e.toString().replaceAll('Exception:', '').trim(), isError: true);
    } finally {
      if (mounted) setState(() => _isProcessingUpload = false);
    }
  }

  void _downloadSampleTemplate() {
    const sampleCsv =
        'Station ID,Observation Date,Observation Time,Rainfall (mm),Max Temp (C),Min Temp (C),Humidity (%),River Level (m)\n'
        'RG-001,2026-12-11,08:30,12.4,,,,\n'
        'RL-002,2026-12-11,08:30,,,,,3.45\n'
        'TM-003,2026-12-11,08:30,,31.2,23.8,,\n';
    final bytes = utf8.encode(sampleCsv);
    final blob = html.Blob([bytes], 'text/csv');
    final url = html.Url.createObjectUrlFromBlob(blob);
    html.AnchorElement(href: url)
      ..setAttribute('download', 'KSDMA_MultiStation_Bulk_Template.csv')
      ..click();
    html.Url.revokeObjectUrl(url);
  }

  void _showUploadGuideDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: const [
            Icon(Icons.help_outline, color: Color(0xFFD97706), size: 24),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Multi-Station Bulk Upload Guide',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
              ),
            ),
          ],
        ),
        content: SizedBox(
          width: 500,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Upload daily observations for 60+ department or volunteer stations in a single Excel (.xlsx) or CSV (.csv) file:',
                  style: TextStyle(fontSize: 12, color: Color(0xFF475569)),
                ),
                const SizedBox(height: 12),
                const Text('• Multi-Station Mode: Keep "All Approved Stations" selected and include a "Station ID" column.', style: TextStyle(fontSize: 11.5)),
                const SizedBox(height: 6),
                const Text('• Required Columns: Station ID, Observation Date (YYYY-MM-DD or DD/MM/YYYY), plus parameter columns (Rainfall, Max Temp, Min Temp, Humidity, River Level).', style: TextStyle(fontSize: 11.5)),
                const SizedBox(height: 6),
                const Text('• Validation: Each row is validated against its station\'s approved instrument type and sanity ranges.', style: TextStyle(fontSize: 11.5)),
                const SizedBox(height: 14),
                OutlinedButton.icon(
                  onPressed: _downloadSampleTemplate,
                  icon: const Icon(Icons.download, size: 16),
                  label: const Text('Download Sample Multi-Station CSV Template', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD97706), foregroundColor: Colors.white),
            child: const Text('Got It', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
