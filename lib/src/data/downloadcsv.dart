import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:csv/csv.dart';
import 'package:intl/intl.dart';
import 'package:universal_html/html.dart' as html;
import 'package:cloud_sense_webapp/src/utils/device_config.dart';
import 'package:cloud_sense_webapp/src/utils/api_keys.dart';
import 'package:cloud_sense_webapp/src/utils/DeleteDevice.dart';
import 'package:cloud_sense_webapp/src/utils/file_download_helper.dart';

/// ---------------------------------------------------------------
///  CALL THIS FROM ANYWHERE
/// ---------------------------------------------------------------
void showCsvDownloadDialog(BuildContext context,
    {required String deviceName,
    String? hardwareDeviceId,
    Set<String>? visibleParameters,
    bool isAdmin = false}) {
  showDialog(
    context: context,
    barrierDismissible: false, // Prevent accidental close
    builder: (_) => _CsvDownloadDialog(
        deviceName: deviceName,
        hardwareDeviceId: hardwareDeviceId,
        visibleParameters: visibleParameters,
        isAdmin: isAdmin),
  );
}

/// ---------------------------------------------------------------
///  DIALOG (the whole “page” is now a dialog)
/// ---------------------------------------------------------------
class _CsvDownloadDialog extends StatefulWidget {
  final String deviceName;
  final String? hardwareDeviceId;
  final Set<String>? visibleParameters;
  final bool isAdmin;
  const _CsvDownloadDialog(
      {required this.deviceName,
      this.hardwareDeviceId,
      this.visibleParameters,
      this.isAdmin = false});

  @override
  State<_CsvDownloadDialog> createState() => _CsvDownloadDialogState();
}

class _CsvDownloadDialogState extends State<_CsvDownloadDialog> {
  DateTime? _startDate;
  DateTime? _endDate;
  List<List<dynamic>> _csvRows = [];

  // Field Selection
  static const List<String> _allFields = [
    'Topic',
    'FirmwareVersion',
    'SDcardStatus',
    'CurrentTemperature',
    'Temperature',
    'temp',
    'CurrentHumidity',
    'Humidity',
    'LightIntensity',
    'AtmPressure',
    'WindSpeed',
    'WindDirection',
    'BatteryVoltage',
    'SignalStrength',
    'IMEINumber',
    'Latitude',
    'Longitude',
    'RainfallHourly',
    'RainfallDaily',
    'RainfallWeekly',
    'RainfallMinutly',
    'MaximumTemperature',
    'MinimumTemperature',
    'AverageTemperature',
    'MaximumHumidity',
    'MinimumHumidity',
    'AverageHumidity',
    'Visibility',
    'Radiation',
    'CurrentRelativeHumidity',
    'Rainfall',
    'RainfallCumulative',
    'AverageWindSpeed',
    'CurrentWindSpeed',
    'CurrentWindDirection',
    'MaximumWindGustSpeed',
    'MaxWindGustTime',
    'Nitrogen',
    'Phosphorus',
    'Potassium',
    'Salinity',
    'pH',
    'ElectricalConductivity',
    'TemperatureHourlyComulative',
    'HumidityHourlyComulative',
    'LuxHourlyComulative',
    'PressureHourlyComulative',
    'RainfallHourlyComulative',
    'RainfallDailyComulative',
    'RainfallWeeklyComulative',
    'RainfallMinutlyComulative',
    'CorrectedTemp',
    'CorrectedHumidity',
    'SunshineHours',
    'PAR',
    'UVRadiation',
    'SolarRadiation',
    'derived',
  ];

  // --- Group-based param display (friendly label → underlying field keys) ---
  List<_ParamGroup> _paramGroups = [];
  Set<int> _selectedGroups = {}; // indices into _paramGroups
  // _selectedFields is derived from selected groups for API
  Set<String> get _selectedFields {
    final keys = <String>{};
    for (var i = 0; i < _paramGroups.length; i++) {
      if (_selectedGroups.contains(i)) keys.addAll(_paramGroups[i].fieldKeys);
    }
    return keys;
  }

  @override
  void initState() {
    super.initState();
    _paramGroups = [];

    if (widget.visibleParameters != null &&
        widget.visibleParameters!.isNotEmpty) {
      final config = DeviceConfig.getConfig(widget.deviceName);

      if (config != null) {
        for (var vis in widget.visibleParameters!) {
          final groupKeys = <String>{};

          if (vis == 'Wind') {
            for (var p in config.parameters) {
              if (p.displayName.toLowerCase().contains('wind') ||
                  p.key.toLowerCase().contains('wind')) {
                groupKeys.add(p.key);
              }
            }
          } else {
            for (var p in config.parameters) {
              if (p.displayName == vis) {
                bool isTemp = (vis.toLowerCase() == 'temperature' ||
                    vis.toLowerCase() == 'temp');
                bool isHum = (vis.toLowerCase() == 'humidity');

                if (isTemp) {
                  groupKeys.add(p.key);
                  groupKeys.addAll([
                    'CurrentTemperature',
                    'Temperature',
                    'temp',
                    'TEMP',
                    'NowTemperature',
                    'now_temperature',
                    'CorrectedTemp',
                    'CorrectedTemperature',
                  ]);
                } else if (isHum) {
                  groupKeys.add(p.key);
                  groupKeys.addAll([
                    'CurrentHumidity',
                    'Humidity',
                    'humidity',
                    'HUMIDITY',
                    'CurrentRelativeHumidity',
                    'NowRelativeHumidity',
                    'now_relative_humidity',
                    'CorrectedHumidity',
                  ]);
                } else {
                  groupKeys.add(p.key);
                }
              }
            }
          }

          if (groupKeys.isNotEmpty) {
            _paramGroups.add(_ParamGroup(displayName: vis, fieldKeys: groupKeys));
          }
        }
      } else {
        // Fallback: one group per visible parameter
        for (var vis in widget.visibleParameters!) {
          final visLower = vis.toLowerCase().replaceAll(' ', '');
          final groupKeys = <String>{};
          for (var field in _allFields) {
            final lowerField = field.toLowerCase().replaceAll(' ', '');
            if (lowerField == visLower) {
              groupKeys.add(field);
            } else if ((visLower == 'temperature' || visLower == 'temp') &&
                (lowerField.contains('temp'))) {
              groupKeys.add(field);
            } else if (visLower == 'humidity' && lowerField.contains('hum')) {
              groupKeys.add(field);
            } else if (visLower == 'wind' && lowerField.contains('wind')) {
              groupKeys.add(field);
            }
          }
          if (visLower == 'temperature' || visLower == 'temp') {
            groupKeys.addAll([
              'CurrentTemperature',
              'Temperature',
              'temp',
              'TEMP',
              'NowTemperature',
              'now_temperature',
              'CorrectedTemp',
              'CorrectedTemperature',
            ]);
          } else if (visLower == 'humidity') {
            groupKeys.addAll([
              'CurrentHumidity',
              'Humidity',
              'humidity',
              'HUMIDITY',
              'CurrentRelativeHumidity',
              'NowRelativeHumidity',
              'now_relative_humidity',
              'CorrectedHumidity',
            ]);
          }
          if (groupKeys.isEmpty) {
            groupKeys.add(vis);
          }
          _paramGroups.add(_ParamGroup(displayName: vis, fieldKeys: groupKeys));
        }
      }
    } else {
      // No visibleParameters — show all fields individually
      for (var field in _allFields) {
        _paramGroups.add(_ParamGroup(displayName: field, fieldKeys: {field}));
      }
    }

    // Always add Derived option to parameter selection
    if (!_paramGroups.any((g) => g.displayName.toLowerCase() == 'derived')) {
      _paramGroups.add(const _ParamGroup(
        displayName: 'Derived',
        fieldKeys: {'derived'},
      ));
    }

    // All groups selected by default
    _selectedGroups = Set.from(List.generate(_paramGroups.length, (i) => i));
  }

  bool get _supportsFieldSelection {
    final name = widget.deviceName;
    return name.startsWith('SW') ||
        name.startsWith('WJ') ||
        name.startsWith('WA') ||
        name.startsWith('PC') ||
        name.startsWith('GP') ||
        name.startsWith('CF') ||
        name.startsWith('VD') ||
        name.startsWith('SV') ||
        name.startsWith('KD') ||
        name.startsWith('NA') ||
        name.startsWith('CP') ||
        name.startsWith('IT') ||
        name.startsWith('WN') ||
        name.startsWith('JW') ||
        name.startsWith('SH') ||
        name.startsWith('KR') ||
        name.startsWith('AT') ||
        name.startsWith('AW') ||
        name.startsWith('PJ') ||
        name.contains('Punjab') ||
        name.startsWith('AM') ||
        name.startsWith('PS');
  }

  // Download status
  bool _isDownloading = false;
  bool _isDownloaded = false;
  String? _downloadedFileName;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      contentPadding: const EdgeInsets.all(24),
      content: SizedBox(
        width: 360, // Slightly wider for checkboxes
        child: _isDownloaded
            ? _buildSuccessUI()
            : _isDownloading
                ? _buildDownloadingUI()
                : _buildDatePickerUI(),
      ),
    );
  }

  // -----------------------------------------------------------------
  // UI: Date Picker
  // -----------------------------------------------------------------
  Widget _buildDatePickerUI() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Select Date Range',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ListTile(
          title: Text(
            'Start Date: ${_startDate != null ? DateFormat('dd-MM-yyyy').format(_startDate!) : 'Select a start date'}',
            style: const TextStyle(fontSize: 14),
          ),
          trailing: const Icon(Icons.calendar_today, size: 20),
          onTap: () => _pickDate(isStart: true),
        ),
        ListTile(
          title: Text(
            'End Date: ${_endDate != null ? DateFormat('dd-MM-yyyy').format(_endDate!) : 'Select a end date'}',
            style: const TextStyle(fontSize: 14),
          ),
          trailing: const Icon(Icons.calendar_today, size: 20),
          onTap: () => _pickDate(isStart: false),
        ),
        if (_supportsFieldSelection) ...[
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Select Parameters',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  TextButton(
                    onPressed: () => setState(() => _selectedGroups.clear()),
                    style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact),
                    child: const Text('Clear', style: TextStyle(fontSize: 12)),
                  ),
                  TextButton(
                    onPressed: () => setState(() => _selectedGroups =
                        Set.from(List.generate(_paramGroups.length, (i) => i))),
                    style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact),
                    child: const Text('All', style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ],
          ),
          Container(
            height: 200,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: _paramGroups.length,
              itemBuilder: (context, index) {
                final group = _paramGroups[index];
                final isSelected = _selectedGroups.contains(index);
                return CheckboxListTile(
                  title: Text(
                    group.displayName,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                  value: isSelected,
                  dense: true,
                  visualDensity: VisualDensity.compact,
                  onChanged: (val) {
                    setState(() {
                      if (val == true) {
                        _selectedGroups.add(index);
                      } else {
                        _selectedGroups.remove(index);
                      }
                    });
                  },
                );
              },
            ),
          ),
        ],
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: (_startDate != null && _endDate != null)
                  ? () {
                      setState(() => _isDownloading = true);
                      _downloadCsv();
                    }
                  : null,
              child: const Text('Download'),
            ),
          ],
        ),
      ],
    );
  }

  // -----------------------------------------------------------------
  // UI: Downloading
  // -----------------------------------------------------------------
  Widget _buildDownloadingUI() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Downloading CSV...',
          style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        const CircularProgressIndicator(),
        const SizedBox(height: 16),
        const Text('Preparing file...', style: TextStyle(fontSize: 14)),
      ],
    );
  }

  // -----------------------------------------------------------------
  // UI: Success
  // -----------------------------------------------------------------
  Widget _buildSuccessUI() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.check_circle, color: Colors.green, size: 64),
        const SizedBox(height: 16),
        const Text(
          'Successfully Downloaded!',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          _downloadedFileName ?? '',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }

  // -----------------------------------------------------------------
  // DATE PICKER
  // -----------------------------------------------------------------
  Future<void> _pickDate({required bool isStart}) async {
    final initialDate =
        isStart ? (_startDate ?? DateTime.now()) : (_endDate ?? DateTime.now());
    final firstDate = isStart ? DateTime(2020) : (_startDate ?? DateTime(2020));
    final lastDate = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (picked != null && mounted) {
      setState(() {
        if (isStart) {
          _startDate = picked;
          if (_endDate != null && _endDate!.isBefore(picked)) {
            _endDate = null; // Reset end if invalid
          }
        } else {
          _endDate = picked;
        }
      });
    }
  }

  // -----------------------------------------------------------------
  // MAIN DOWNLOAD LOGIC
  // -----------------------------------------------------------------
  Future<void> _downloadCsv() async {
    if (_startDate == null || _endDate == null) {
      _showSnack('Please select both dates');
      _finishDownload(success: false);
      return;
    }

    _csvRows.clear();

    final dateFmt = DateFormat('dd-MM-yyyy');
    final startdate = dateFmt.format(_startDate!);
    final enddate = dateFmt.format(_endDate!);

    final smFmt = DateFormat('yyyyMMdd');
    final smStart = smFmt.format(_startDate!);
    final smEnd = smFmt.format(_endDate!);

    String extractedId = widget.deviceName;
    if (widget.deviceName.startsWith('AWS_')) {
      extractedId = widget.deviceName.substring(4);
    } else if (RegExp(r'^[A-Za-z]{2}').hasMatch(widget.deviceName)) {
      extractedId = widget.deviceName.substring(2);
    }
    if (widget.deviceName.startsWith('KR') || widget.deviceName.startsWith('PJ') || widget.deviceName.contains('Punjab')) {
      final numericId =
          int.tryParse(extractedId.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
      extractedId = numericId.toString();
    } else if (RegExp(r'^\d+$').hasMatch(extractedId)) {
      extractedId = int.parse(extractedId).toString();
    }
    final parsedDeviceIdStr = extractedId;

    final deviceId =
        (widget.hardwareDeviceId != null && widget.hardwareDeviceId!.isNotEmpty)
            ? widget.hardwareDeviceId!
            : parsedDeviceIdStr;

    String apiUrl = '';
    if (widget.deviceName.startsWith('SM')) {
      apiUrl =
          'https://n42fiw7l89.execute-api.us-east-1.amazonaws.com/default/SSMet_API_Func?device_id=$deviceId&start_date=$startdate&end_date=$enddate&key=${ApiKeys.annamApiKey}';
    } else if (widget.deviceName.startsWith('SW')) {
      apiUrl =
          'https://gtk47vexob.execute-api.us-east-1.amazonaws.com/ssmet1225data?deviceid=$deviceId&startdate=$startdate&enddate=$enddate&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('SS')) {
      apiUrl =
          'https://yebtmt03od.execute-api.us-east-1.amazonaws.com/default/SSMet_Soil_Api_Func?deviceid=$deviceId&startdate=$startdate&enddate=$enddate&mode=download&response=json';
    } else if (widget.deviceName.startsWith('WJ')) {
      apiUrl =
          'https://gtk47vexob.execute-api.us-east-1.amazonaws.com/ssmet0126data?deviceid=$deviceId&startdate=$startdate&enddate=$enddate&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('WA')) {
      apiUrl =
          'https://gtk47vexob.execute-api.us-east-1.amazonaws.com/annam0426data?deviceid=$deviceId&startdate=$startdate&enddate=$enddate&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('PC')) {
      apiUrl =
          'https://gtk47vexob.execute-api.us-east-1.amazonaws.com/polytechnicdata?deviceid=$deviceId&startdate=$startdate&enddate=$enddate&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('GP')) {
      apiUrl =
          'https://gtk47vexob.execute-api.us-east-1.amazonaws.com/gcpdata?deviceid=$deviceId&startdate=$startdate&enddate=$enddate&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('SI')) {
      apiUrl =
          'https://wr8ort42hi.execute-api.us-east-1.amazonaws.com/default/SSMet_Custom_API_func?deviceid=$deviceId&startdate=$startdate&enddate=$enddate';
    } else if (widget.deviceName.startsWith('CF')) {
      apiUrl =
          'https://gtk47vexob.execute-api.us-east-1.amazonaws.com/colonelfarmdata?deviceid=$deviceId&startdate=$startdate&enddate=$enddate&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('VD')) {
      apiUrl =
          'https://gtk47vexob.execute-api.us-east-1.amazonaws.com/vanixdata?deviceid=$deviceId&startdate=$startdate&enddate=$enddate&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('SV')) {
      apiUrl =
          'https://gtk47vexob.execute-api.us-east-1.amazonaws.com/svpudata?deviceid=$deviceId&startdate=$startdate&enddate=$enddate&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('KD')) {
      apiUrl =
          'https://gtk47vexob.execute-api.us-east-1.amazonaws.com/kargildata?deviceid=$deviceId&startdate=$startdate&enddate=$enddate&mode=download&response=json';
    } else if (widget.deviceName.startsWith('NA')) {
      apiUrl =
          'https://gtk47vexob.execute-api.us-east-1.amazonaws.com/ssmetnarldata?deviceid=$deviceId&startdate=$startdate&enddate=$enddate&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName == 'CP001' || widget.deviceName == 'CP003') {
      String cpDeviceId = widget.deviceName == 'CP001' ? '1' : '3';
      apiUrl =
          'https://gtk47vexob.execute-api.us-east-1.amazonaws.com/campusdata?deviceid=$cpDeviceId&startdate=$startdate&enddate=$enddate&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('CP') &&
        widget.deviceName != 'CP001') {
      apiUrl =
          'https://i1g1n1ufu0.execute-api.us-east-1.amazonaws.com/campusdata?deviceid=$deviceId&startdate=$startdate&enddate=$enddate&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('WD')) {
      apiUrl =
          'https://62f4ihe2lf.execute-api.us-east-1.amazonaws.com/CloudSense_Weather_data_api_function?DeviceId=$deviceId&startdate=$startdate&enddate=$enddate';
    } else if (widget.deviceName.startsWith('CL') ||
        widget.deviceName.startsWith('BD')) {
      apiUrl =
          'https://b0e4z6nczh.execute-api.us-east-1.amazonaws.com/CloudSense_Chloritrone_api_function?deviceid=$deviceId&startdate=$startdate&enddate=$enddate';
    } else if (widget.deviceName.startsWith('WQ')) {
      apiUrl =
          'https://63jeajtwf8.execute-api.us-west-2.amazonaws.com/default/wqm_csv_dwnld_api?deviceId=${widget.deviceName}&startdate=$startdate&enddate=$enddate';
    } else if (widget.deviceName.startsWith('IT')) {
      apiUrl =
          'https://7a3bcew3y2.execute-api.us-east-1.amazonaws.com/default/IIT_Bombay_API_func?deviceId=$deviceId&startDate=$startdate&endDate=$enddate&mode=download&response=json';
    } else if (widget.deviceName.startsWith('WS')) {
      apiUrl =
          'https://xjbnnqcup4.execute-api.us-east-1.amazonaws.com/default/CloudSense_Water_quality_api_function?deviceid=$deviceId&startdate=$startdate&enddate=$enddate';
    } else if (widget.deviceName.startsWith('FS')) {
      apiUrl =
          'https://d11aiifadm1oq5.cloudfront.net/default/SSMet_Forest_API_func?DeviceId=$deviceId&startdate=$startdate&enddate=$enddate';
    } else if (widget.deviceName.startsWith('DO')) {
      apiUrl =
          'https://br2s08as9f.execute-api.us-east-1.amazonaws.com/default/CloudSense_Water_quality_api_2_function?deviceId=$deviceId&startdate=$startdate&enddate=$enddate';
    } else if (widget.deviceName.startsWith('TH')) {
      apiUrl =
          'https://5s3pangtz0.execute-api.us-east-1.amazonaws.com/default/CloudSense_TH_Data_Api_function?deviceid=$deviceId&startdate=$startdate&enddate=$enddate';
    } else if (widget.deviceName.startsWith('NH')) {
      apiUrl =
          'https://qgbwurafri.execute-api.us-east-1.amazonaws.com/default/CloudSense_NH_Data_Api_function?deviceid=$deviceId&startdate=$startdate&enddate=$enddate';
    } else if (widget.deviceName.startsWith('LU') ||
        widget.deviceName.startsWith('TE') ||
        widget.deviceName.startsWith('AC')) {
      apiUrl =
          'https://2bftil5o0c.execute-api.us-east-1.amazonaws.com/default/CloudSense_sensor_api_function?DeviceId=$deviceId&startdate=$startdate&enddate=$enddate';
    } else if (widget.deviceName.startsWith('WN')) {
      apiUrl =
          'https://dwqomhli00.execute-api.us-east-1.amazonaws.com/default/Winds_WS_Data_API?deviceid=$deviceId&startdate=$startdate&enddate=$enddate';
    } else if (widget.deviceName.startsWith('JW')) {
      apiUrl =
          'https://0tolwzsmde.execute-api.us-east-1.amazonaws.com/default/WS_Winds_Jio_Logger_API?annam_id=$deviceId&startdate=$startdate&enddate=$enddate';
    } else if (widget.deviceName.startsWith('SH')) {
      final shDateFmt = DateFormat('yyyy-MM-dd');
      final shStartDate = shDateFmt.format(_startDate!);
      final shEndDate = shDateFmt.format(_endDate!);
      apiUrl =
          'https://bne596pwxi.execute-api.us-east-1.amazonaws.com/default/WS_Shobha_Api?ANNAM_ID=WS_Shobha_$deviceId&startdate=$shStartDate&enddate=$shEndDate&mode=download&response=json';
    } else if (widget.deviceName.startsWith('PJ') || widget.deviceName.contains('Punjab')) {
      final pjDateFmt = DateFormat('dd-MM-yyyy');
      final pjStartDate = pjDateFmt.format(_startDate!);
      final pjEndDate = pjDateFmt.format(_endDate!);
      apiUrl =
          'https://ae0i1o0fo4.execute-api.us-east-1.amazonaws.com/punjabdata?startdate=$pjStartDate&enddate=$pjEndDate&annam_id=WS_Punjab_$deviceId&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('KR')) {
      final krDateFmt = DateFormat('dd-MM-yyyy');
      final krStartDate = krDateFmt.format(_startDate!);
      final krEndDate = krDateFmt.format(_endDate!);
      apiUrl =
          'https://ae0i1o0fo4.execute-api.us-east-1.amazonaws.com/keraladata?startdate=$krStartDate&enddate=$krEndDate&annam_id=WS_$deviceId&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('AW')) {
      final krDateFmt = DateFormat('dd-MM-yyyy');
      final krStartDate = krDateFmt.format(_startDate!);
      final krEndDate = krDateFmt.format(_endDate!);
      apiUrl =
          'https://ae0i1o0fo4.execute-api.us-east-1.amazonaws.com/awsdata?startdate=$krStartDate&enddate=$krEndDate&annam_id=AWS_$deviceId&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('AT')) {
      final atDateFmt = DateFormat('dd-MM-yyyy');
      final atStartDate = atDateFmt.format(_startDate!);
      final atEndDate = atDateFmt.format(_endDate!);
      apiUrl =
          'https://db0x5drcq7.execute-api.us-east-1.amazonaws.com/default/WS_AWS_API_Function?key=${ApiKeys.annamApiKey}&startdate=$atStartDate&enddate=$atEndDate&annam_id=$deviceId&mode=download&response=json';
    } else if (widget.deviceName.startsWith('AM')) {
      final amDateFmt = DateFormat('dd-MM-yyyy');
      final amStartDate = amDateFmt.format(_startDate!);
      final amEndDate = amDateFmt.format(_endDate!);
      final paddedDeviceId = deviceId.padLeft(2, '0');
      apiUrl =
          'https://ae0i1o0fo4.execute-api.us-east-1.amazonaws.com/annamcpdata?startdate=$amStartDate&enddate=$amEndDate&annam_id=ANNAM_CP$paddedDeviceId&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    } else if (widget.deviceName.startsWith('PS')) {
      final krDateFmt = DateFormat('dd-MM-yyyy');
      final krStartDate = krDateFmt.format(_startDate!);
      final krEndDate = krDateFmt.format(_endDate!);
      apiUrl =
          'https://gtk47vexob.execute-api.us-east-1.amazonaws.com/cpsdata?deviceid=$deviceId&startdate=$krStartDate&enddate=$krEndDate&key=${ApiKeys.annamApiKey}&mode=download&response=json';
    }

    if (_supportsFieldSelection && _selectedFields.isNotEmpty) {
      final fields = _selectedFields.join(',');
      if (apiUrl.contains('?')) {
        apiUrl += '&fields=$fields';
      } else {
        apiUrl += '?fields=$fields';
      }
    }

    if (apiUrl.isEmpty) {
      // Should not happen based on logic above
      _showSnack('Unsupported device type');
      _finishDownload(success: false);
      return;
    }

    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode != 200) {
        _showSnack('Failed to fetch data: ${response.statusCode}');
        _finishDownload(success: false);
        return;
      }

      dynamic data = json.decode(response.body);
      if (data is List) {
        data = <String, dynamic>{'items': data};
      }

      // IT & CP Sensor Special Case
      if (widget.deviceName.startsWith('IT') ||
          widget.deviceName.startsWith('CP') ||
          widget.deviceName.startsWith('CF') ||
          widget.deviceName.startsWith('VD') ||
          widget.deviceName.startsWith('NA') ||
          widget.deviceName.startsWith('SV') ||
          widget.deviceName.startsWith('KD') ||
          widget.deviceName.startsWith('PC') ||
          widget.deviceName.startsWith('GP') ||
          widget.deviceName.startsWith('WJ') ||
          widget.deviceName.startsWith('WA') ||
          widget.deviceName.startsWith('PJ') ||
          widget.deviceName.contains('Punjab') ||
          widget.deviceName.startsWith('KR') ||
          widget.deviceName.startsWith('SW') ||
          widget.deviceName.startsWith('AW') ||
          widget.deviceName.startsWith('SH') ||
          widget.deviceName.startsWith('AT') ||
          widget.deviceName.startsWith('AM') ||
          widget.deviceName.startsWith('PS')) {
        final downloadUrl = data['download_url'] as String?;
        if (downloadUrl == null) {
          _showSnack(
              data['message']?.toString() ?? 'No data available for download');
          _finishDownload(success: false);
          return;
        }
        final fileName = '${deviceId}_${startdate}_${enddate}_RAW.csv';

        if (kIsWeb) {
          final anchor = html.AnchorElement(href: downloadUrl)
            ..setAttribute('download', fileName)
            ..click();
          await Future.delayed(const Duration(seconds: 1));
        } else {
          final csvResp = await http.get(Uri.parse(downloadUrl));
          if (csvResp.statusCode == 200) {
            await _saveCsvFile(csvResp.body, fileName);
          } else {
            _showSnack('Failed to download CSV');
            _finishDownload(success: false);
            return;
          }
        }
        _finishDownload(success: true, fileName: fileName);
        return;
      }

      // Parse other sensors
      if (widget.deviceName.startsWith('SM')) {
        _parseSMData(data['items'] ?? []);
      } else if (widget.deviceName.startsWith('SW')) {
        _parseSWData(data['items'] ?? []);
      } else if (widget.deviceName.startsWith('SS')) {
        _parseSSData(data['items'] ?? []);
      } else if (widget.deviceName.startsWith('WJ')) {
        _parseWJData(data['items'] ?? []);
      } else if (widget.deviceName.startsWith('WA')) {
        _parseWAData(data['items'] ?? []);
      } else if (widget.deviceName.startsWith('PC')) {
        _parsePCData(data['items'] ?? []);
      } else if (widget.deviceName.startsWith('GP')) {
        _parseGPData(data['items'] ?? []);
      } else if (widget.deviceName.startsWith('SI')) {
        _parseSIData(data['items'] ?? []);
      } else if (widget.deviceName.startsWith('SH')) {
        // Shobha API returns a raw JSON array
        _parseSHData(data is List ? data : (data['items'] ?? []));
      } else if (widget.deviceName.startsWith('FS')) {
        _parseFSData(data['items'] ?? []);
      } else if (widget.deviceName.startsWith('WN')) {
        _parseWNData(data['items'] ?? []);
      } else if (widget.deviceName.startsWith('JW')) {
        _parseJWData(data['items'] ?? []);
      } else if (widget.deviceName.startsWith('CL') ||
          widget.deviceName.startsWith('BD')) {
        _csvRows.add(['Timestamp', 'Chlorine']);
        (data['items'] as List)
            .forEach((i) => _csvRows.add([i['human_time'], i['chlorine']]));
      } else if (widget.deviceName.startsWith('WQ')) {
        _csvRows.add([
          'Timestamp',
          'Temperature',
          'TDS',
          'COD',
          'BOD',
          'pH',
          'DO',
          'EC'
        ]);
        (data as List).forEach((i) => _csvRows.add([
              i['time_stamp'],
              i['temperature'],
              i['TDS'],
              i['COD'],
              i['BOD'],
              i['pH'],
              i['DO'],
              i['EC'],
            ]));
      } else if (widget.deviceName.startsWith('WS')) {
        _csvRows.add([
          'Timestamp',
          'Temperature',
          'Electrode_signal',
          'Chlorine_value',
          'Hypochlorous_value'
        ]);
        (data['items'] as List).forEach((i) => _csvRows.add([
              i['HumanTime'],
              i['temperature'],
              i['Electrode_signal'],
              i['Chlorine_value'],
              i['Hypochlorous_value'],
            ]));
      } else if (widget.deviceName.startsWith('DO')) {
        _csvRows.add(['Timestamp', 'Temperature', 'DO Value', 'DO Percentage']);
        (data['items'] as List).forEach((i) => _csvRows.add([
              i['HumanTime'],
              i['Temperature'],
              i['DO Value'],
              i['DO Percentage'],
            ]));
      } else if (widget.deviceName.startsWith('TH')) {
        _csvRows.add(['Timestamp', 'Temperature', 'Humidity']);
        (data['items'] as List).forEach((i) =>
            _csvRows.add([i['HumanTime'], i['Temperature'], i['Humidity']]));
      } else if (widget.deviceName.startsWith('NH')) {
        _csvRows.add(['Timestamp', 'Ammonia', 'Temperature', 'Humidity']);
        (data['items'] as List).forEach((i) => _csvRows.add([
              i['HumanTime'],
              i['AmmoniaPPM'],
              i['Temperature'],
              i['Humidity'],
            ]));
      } else if (widget.deviceName.startsWith('LU')) {
        _csvRows.add(['Timestamp', 'Lux']);
        (data['sensor_data_items'] as List)
            .forEach((i) => _csvRows.add([i['HumanTime'], i['Lux']]));
      } else if (widget.deviceName.startsWith('TE')) {
        _csvRows.add(['Timestamp', 'Temperature', 'Humidity']);
        (data['sensor_data_items'] as List).forEach((i) =>
            _csvRows.add([i['HumanTime'], i['Temperature'], i['Humidity']]));
      } else if (widget.deviceName.startsWith('AM')) {
        _parseAMData(data['items'] ?? []);
      } else if (widget.deviceName.startsWith('PS')) {
        _csvRows.add([
          'Timestamp',
          'Temperature (°C)',
          'Humidity (%)',
          'Atm Pressure (hPa)',
          'Light Intensity (Lux)',
          'Wind Speed (m/s)',
          'Wind Direction (°)',
          'Rainfall Hourly (mm)',
          'Battery Voltage (V)',
          'Signal Strength (dBm)'
        ]);
        (data['items'] as List).forEach((i) => _csvRows.add([
              i['TimeStamp'] ?? i['Timestamp'] ?? '',
              i['CurrentTemperature'] ?? '',
              i['CurrentHumidity'] ?? '',
              i['AtmPressure'] ?? '',
              i['LightIntensity'] ?? '',
              i['WindSpeed'] ?? '',
              i['WindDirection'] ?? '',
              i['RainfallHourly'] ?? '',
              i['BatteryVoltage'] ?? '',
              i['SignalStrength'] ?? '',
            ]));
      } else {
        _csvRows.add([
          'Timestamp',
          'Temperature',
          'Humidity',
          'LightIntensity',
          'SolarIrradiance'
        ]);
        (data['weather_items'] as List).forEach((i) => _csvRows.add([
              i['HumanTime'] ?? i['Timestamp'] ?? i['TimeStamp'] ?? '',
              i['Temperature'] ?? i['CurrentTemperature'] ?? i['temp'] ?? i['CorrectedTemp'] ?? '',
              i['Humidity'] ?? i['CurrentHumidity'] ?? i['humidity'] ?? i['CorrectedHumidity'] ?? '',
              i['LightIntensity'] ?? '',
              i['SolarIrradiance'] ?? '',
            ]));
      }

      if (_csvRows.isEmpty ||
          (_csvRows.length == 1 && _csvRows[0][0] == 'Timestamp')) {
        _csvRows = [
          ['Timestamp', 'Message'],
          ['', 'No data available for selected time range']
        ];
      }

      final fileName = _fileName();
      await _generateCsvFile(fileName);
      _finishDownload(success: true, fileName: fileName);
    } catch (e) {
      _showSnack('Error: $e');
      _finishDownload(success: false);
    }
  }

  // -----------------------------------------------------------------
  // PARSE HELPERS
  // -----------------------------------------------------------------
  void _parseSMData(List<dynamic> items) =>
      _parseGeneric(items, 'TimeStampFormatted', exclude: [
        'TimeStamp',
        'TimeStampFormatted',
        'Topic',
        'IMEINumber',
        'DeviceId'
      ]);

  void _parseSSData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);
  void _parseCFData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);
  void _parseSWData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);
  void _parseWJData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);
  void _parseWAData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);
  void _parsePCData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);

  void _parseGPData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);

  void _parseSIData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);
  void _parseVDData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);
  void _parseKDData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);
  void _parseNARLData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);

  void _parseFSData(List<dynamic> items) => _parseGeneric(items, 'timestamp',
      exclude: ['timestamp', 'Topic', 'IMEINumber', 'DeviceId']);
  void _parseWNData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);
  void _parseJWData(List<dynamic> items) =>
      _parseGeneric(items, 'TimeStamp', exclude: [
        'Time_Stamp',
        'MQTT_TOPIC',
        'IMEI_Number',
        'Device_ID',
        'ANNAM_ID',
        'STATION_ID',
        'PROVIDER_ID',
        'Time_Stamp_GMT',
        'Latitude',
        'Longitude'
      ]);

  void _parseSVData(List<dynamic> items) => _parseGeneric(items, 'TimeStamp',
      exclude: ['TimeStamp', 'Topic', 'IMEINumber', 'DeviceId']);

  void _parseAMData(List<dynamic> items) =>
      _parseGeneric(items, 'TimeStamp_IST', exclude: [
        'TimeStamp_IST',
        'ANNAM_ID',
        'Device_ID',
        'DeviceId',
        'IMEI_Number',
        'IMEINumber',
        'Latitude',
        'Longitude',
        'Topic',
        'deviceid#topic'
      ]);

  void _parseSHData(List<dynamic> items) =>
      _parseGeneric(items, 'TimeStamp', exclude: [
        'TimeStamp',
        'ANNAM_ID',
        'Device_ID',
        'IMEI_Number',
        'Latitude',
        'Longitude',
      ]);

  void _parseGeneric(List<dynamic> items, String tsKey,
      {required List<String> exclude}) {
    if (items.isEmpty) {
      _csvRows = [
        ['Timestamp', 'Message'],
        ['', 'No data available']
      ];
      return;
    }

    final paramKeysSet = <String>{};
    for (final item in items) {
      if (item is Map) {
        for (final k in item.keys) {
          final keyStr = k.toString();
          if (!exclude.contains(keyStr)) {
            paramKeysSet.add(keyStr);
          }
        }
      }
    }
    final paramKeys = paramKeysSet.toList();

    if (paramKeys.isEmpty) {
      _csvRows = [
        ['Timestamp', 'Message'],
        ['', 'No data available']
      ];
      return;
    }

    _csvRows.add(['Timestamp', ...paramKeys]);
    for (final i in items) {
      final row = [i[tsKey] ?? ''];
      for (final k in paramKeys) row.add(i[k]?.toString() ?? '');
      _csvRows.add(row);
    }
  }

  // -----------------------------------------------------------------
  // CSV GENERATION & SAVE
  // -----------------------------------------------------------------
  String _fileName() {
    final now = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    return 'SensorData_${widget.deviceName}_$now.csv';
  }

  Future<void> _generateCsvFile(String name) async {
    final csv = const ListToCsvConverter().convert(_csvRows);
    await FileDownloadHelper.saveAndShareFile(
      context: context,
      fileName: name,
      fileContent: csv,
      mimeType: 'text/csv',
      shareSubject: 'Sensor Data - ${widget.deviceName}',
    );
  }

  Future<void> _saveCsvFile(String csv, String name) async {
    await FileDownloadHelper.saveAndShareFile(
      context: context,
      fileName: name,
      fileContent: csv,
      mimeType: 'text/csv',
      shareSubject: 'Sensor Data - ${widget.deviceName}',
    );
  }

  void _showSnack(String msg, {bool isError = true}) {
    if (!mounted) return;
    DeleteDeviceUtils.showToastNotification(
      context: context,
      title: isError ? 'Alert' : 'Success',
      message: msg,
      isError: isError,
    );
  }

  void _finishDownload({required bool success, String? fileName}) {
    if (!mounted) return;
    setState(() {
      _isDownloading = false;
      _isDownloaded = success;
      _downloadedFileName = fileName;
    });
  }
}

/// Represents a download parameter group:
/// one friendly [displayName] that maps to one or more underlying [fieldKeys].
class _ParamGroup {
  final String displayName;
  final Set<String> fieldKeys;
  const _ParamGroup({required this.displayName, required this.fieldKeys});
}
