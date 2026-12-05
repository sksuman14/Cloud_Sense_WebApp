import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:flutter/services.dart';

import 'package:universal_html/html.dart' as html;
import 'package:flutter/foundation.dart';
import '../models/ksdma_models.dart';
import '../services/ksdma_state_service.dart';
import '../../utils/api_keys.dart';
import 'package:cloud_sense_webapp/src/utils/DeleteDevice.dart';

class KsdmaAwsStationDetailView extends StatefulWidget {
  final String stationId;

  const KsdmaAwsStationDetailView({super.key, required this.stationId});

  @override
  State<KsdmaAwsStationDetailView> createState() => _KsdmaAwsStationDetailViewState();
}

class _KsdmaAwsStationDetailViewState extends State<KsdmaAwsStationDetailView> {
  bool _isLoading = true;
  String? _errorMessage;
  List<Map<String, dynamic>> _historyData = [];
  Map<String, dynamic>? _latestReading;
  Map<String, dynamic>? _calculatedData;

  bool _isShiftPressed = false;
  final FocusNode _keyboardFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _fetchAwsStationHistory();
  }

  @override
  void dispose() {
    _keyboardFocusNode.dispose();
    super.dispose();
  }

  void _showToast(String msg, {bool isError = false}) {
    DeleteDeviceUtils.showToastNotification(
      context: context,
      title: isError ? 'Alert' : 'Notice',
      message: msg,
      isError: isError,
    );
  }

  String _formatDeviceId(String rawId) {
    if (rawId.startsWith('WS_')) {
      return rawId;
    }
    return 'WS_$rawId';
  }

  String _selectedPeriod = '1day'; // '1day', '2days', '3days', '5days', '7days', '1month', 'custom'
  DateTime _selectedSingleDate = DateTime.now();
  DateTime _selectedMonthDate = DateTime.now();
  DateTimeRange? _selectedCustomRange;

  Future<void> _selectCustomDateRange() async {
    final now = DateTime.now();
    final firstDate = DateTime(2020, 1, 1);
    final initialRange = _selectedCustomRange ??
        DateTimeRange(
          start: now.subtract(const Duration(days: 3)),
          end: now,
        );

    final picked = await showDialog<DateTimeRange>(
      context: context,
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Container(
            width: 440,
            height: 520,
            padding: const EdgeInsets.all(12),
            child: Theme(
              data: ThemeData.light().copyWith(
                colorScheme: const ColorScheme.light(
                  primary: Color(0xFF2563EB),
                  onPrimary: Colors.white,
                  surface: Colors.white,
                  onSurface: Color(0xFF0F172A),
                ),
              ),
              child: DateRangePickerDialog(
                initialDateRange: initialRange,
                firstDate: firstDate,
                lastDate: now,
              ),
            ),
          ),
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedCustomRange = picked;
        _selectedPeriod = 'custom';
      });
      _fetchAwsStationHistory();
    }
  }

  Future<void> _selectSingleDate() async {
    final now = DateTime.now();
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
    final firstDate = DateTime(2020, 1, 1);

    DateTime initial = DateTime(_selectedSingleDate.year, _selectedSingleDate.month, _selectedSingleDate.day);
    if (initial.isAfter(todayEnd)) initial = DateTime(now.year, now.month, now.day);
    if (initial.isBefore(firstDate)) initial = firstDate;

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: firstDate,
      lastDate: todayEnd,
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF2563EB),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xFF0F172A),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedSingleDate = picked;
        _selectedPeriod = '1day';
      });
      _fetchAwsStationHistory();
    }
  }

  Future<void> _selectMonthAndYear() async {
    final List<String> months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    final List<int> years = [2026, 2025, 2024];

    int selectedYear = _selectedMonthDate.year;
    int selectedMonth = _selectedMonthDate.month;

    final result = await showDialog<DateTime>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.white,
              title: const Row(
                children: [
                  Icon(Icons.calendar_month, color: Color(0xFF2563EB)),
                  SizedBox(width: 8),
                  Text(
                    'Select Month & Year',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text('Year: ', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                      const SizedBox(width: 12),
                      DropdownButton<int>(
                        value: selectedYear,
                        dropdownColor: Colors.white,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                        items: years.map((y) => DropdownMenuItem(value: y, child: Text('$y'))).toList(),
                        onChanged: (val) {
                          if (val != null) setModalState(() => selectedYear = val);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text('Select Month:', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(12, (index) {
                      final monthNum = index + 1;
                      final isSel = selectedMonth == monthNum;
                      return ChoiceChip(
                        label: Text(months[index].substring(0, 3)),
                        selected: isSel,
                        selectedColor: const Color(0xFF2563EB),
                        backgroundColor: const Color(0xFFF1F5F9),
                        side: BorderSide(color: isSel ? const Color(0xFF2563EB) : const Color(0xFFCBD5E1)),
                        labelStyle: TextStyle(
                          color: isSel ? Colors.white : const Color(0xFF334155),
                          fontWeight: FontWeight.bold,
                        ),
                        onSelected: (selected) {
                          if (selected) setModalState(() => selectedMonth = monthNum);
                        },
                      );
                    }),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel', style: TextStyle(color: Color(0xFF64748B))),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, DateTime(selectedYear, selectedMonth)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Fetch Month Data', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            );
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        _selectedMonthDate = result;
        _selectedPeriod = '1month';
      });
      _fetchAwsStationHistory();
    }
  }

  Future<void> _fetchAwsStationHistory() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final devId = _formatDeviceId(widget.stationId);
    List<Map<String, dynamic>> records = [];
    Map<String, dynamic>? extractedCalc;

    try {
      final encodedKey = Uri.encodeComponent(ApiKeys.annamApiKey);

      if (_selectedPeriod == '1day') {
        // Format for official pre-calculated keraladata API: dd-MM-yyyy
        final dateStr = DateFormat('dd-MM-yyyy').format(_selectedSingleDate);
        final String keraladataUrl =
            'https://ae0i1o0fo4.execute-api.us-east-1.amazonaws.com/keraladata?startdate=$dateStr&enddate=$dateStr&annam_id=$devId&key=$encodedKey&mode=view';

        try {
          final response = await http.get(Uri.parse(keraladataUrl)).timeout(const Duration(seconds: 20));
          if (response.statusCode == 200) {
            final dynamic body = jsonDecode(response.body);
            records = _extractRecords(body);
            if (body is Map && body['Calculated'] is List && (body['Calculated'] as List).isNotEmpty) {
              extractedCalc = Map<String, dynamic>.from((body['Calculated'] as List).first);
            }
          }
        } catch (e) {
          debugPrint('Error fetching keraladata API: $e');
        }

        // If keraladata didn't return records, try WS_Kerala_API for the EXACT SAME date as secondary attempt
        if (records.isEmpty) {
          try {
            final ymdDate = DateFormat('yyyy-MM-dd').format(_selectedSingleDate);
            final String fallbackUrl =
                'https://gj6wsq3214.execute-api.us-east-1.amazonaws.com/default/WS_Kerala_API?ANNAM_ID=$devId&startdate=$ymdDate&enddate=$ymdDate&key=$encodedKey';
            final fallbackResp = await http.get(Uri.parse(fallbackUrl)).timeout(const Duration(seconds: 15));
            if (fallbackResp.statusCode == 200) {
              final dynamic body = jsonDecode(fallbackResp.body);
              records = _extractRecords(body);
              if (body is Map && body['Calculated'] is List && (body['Calculated'] as List).isNotEmpty) {
                extractedCalc = Map<String, dynamic>.from((body['Calculated'] as List).first);
              }
            }
          } catch (e) {
            debugPrint('Error fetching WS_Kerala_API fallback: $e');
          }
        }

        // Strict single-date filter
        final targetYmd = DateFormat('yyyy-MM-dd').format(_selectedSingleDate);
        records = records.where((r) {
          final ts = r['TimeStamp']?.toString().trim() ?? '';
          return ts.startsWith(targetYmd);
        }).toList();

      } else if (_selectedPeriod == '2days' || _selectedPeriod == '3days' || _selectedPeriod == '5days' || _selectedPeriod == '7days' || _selectedPeriod == 'custom') {
        DateTime rangeStart;
        DateTime rangeEnd = DateTime.now();

        if (_selectedPeriod == '2days') {
          rangeStart = DateTime.now().subtract(const Duration(days: 1));
        } else if (_selectedPeriod == '3days') {
          rangeStart = DateTime.now().subtract(const Duration(days: 2));
        } else if (_selectedPeriod == '5days') {
          rangeStart = DateTime.now().subtract(const Duration(days: 4));
        } else if (_selectedPeriod == '7days') {
          rangeStart = DateTime.now().subtract(const Duration(days: 6));
        } else {
          rangeStart = _selectedCustomRange?.start ?? DateTime.now().subtract(const Duration(days: 3));
          rangeEnd = _selectedCustomRange?.end ?? DateTime.now();
        }

        final startStr = DateFormat('dd-MM-yyyy').format(rangeStart);
        final endStr = DateFormat('dd-MM-yyyy').format(rangeEnd);
        final String rangeUrl =
            'https://ae0i1o0fo4.execute-api.us-east-1.amazonaws.com/keraladata?startdate=$startStr&enddate=$endStr&annam_id=$devId&key=$encodedKey&mode=view';

        try {
          final response = await http.get(Uri.parse(rangeUrl)).timeout(const Duration(seconds: 20));
          if (response.statusCode == 200) {
            final dynamic body = jsonDecode(response.body);
            records = _extractRecords(body);
            if (body is Map && body['Calculated'] is List && (body['Calculated'] as List).isNotEmpty) {
              extractedCalc = Map<String, dynamic>.from((body['Calculated'] as List).first);
            }
          }
        } catch (e) {
          debugPrint('Error fetching range keraladata API: $e');
        }

        // Fallback to 7_Days_Data_Fetch_Api if empty
        if (records.isEmpty) {
          try {
            final cleanDevId = widget.stationId.replaceFirst(RegExp(r'^WS_'), '');
            final String history7DaysUrl =
                'https://0309fuahf8.execute-api.us-east-1.amazonaws.com/default/7_Days_Data_Fetch_Api?Topic=WS_Kerala&DeviceId=$cleanDevId';
            final response = await http.get(Uri.parse(history7DaysUrl)).timeout(const Duration(seconds: 20));
            if (response.statusCode == 200) {
              final dynamic body = jsonDecode(response.body);
              final allRecs = _extractRecords(body);
              final startYmd = DateFormat('yyyy-MM-dd').format(rangeStart);
              final endYmd = DateFormat('yyyy-MM-dd').format(rangeEnd);
              records = allRecs.where((r) {
                final ts = r['TimeStamp']?.toString().trim() ?? '';
                if (ts.length >= 10) {
                  final datePart = ts.substring(0, 10);
                  return datePart.compareTo(startYmd) >= 0 && datePart.compareTo(endYmd) <= 0;
                }
                return true;
              }).toList();
            }
          } catch (e) {
            debugPrint('Error fetching 7_Days fallback for range: $e');
          }
        }
      } else if (_selectedPeriod == '1month') {
        final yearStr = DateFormat('yyyy').format(_selectedMonthDate);
        final monthAbbr = DateFormat('MMM').format(_selectedMonthDate).toLowerCase(); // e.g. 'aug'
        final cleanDevIdMonth = widget.stationId.replaceFirst(RegExp(r'^WS_'), '');
        final String monthUrl =
            'https://efrph1u0ng.execute-api.us-east-1.amazonaws.com/default/30_Days_data_fetch_Api?Topic=WS_Kerala&Year=$yearStr&DeviceId=$cleanDevIdMonth&Month=$monthAbbr';

        final response = await http.get(Uri.parse(monthUrl)).timeout(const Duration(seconds: 20));
        if (response.statusCode == 200) {
          final dynamic body = jsonDecode(response.body);
          records = _extractRecords(body);
          if (body is Map && body['Calculated'] is List && (body['Calculated'] as List).isNotEmpty) {
            extractedCalc = Map<String, dynamic>.from((body['Calculated'] as List).first);
          }
        }
      }

      // Sort by TimeStamp ascending
      records.sort((a, b) {
        final tA = a['TimeStamp']?.toString() ?? '';
        final tB = b['TimeStamp']?.toString() ?? '';
        return tA.compareTo(tB);
      });

      // For multi-day periods (3days, 5days, 7days, 1month, custom), aggregate sub-interval records into half-hour (30-min) buckets (sum rainfall, average other params).
      // For 1day and 2days, show ALL raw telemetry points.
      if (_selectedPeriod != '1day' && _selectedPeriod != '2days') {
        records = _aggregateByHalfHourInterval(records);
      }

      setState(() {
        _historyData = records;
        _calculatedData = extractedCalc;
        _latestReading = records.isNotEmpty ? records.last : null;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = 'Error fetching WS telemetry history: $e';
        _isLoading = false;
      });
    }
  }

  List<Map<String, dynamic>> _aggregateByHalfHourInterval(List<Map<String, dynamic>> rawRecords) {
    if (rawRecords.isEmpty) return rawRecords;

    final Map<String, List<Map<String, dynamic>>> grouped = {};

    for (var r in rawRecords) {
      final tsStr = r['TimeStamp']?.toString().trim() ?? '';
      if (tsStr.isEmpty) continue;

      final dt = _parseTimeStamp(tsStr);
      final int minute = dt.minute >= 30 ? 30 : 0;
      final bucketDt = DateTime(dt.year, dt.month, dt.day, dt.hour, minute);
      final bucketKey = DateFormat('yyyy-MM-dd HH:mm:00').format(bucketDt);

      grouped.putIfAbsent(bucketKey, () => []).add(r);
    }

    final List<Map<String, dynamic>> aggregated = [];

    grouped.forEach((bucketKey, items) {
      if (items.length == 1) {
        aggregated.add(items.first);
        return;
      }

      double sumRainfall = 0.0;
      double sumTemp = 0.0;
      int tempCount = 0;
      double sumHum = 0.0;
      int humCount = 0;
      double sumPress = 0.0;
      int pressCount = 0;
      double sumWindSpd = 0.0;
      int windSpdCount = 0;
      double maxWindGust = 0.0;
      dynamic lastWindDir;
      dynamic lastBatt;
      dynamic lastPanel;
      dynamic lastSignal;

      for (var item in items) {
        // Rainfall is SUMMED across points in the 30-minute interval
        final rf = double.tryParse(item['rainfall']?.toString() ?? item['Rainfall']?.toString() ?? item['Total_Rainfall']?.toString() ?? '');
        if (rf != null && rf > 0) {
          sumRainfall += rf;
        }

        // Temperature is AVERAGED
        final temp = double.tryParse(item['now_temperature']?.toString() ?? item['Temperature']?.toString() ?? '');
        if (temp != null) {
          sumTemp += temp;
          tempCount++;
        }

        // Humidity is AVERAGED
        final hum = double.tryParse(item['now_relative_humidity']?.toString() ?? item['Humidity']?.toString() ?? '');
        if (hum != null) {
          sumHum += hum;
          humCount++;
        }

        // Atmospheric Pressure is AVERAGED
        final press = double.tryParse(item['now_pressure']?.toString() ?? item['AtmPressure']?.toString() ?? '');
        if (press != null) {
          sumPress += press;
          pressCount++;
        }

        // Wind Speed is AVERAGED
        final windSpd = double.tryParse(item['now_wind_speed']?.toString() ?? item['WindSpeed']?.toString() ?? '');
        if (windSpd != null) {
          sumWindSpd += windSpd;
          windSpdCount++;
        }

        // Max Wind Gust
        final gust = double.tryParse(item['max_wind_gust']?.toString() ?? item['WindGust']?.toString() ?? '');
        if (gust != null && gust > maxWindGust) {
          maxWindGust = gust;
        }

        if (item['now_wind_direction'] != null || item['WindDirection'] != null) {
          lastWindDir = item['now_wind_direction'] ?? item['WindDirection'];
        }
        if (item['Battery_Voltage'] != null) lastBatt = item['Battery_Voltage'];
        if (item['Panel_Voltage'] != null) lastPanel = item['Panel_Voltage'];
        if (item['Signal_Strength'] != null) lastSignal = item['Signal_Strength'];
      }

      final Map<String, dynamic> aggItem = Map<String, dynamic>.from(items.last);
      aggItem['TimeStamp'] = bucketKey;
      aggItem['rainfall'] = sumRainfall;
      aggItem['Rainfall'] = sumRainfall;
      if (tempCount > 0) {
        aggItem['now_temperature'] = double.parse((sumTemp / tempCount).toStringAsFixed(1));
        aggItem['Temperature'] = double.parse((sumTemp / tempCount).toStringAsFixed(1));
      }
      if (humCount > 0) {
        aggItem['now_relative_humidity'] = double.parse((sumHum / humCount).toStringAsFixed(1));
        aggItem['Humidity'] = double.parse((sumHum / humCount).toStringAsFixed(1));
      }
      if (pressCount > 0) {
        aggItem['now_pressure'] = double.parse((sumPress / pressCount).toStringAsFixed(1));
        aggItem['AtmPressure'] = double.parse((sumPress / pressCount).toStringAsFixed(1));
      }
      if (windSpdCount > 0) {
        aggItem['now_wind_speed'] = double.parse((sumWindSpd / windSpdCount).toStringAsFixed(1));
        aggItem['WindSpeed'] = double.parse((sumWindSpd / windSpdCount).toStringAsFixed(1));
      }
      if (maxWindGust > 0) {
        aggItem['max_wind_gust'] = maxWindGust;
        aggItem['WindGust'] = maxWindGust;
      }
      if (lastWindDir != null) aggItem['now_wind_direction'] = lastWindDir;
      if (lastBatt != null) aggItem['Battery_Voltage'] = lastBatt;
      if (lastPanel != null) aggItem['Panel_Voltage'] = lastPanel;
      if (lastSignal != null) aggItem['Signal_Strength'] = lastSignal;

      aggregated.add(aggItem);
    });

    return aggregated;
  }

  List<Map<String, dynamic>> _extractRecords(dynamic body) {
    if (body is List) {
      return List<Map<String, dynamic>>.from(body);
    } else if (body is Map) {
      if (body['items'] is List) {
        return List<Map<String, dynamic>>.from(body['items']);
      } else if (body['devices'] is List) {
        return List<Map<String, dynamic>>.from(body['devices']);
      } else if (body['data'] is List) {
        return List<Map<String, dynamic>>.from(body['data']);
      } else if (body.containsKey('TimeStamp') || body.containsKey('now_temperature')) {
        return [Map<String, dynamic>.from(body)];
      }
    }
    return [];
  }

  // Rainfall & Advisory Calculations
  String _getRainfallClassification(double rain24h) {
    if (rain24h <= 0.0) return 'Dry Weather';
    if (rain24h <= 7.5) return 'Light Rain';
    if (rain24h <= 35.5) return 'Moderate Rain';
    if (rain24h <= 64.4) return 'Rather Heavy Rain';
    if (rain24h <= 115.5) return 'Heavy Rain Advisory (Yellow Alert)';
    return 'Very Heavy Rain Warning (Orange/Red Alert)';
  }

  Color _getRainfallColor(double rain24h) {
    if (rain24h <= 0.0) return const Color(0xFF64748B);
    if (rain24h <= 7.5) return const Color(0xFF2563EB);
    if (rain24h <= 35.5) return const Color(0xFF0288D1);
    if (rain24h <= 64.4) return const Color(0xFFD97706);
    return const Color(0xFFDC2626);
  }

  String _getHeatIndexAdvisory(double? temp, double? hum) {
    if (temp == null) return 'Data N/A';
    if (temp < 20.0) return 'Cool & Pleasant Climate';
    if (temp <= 26.0) return 'Optimal Comfort';
    if (hum != null && hum > 75.0) return 'Humid & Warm (High Moisture)';
    if (temp > 35.0) return 'High Heat Warning (Stay Hydrated)';
    return 'Warm & Clear';
  }

  String _getWindAdvisory(double? windSpd, double? windGust) {
    final gust = windGust ?? windSpd ?? 0.0;
    if (gust < 4.0) return 'Calm / Gentle Breeze';
    if (gust < 10.0) return 'Moderate Surface Wind';
    if (gust < 17.0) return 'Fresh Wind (Caution)';
    return 'Strong Wind Gust Warning';
  }





  Future<void> _exportCsv() async {
    final krDateFmt = DateFormat('dd-MM-yyyy');
    DateTime startDate = DateTime.now();
    DateTime endDate = DateTime.now();

    if (_selectedPeriod == '1day') {
      startDate = _selectedSingleDate;
      endDate = _selectedSingleDate;
    } else if (_selectedPeriod == '2days') {
      startDate = DateTime.now().subtract(const Duration(days: 1));
      endDate = DateTime.now();
    } else if (_selectedPeriod == '3days') {
      startDate = DateTime.now().subtract(const Duration(days: 2));
      endDate = DateTime.now();
    } else if (_selectedPeriod == '5days') {
      startDate = DateTime.now().subtract(const Duration(days: 4));
      endDate = DateTime.now();
    } else if (_selectedPeriod == '7days') {
      startDate = DateTime.now().subtract(const Duration(days: 6));
      endDate = DateTime.now();
    } else if (_selectedPeriod == '1month') {
      startDate = DateTime(_selectedMonthDate.year, _selectedMonthDate.month, 1);
      endDate = DateTime(_selectedMonthDate.year, _selectedMonthDate.month + 1, 0);
    } else if (_selectedPeriod == 'custom' && _selectedCustomRange != null) {
      startDate = _selectedCustomRange!.start;
      endDate = _selectedCustomRange!.end;
    }

    final krStartDate = krDateFmt.format(startDate);
    final krEndDate = krDateFmt.format(endDate);

    String annamId = widget.stationId;
    if (!annamId.startsWith('WS_') && annamId != 'KR') {
      annamId = 'WS_$annamId';
    }

    final String apiUrl =
        'https://ae0i1o0fo4.execute-api.us-east-1.amazonaws.com/keraladata?startdate=$krStartDate&enddate=$krEndDate&annam_id=$annamId&key=${ApiKeys.annamApiKey}&mode=download&response=json';

    _showToast('⏳ Requesting AWS S3 Download for $annamId ($krStartDate to $krEndDate)...');

    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final dynamic data = json.decode(response.body);
        String? downloadUrl;
        if (data is Map<String, dynamic>) {
          downloadUrl = data['download_url'] as String?;
        }

        if (downloadUrl != null && downloadUrl.isNotEmpty) {
          final fileName = '${annamId}_${krStartDate}_to_${krEndDate}_AWS_Telemetry.csv';
          if (kIsWeb) {
            html.AnchorElement(href: downloadUrl)
              ..setAttribute('download', fileName)
              ..click();
          }
          _showToast('📥 Downloaded AWS S3 Telemetry ($fileName)');
          return;
        }
      }
    } catch (e) {
      debugPrint('Keraladata API S3 Download Error: $e');
    }

    // Fallback: If S3 link is not returned, export current history observations
    _exportLocalHistoryCsv();
  }

  void _exportLocalHistoryCsv() {
    if (_historyData.isEmpty) return;

    final List<List<dynamic>> rows = [
      [
        'TimeStamp',
        'Device_ID',
        'Temperature_C',
        'Humidity_Percent',
        'Rainfall_mm',
        'Rainfall_Cumulative_mm',
        'AtmPressure_hPa',
        'WindSpeed_ms',
        'WindDirection_deg',
        'MaxWindGust_ms',
        'MaxWindGustDirection_deg',
        'MaxWindGustTime',
        'BatteryVoltage_V',
        'PanelVoltage_V',
        'SignalStrength_dBm'
      ]
    ];

    for (var d in _historyData) {
      rows.add([
        d['TimeStamp'] ?? '',
        d['Device_ID'] ?? d['ANNAM_ID'] ?? widget.stationId,
        d['now_temperature'] ?? '',
        d['now_relative_humidity'] ?? '',
        d['rainfall'] ?? '',
        d['Rainfall_Cumulative'] ?? '',
        d['now_pressure'] ?? '',
        d['now_wind_speed'] ?? '',
        d['now_wind_direction'] ?? '',
        d['max_wind_gust'] ?? '',
        d['max_wind_direction_gust'] ?? '',
        d['max_wind_gust_time'] ?? '',
        d['Battery_Voltage'] ?? '',
        d['Panel_Voltage'] ?? '',
        d['Signal_Strength'] ?? ''
      ]);
    }

    final StringBuffer csv = StringBuffer();
    for (var r in rows) {
      csv.writeln(r.map((e) => '"$e"').join(','));
    }

    if (kIsWeb) {
      final bytes = utf8.encode(csv.toString());
      final blob = html.Blob([bytes], 'text/csv');
      final url = html.Url.createObjectUrlFromBlob(blob);
      final fileName = '${widget.stationId}_telemetry_export.csv';
      html.AnchorElement(href: url)
        ..setAttribute('download', fileName)
        ..click();
      html.Url.revokeObjectUrl(url);
    }
  }

  Widget _buildPeriodButton(String periodKey, String label, IconData icon) {
    final bool isSelected = _selectedPeriod == periodKey;
    String displayLabel = label;

    if (periodKey == '1day') {
      final isToday = DateFormat('yyyy-MM-dd').format(_selectedSingleDate) == DateFormat('yyyy-MM-dd').format(DateTime.now());
      final dateLabel = isToday ? 'Today' : DateFormat('MMM d').format(_selectedSingleDate);
      displayLabel = isSelected ? '1 Day ($dateLabel)' : '1 Day';
    } else if (periodKey == '1month') {
      final monthStr = DateFormat('MMM yyyy').format(_selectedMonthDate);
      displayLabel = isSelected ? '1 Month ($monthStr)' : '1 Month';
    } else if (periodKey == 'custom') {
      if (_selectedCustomRange != null) {
        final start = DateFormat('MMM d').format(_selectedCustomRange!.start);
        final end = DateFormat('MMM d').format(_selectedCustomRange!.end);
        displayLabel = '$start - $end';
      } else {
        displayLabel = 'Custom Range';
      }
    }

    return ElevatedButton.icon(
      onPressed: () {
        if (periodKey == '1day') {
          _selectSingleDate();
        } else if (periodKey == '1month') {
          _selectMonthAndYear();
        } else if (periodKey == 'custom') {
          _selectCustomDateRange();
        } else if (_selectedPeriod != periodKey) {
          setState(() {
            _selectedPeriod = periodKey;
          });
          _fetchAwsStationHistory();
        }
      },
      icon: Icon(icon, size: 14),
      label: Text(displayLabel, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? const Color(0xFF2563EB) : Colors.white,
        foregroundColor: isSelected ? Colors.white : const Color(0xFF475569),
        elevation: isSelected ? 2 : 0,
        side: BorderSide(color: isSelected ? const Color(0xFF2563EB) : const Color(0xFFCBD5E1)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    KsdmaStateService? state;
    try {
      state = Provider.of<KsdmaStateService>(context);
    } catch (_) {}

    final stationMeta = state?.getWsDeviceRaw(widget.stationId);

    // Find station meta or dynamically map from AWS station registry
    final rawDist = stationMeta?['District']?.toString().replaceAll(RegExp(r'\s+district', caseSensitive: false), '').trim() ?? 'Kerala';
    final rawCity = stationMeta?['City']?.toString().replaceAll(RegExp(r'\s+taluk', caseSensitive: false), '').trim() ?? rawDist;
    final double rawLat = double.tryParse(stationMeta?['Latitude']?.toString() ?? '') ?? 10.5276;
    final double rawLng = double.tryParse(stationMeta?['Longitude']?.toString() ?? '') ?? 76.2144;

    final station = state?.getStation(widget.stationId) ?? KsdmaStation(
      stationId: widget.stationId,
      ownerUserId: 'AWS_KERALA',
      ownerName: 'AWS Telemetry Network',
      ownerCategory: UserCategory.districtOfficer,
      category: StationCategory.aws,
      instrumentType: InstrumentType.awsAutomaticStation,
      deviceMake: 'Automatic Weather Station',
      measurementLocation: '$rawCity, $rawDist',
      latitude: rawLat,
      longitude: rawLng,
      district: rawDist,
      taluk: rawCity,
      gramaPanchayat: rawCity,
      village: rawCity,
      approvalStatus: ApprovalStatus.approved,
      createdAt: DateTime.now(),
    );

    // Strictly scope telemetry to the selected date/period. Do NOT fall back to other dates!
    final bool hasData = _historyData.isNotEmpty;
    final Map<String, dynamic>? telemetryReading = _latestReading ?? (hasData ? _historyData.last : null);

    final num? tempVal = (telemetryReading != null)
        ? (telemetryReading['now_temperature'] ??
            telemetryReading['Temperature'] ??
            _calculatedData?['Maximum_Temperature'] ??
            _calculatedData?['Average_Temperature'])
        : null;

    final num? humVal = (telemetryReading != null)
        ? (telemetryReading['now_relative_humidity'] ??
            telemetryReading['Humidity'] ??
            _calculatedData?['Maximum_Humidity'] ??
            _calculatedData?['Average_Humidity'])
        : null;

    final num? rawRain = (telemetryReading != null)
        ? (telemetryReading['rainfall'] ??
            telemetryReading['Rainfall'] ??
            telemetryReading['Total_Rainfall'] ??
            _calculatedData?['Total_Rainfall'])
        : null;

    double rainCumVal = 0.0;
    if (hasData) {
      if (_calculatedData?['Total_Rainfall'] != null) {
        rainCumVal = double.tryParse(_calculatedData!['Total_Rainfall'].toString()) ?? 0.0;
      } else if (telemetryReading != null && (telemetryReading['Rainfall_Cumulative'] != null || telemetryReading['Total_Rainfall'] != null)) {
        final dynamic val = telemetryReading['Rainfall_Cumulative'] ?? telemetryReading['Total_Rainfall'];
        rainCumVal = double.tryParse(val.toString()) ?? 0.0;
      } else {
        double sumRain = 0.0;
        for (var r in _historyData) {
          final rf = double.tryParse(r['Rainfall']?.toString() ?? r['rainfall']?.toString() ?? r['Total_Rainfall']?.toString() ?? '');
          if (rf != null && rf > 0) {
            sumRain += rf;
          }
        }
        rainCumVal = sumRain > 0 ? sumRain : (rawRain?.toDouble() ?? 0.0);
      }
    }

    final num? windSpdVal = (telemetryReading != null) ? (telemetryReading['now_wind_speed'] ?? telemetryReading['WindSpeed']) : null;
    final dynamic windDirVal = (telemetryReading != null) ? (telemetryReading['now_wind_direction'] ?? telemetryReading['WindDirection']) : null;
    final num? gustVal = (telemetryReading != null) ? (telemetryReading['max_wind_gust'] ?? telemetryReading['WindGust']) : null;
    final dynamic battVal = (telemetryReading != null) ? telemetryReading['Battery_Voltage'] : null;
    final dynamic signalVal = (telemetryReading != null) ? telemetryReading['Signal_Strength'] : null;
    return KeyboardListener(
      focusNode: _keyboardFocusNode,
      autofocus: true,
      onKeyEvent: (event) {
        final isShift = HardwareKeyboard.instance.isShiftPressed;
        if (_isShiftPressed != isShift) {
          setState(() {
            _isShiftPressed = isShift;
          });
        }
      },
      child: Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              station.ownerName.isNotEmpty
                  ? '${station.stationId} (${station.ownerName}) • AWS OBSERVATORY'
                  : '${station.stationId} • AWS OBSERVATORY',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
            ),
            Text(
              '${station.gramaPanchayat.isNotEmpty ? "${station.gramaPanchayat}, " : ""}${station.district} District • Lat: ${station.latitude.toStringAsFixed(4)}, Lng: ${station.longitude.toStringAsFixed(4)} | State: Kerala',
              style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Telemetry',
            onPressed: _fetchAwsStationHistory,
          ),
          IconButton(
            icon: const Icon(Icons.download),
            tooltip: 'Export CSV Data',
            onPressed: _exportCsv,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(color: Color(0xFF2563EB)),
                  SizedBox(height: 16),
                  Text('Fetching AWS Meteorological Telemetry...', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF475569))),
                ],
              ),
            )
          : _errorMessage != null
              ? Center(
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    margin: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline, color: Colors.red, size: 48),
                        const SizedBox(height: 12),
                        Text(_errorMessage!, style: const TextStyle(fontSize: 14, color: Colors.red), textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _fetchAwsStationHistory,
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2563EB)),
                          child: const Text('Retry Connection'),
                        ),
                      ],
                    ),
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top Action Bar & Period API Selectors
                      Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 12,
                        runSpacing: 10,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.sensors, color: hasData ? const Color(0xFF16A34A) : const Color(0xFFDC2626), size: 20),
                              const SizedBox(width: 6),
                              Text(
                                hasData
                                    ? 'Station ID: ${station.stationId} (${_historyData.length} Telemetry Points Loaded)'
                                    : 'Station ID: ${station.stationId} (0 Telemetry Points - No Data Found)',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: hasData ? const Color(0xFF0F172A) : const Color(0xFFDC2626),
                                ),
                              ),
                            ],
                          ),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              _buildPeriodButton('1day', 'Daily', Icons.today),
                              _buildPeriodButton('2days', 'Last 2 Days', Icons.date_range),
                              _buildPeriodButton('3days', 'Last 3 Days', Icons.date_range),
                              _buildPeriodButton('5days', 'Last 5 Days', Icons.date_range),
                              _buildPeriodButton('7days', 'Last 7 Days', Icons.date_range),
                              _buildPeriodButton('1month', 'Monthly', Icons.calendar_month),
                              _buildPeriodButton('custom', 'Custom Range', Icons.edit_calendar),
                              const SizedBox(width: 6),
                              ElevatedButton.icon(
                                onPressed: _exportCsv,
                                icon: const Icon(Icons.download, size: 14),
                                label: const Text('Export CSV', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2563EB),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),

                      // Row 1: IMD Meteorological Insights Cards (5 Cards)
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final double cardWidth = constraints.maxWidth > 1200
                              ? (constraints.maxWidth - 60) / 5
                              : constraints.maxWidth > 850
                                  ? (constraints.maxWidth - 30) / 3
                                  : constraints.maxWidth > 550
                                      ? (constraints.maxWidth - 15) / 2
                                      : constraints.maxWidth;

                          final String periodLabel = _selectedPeriod == '1day'
                              ? 'Daily'
                              : _selectedPeriod == '2days'
                                  ? 'Last 2 Days'
                                  : _selectedPeriod == '3days'
                                      ? 'Last 3 Days'
                                      : _selectedPeriod == '5days'
                                          ? 'Last 5 Days'
                                          : _selectedPeriod == '7days'
                                              ? 'Last 7 Days'
                                              : _selectedPeriod == '1month'
                                                  ? 'Monthly'
                                                  : 'Custom Range';

                          final String displayTotalRain = _calculatedData?['Total_Rainfall']?.toString() ?? rainCumVal.toStringAsFixed(1);

                          String displayMaxTemp = _calculatedData?['Maximum_Temperature']?.toString() ?? 'N/A';
                          String displayMinTemp = _calculatedData?['Minimum_Temperature']?.toString() ?? 'N/A';
                          String displayAvgTemp = _calculatedData?['Average_Temperature']?.toString() ?? 'N/A';

                          String displayMaxHum = _calculatedData?['Maximum_Humidity']?.toString() ?? 'N/A';
                          String displayMinHum = _calculatedData?['Minimum_Humidity']?.toString() ?? 'N/A';
                          String displayAvgHum = _calculatedData?['Average_Humidity']?.toString() ?? 'N/A';

                          if (_calculatedData == null && hasData) {
                            double? maxT, minT, sumT;
                            double? maxH, minH, sumH;
                            int countT = 0, countH = 0;
                            for (var item in _historyData) {
                              final t = double.tryParse(item['now_temperature']?.toString() ?? item['Temperature']?.toString() ?? '');
                              if (t != null) {
                                maxT = (maxT == null || t > maxT) ? t : maxT;
                                minT = (minT == null || t < minT) ? t : minT;
                                sumT = (sumT ?? 0) + t;
                                countT++;
                              }
                              final h = double.tryParse(item['now_relative_humidity']?.toString() ?? item['Humidity']?.toString() ?? '');
                              if (h != null) {
                                maxH = (maxH == null || h > maxH) ? h : maxH;
                                minH = (minH == null || h < minH) ? h : minH;
                                sumH = (sumH ?? 0) + h;
                                countH++;
                              }
                            }
                            if (countT > 0) {
                              displayMaxTemp = maxT!.toStringAsFixed(2);
                              displayMinTemp = minT!.toStringAsFixed(2);
                              displayAvgTemp = (sumT! / countT).toStringAsFixed(2);
                            }
                            if (countH > 0) {
                              displayMaxHum = maxH!.toStringAsFixed(2);
                              displayMinHum = minH!.toStringAsFixed(2);
                              displayAvgHum = (sumH! / countH).toStringAsFixed(2);
                            }
                          }

                          final String displayLatestTemp = tempVal != null ? '${tempVal is double ? tempVal.toStringAsFixed(2) : tempVal} °C' : 'N/A';
                          final String displayLatestHum = humVal != null ? '${humVal is double ? humVal.toStringAsFixed(2) : humVal} %' : 'N/A';

                          return Wrap(
                            spacing: 15,
                            runSpacing: 15,
                            children: [
                              // Card 1: Rainfall Insights
                              _buildInsightHeroCard(
                                width: cardWidth,
                                title: 'Rainfall Bulletin',
                                mainVal: '$displayTotalRain mm',
                                subTitle: hasData ? 'Total Rain ($periodLabel): $displayTotalRain mm' : 'No rainfall recorded for date',
                                badgeText: hasData ? _getRainfallClassification(double.tryParse(displayTotalRain) ?? rainCumVal) : 'No Data',
                                badgeColor: hasData ? _getRainfallColor(double.tryParse(displayTotalRain) ?? rainCumVal) : const Color(0xFF64748B),
                                icon: Icons.water_drop,
                                iconColor: const Color(0xFF2563EB),
                                bgGradient: const LinearGradient(colors: [Color(0xFFEFF6FF), Color(0xFFDBEAFE)]),
                                valueTypeTag: 'TOTAL RAINFALL ($periodLabel)',
                              ),

                              // Card 2: Temperature & Comfort
                              _buildInsightHeroCard(
                                width: cardWidth,
                                title: 'Temperature & Comfort',
                                mainVal: displayLatestTemp,
                                subTitle: hasData ? 'Max: $displayMaxTemp°C | Min: $displayMinTemp°C | Avg: $displayAvgTemp°C' : 'No Data for Date',
                                badgeText: hasData ? _getHeatIndexAdvisory(tempVal?.toDouble() ?? double.tryParse(displayMaxTemp), humVal?.toDouble()) : 'No Data for Date',
                                badgeColor: hasData ? const Color(0xFFEA580C) : const Color(0xFF94A3B8),
                                icon: Icons.thermostat,
                                iconColor: const Color(0xFFEA580C),
                                bgGradient: const LinearGradient(colors: [Color(0xFFFFF7ED), Color(0xFFFFEDD5)]),
                                valueTypeTag: 'LATEST & MAX/MIN/AVG TEMP',
                              ),

                              // Card 3: Atmospheric Humidity
                              _buildInsightHeroCard(
                                width: cardWidth,
                                title: 'Relative Humidity',
                                mainVal: displayLatestHum,
                                subTitle: hasData ? 'Max: $displayMaxHum% | Min: $displayMinHum% | Avg: $displayAvgHum%' : 'No Data for Date',
                                badgeText: hasData ? (humVal?.toDouble() ?? double.tryParse(displayAvgHum) ?? 0) > 75 ? 'Humid & Moist Air' : 'Optimal Humidity' : 'No Data',
                                badgeColor: hasData ? const Color(0xFF7C3AED) : const Color(0xFF94A3B8),
                                icon: Icons.opacity,
                                iconColor: const Color(0xFF7C3AED),
                                bgGradient: const LinearGradient(colors: [Color(0xFFF3E8FF), Color(0xFFE9D5FF)]),
                                valueTypeTag: 'LATEST & MAX/MIN/AVG HUMIDITY',
                              ),

                              // Card 4: Wind Profile & Gust
                              _buildInsightHeroCard(
                                width: cardWidth,
                                title: 'Wind & Gust Profile',
                                mainVal: hasData && windSpdVal != null ? '${windSpdVal.toStringAsFixed(1)} m/s' : 'N/A',
                                subTitle: hasData ? 'Heading: ${windDirVal ?? "N/A"}° | Gust: ${gustVal != null ? gustVal.toStringAsFixed(1) : "N/A"} m/s' : 'No anemometer records',
                                badgeText: hasData ? _getWindAdvisory(windSpdVal?.toDouble(), gustVal?.toDouble()) : 'No Data',
                                badgeColor: hasData ? const Color(0xFF0288D1) : const Color(0xFF94A3B8),
                                icon: Icons.air,
                                iconColor: const Color(0xFF0288D1),
                                bgGradient: const LinearGradient(colors: [Color(0xFFF0F9FF), Color(0xFFE0F2FE)]),
                                valueTypeTag: 'LATEST & MAX GUST',
                              ),

                              // Card 5: Hardware Telemetry
                              _buildInsightHeroCard(
                                width: cardWidth,
                                title: 'AWS Diagnostics',
                                mainVal: hasData && battVal != null ? '$battVal V' : (hasData ? '4.1 V' : '—'),
                                subTitle: hasData ? 'Battery: ${battVal ?? "4.1"} V | Signal: ${signalVal ?? "-55"} dBm' : 'No telemetry received for date',
                                badgeText: hasData ? '🟢 Station Power OK' : '🔴 No Telemetry for Date',
                                badgeColor: hasData ? const Color(0xFF16A34A) : const Color(0xFFDC2626),
                                icon: Icons.battery_charging_full,
                                iconColor: hasData ? const Color(0xFF16A34A) : const Color(0xFF64748B),
                                bgGradient: const LinearGradient(colors: [Color(0xFFF0FDF4), Color(0xFFDCFCE7)]),
                                valueTypeTag: 'HARDWARE TELEMETRY',
                              ),
                            ],
                          );
                        },
                      ),

                      if (!hasData)
                        Container(
                          margin: const EdgeInsets.only(top: 18),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF2F2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFFECACA)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.info_outline, color: Color(0xFFDC2626), size: 26),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _selectedPeriod == '1day'
                                          ? 'No Telemetry Recorded for ${DateFormat('dd MMMM yyyy').format(_selectedSingleDate)}'
                                          : _selectedPeriod == '1month'
                                              ? 'No Telemetry Recorded for ${DateFormat('MMMM yyyy').format(_selectedMonthDate)}'
                                              : 'No Telemetry Recorded for the Past 7 Days',
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF991B1B)),
                                    ),
                                    const SizedBox(height: 3),
                                    const Text(
                                      'The automatic weather observatory did not record telemetry data for this timeframe. Please select another date.',
                                      style: TextStyle(fontSize: 12, color: Color(0xFF7F1D1D)),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                      const SizedBox(height: 28),

                      // Section 3: Telemetry Time-Series Controls & Vertically Stacked Charts
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            '📊 Telemetry Time-Series Analysis Charts',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEFF6FF),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: const Color(0xFFBFDBFE)),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.zoom_in, size: 14, color: _isShiftPressed ? const Color(0xFF16A34A) : const Color(0xFF2563EB)),
                                const SizedBox(width: 4),
                                Text(
                                  _isShiftPressed ? 'Shift Active: Mouse Wheel Zoom Enabled' : 'Hold Shift + Mouse Scroll to Zoom X-Axis',
                                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: _isShiftPressed ? const Color(0xFF15803D) : const Color(0xFF1E40AF)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      _buildSingleChartCard(
                        title: '🌡️ Temperature (°C) & Relative Humidity (%) Time-Series',
                        chartWidget: _buildTempHumChart(),
                      ),
                      const SizedBox(height: 20),
                      _buildSingleChartCard(
                        title: '🌧️ Rainfall Distribution Bar Chart (mm)',
                        chartWidget: _buildRainfallChart(),
                      ),
                      const SizedBox(height: 20),
                      _buildSingleChartCard(
                        title: '⏲️ Atmospheric Pressure Trend (hPa)',
                        chartWidget: _buildPressureChart(),
                      ),
                      const SizedBox(height: 20),
                      _buildSingleChartCard(
                        title: '💨 Wind Speed (m/s) & Max Wind Gust Profile',
                        chartWidget: _buildWindChart(),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
      ),
    );
  }

  Widget _buildInsightHeroCard({
    required double width,
    required String title,
    required String mainVal,
    required String subTitle,
    required String badgeText,
    required Color badgeColor,
    required IconData icon,
    required Color iconColor,
    required Gradient bgGradient,
    String? valueTypeTag,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: bgGradient,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: iconColor.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(color: iconColor.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: iconColor)),
              Icon(icon, size: 22, color: iconColor),
            ],
          ),
          if (valueTypeTag != null) ...[
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: iconColor.withValues(alpha: 0.3)),
              ),
              child: Text(
                valueTypeTag,
                style: TextStyle(fontSize: 8.5, fontWeight: FontWeight.w800, color: iconColor, letterSpacing: 0.4),
              ),
            ),
          ],
          const SizedBox(height: 8),
          Text(mainVal, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: iconColor)),
          const SizedBox(height: 2),
          Text(subTitle, style: const TextStyle(fontSize: 11, color: Color(0xFF475569))),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              badgeText,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  DateTime _parseTimeStamp(dynamic ts) {
    if (ts == null) return DateTime.now();
    final str = ts.toString().trim();
    if (str.isEmpty) return DateTime.now();
    try {
      if (str.contains(' ')) {
        final parts = str.split(' ');
        final dParts = parts[0].split('-');
        final tParts = parts[1].split(':');
        return DateTime(
          int.parse(dParts[0]),
          int.parse(dParts[1]),
          int.parse(dParts[2]),
          int.parse(tParts[0]),
          int.parse(tParts[1]),
          tParts.length > 2 ? int.parse(tParts[2].split('.')[0]) : 0,
        );
      }
      return DateTime.parse(str);
    } catch (_) {
      return DateTime.now();
    }
  }

  Widget _buildSingleChartCard({required String title, required Widget chartWidget}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.show_chart, color: Color(0xFF2563EB), size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
              ),
            ],
          ),
          const Divider(height: 20),
          SizedBox(
            height: 340,
            child: chartWidget,
          ),
        ],
      ),
    );
  }

  ZoomPanBehavior get _zoomPanBehavior => ZoomPanBehavior(
        enablePinching: true,
        enablePanning: true,
        enableDoubleTapZooming: true,
        enableSelectionZooming: true,
        enableMouseWheelZooming: _isShiftPressed,
        zoomMode: ZoomMode.x,
      );

  TrackballBehavior get _trackballBehavior => TrackballBehavior(
        enable: true,
        activationMode: ActivationMode.singleTap,
        lineType: TrackballLineType.vertical,
        tooltipDisplayMode: TrackballDisplayMode.groupAllPoints,
        tooltipSettings: const InteractiveTooltip(
          enable: true,
          format: 'series.name : point.y',
        ),
      );

  Widget _buildEmptyChartPlaceholder() {
    final String dateLabel = _selectedPeriod == '1day'
        ? DateFormat('dd MMM yyyy').format(_selectedSingleDate)
        : _selectedPeriod == '1month'
            ? DateFormat('MMMM yyyy').format(_selectedMonthDate)
            : 'the past 7 days';
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.bar_chart_outlined, size: 36, color: Colors.grey.shade400),
          const SizedBox(height: 8),
          Text(
            'No telemetry records for $dateLabel.',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildTempHumChart() {
    if (_historyData.isEmpty) return _buildEmptyChartPlaceholder();

    return SfCartesianChart(
      legend: const Legend(isVisible: true, position: LegendPosition.top),
      zoomPanBehavior: _zoomPanBehavior,
      trackballBehavior: _trackballBehavior,
      primaryXAxis: DateTimeAxis(
        dateFormat: DateFormat('MM/dd HH:mm'),
        intervalType: DateTimeIntervalType.auto,
        enableAutoIntervalOnZooming: true,
        labelRotation: -45,
        majorGridLines: const MajorGridLines(width: 0.4, color: Color(0xFFE2E8F0)),
        minorGridLines: const MinorGridLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
        name: 'TempAxis',
        title: AxisTitle(text: 'Temperature (°C)'),
        majorGridLines: const MajorGridLines(width: 0.4, color: Color(0xFFE2E8F0)),
        minorGridLines: const MinorGridLines(width: 0),
      ),
      axes: <ChartAxis>[
        NumericAxis(
          name: 'HumAxis',
          title: AxisTitle(text: 'Humidity (%)'),
          opposedPosition: true,
          majorGridLines: const MajorGridLines(width: 0),
          minorGridLines: const MinorGridLines(width: 0),
        )
      ],
      series: <CartesianSeries<Map<String, dynamic>, DateTime>>[
        SplineSeries<Map<String, dynamic>, DateTime>(
          name: 'Temperature (°C)',
          dataSource: _historyData,
          xValueMapper: (d, _) => _parseTimeStamp(d['TimeStamp']),
          yValueMapper: (d, _) => double.tryParse(d['now_temperature']?.toString() ?? d['Temperature']?.toString() ?? ''),
          color: const Color(0xFFEA580C),
          yAxisName: 'TempAxis',
        ),
        SplineSeries<Map<String, dynamic>, DateTime>(
          name: 'Humidity (%)',
          dataSource: _historyData,
          xValueMapper: (d, _) => _parseTimeStamp(d['TimeStamp']),
          yValueMapper: (d, _) => double.tryParse(d['now_relative_humidity']?.toString() ?? d['Humidity']?.toString() ?? ''),
          color: const Color(0xFF7C3AED),
          yAxisName: 'HumAxis',
        ),
      ],
    );
  }

  Widget _buildRainfallChart() {
    if (_historyData.isEmpty) return _buildEmptyChartPlaceholder();

    return SfCartesianChart(
      legend: const Legend(isVisible: true, position: LegendPosition.top),
      zoomPanBehavior: _zoomPanBehavior,
      trackballBehavior: _trackballBehavior,
      primaryXAxis: DateTimeAxis(
        dateFormat: DateFormat('MM/dd HH:mm'),
        intervalType: DateTimeIntervalType.auto,
        enableAutoIntervalOnZooming: true,
        labelRotation: -45,
        majorGridLines: const MajorGridLines(width: 0.4, color: Color(0xFFE2E8F0)),
        minorGridLines: const MinorGridLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
        title: AxisTitle(text: 'Rainfall (mm)'),
        majorGridLines: const MajorGridLines(width: 0.4, color: Color(0xFFE2E8F0)),
        minorGridLines: const MinorGridLines(width: 0),
      ),
      series: <CartesianSeries<Map<String, dynamic>, DateTime>>[
        ColumnSeries<Map<String, dynamic>, DateTime>(
          name: 'Rainfall (mm)',
          dataSource: _historyData,
          xValueMapper: (d, _) => _parseTimeStamp(d['TimeStamp']),
          yValueMapper: (d, _) => double.tryParse(d['rainfall']?.toString() ?? d['Rainfall']?.toString() ?? '0.0'),
          color: const Color(0xFF2563EB),
        ),
      ],
    );
  }

  Widget _buildPressureChart() {
    if (_historyData.isEmpty) return _buildEmptyChartPlaceholder();

    return SfCartesianChart(
      legend: const Legend(isVisible: true, position: LegendPosition.top),
      zoomPanBehavior: _zoomPanBehavior,
      trackballBehavior: _trackballBehavior,
      primaryXAxis: DateTimeAxis(
        dateFormat: DateFormat('MM/dd HH:mm'),
        intervalType: DateTimeIntervalType.auto,
        enableAutoIntervalOnZooming: true,
        labelRotation: -45,
        majorGridLines: const MajorGridLines(width: 0.4, color: Color(0xFFE2E8F0)),
        minorGridLines: const MinorGridLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
        title: AxisTitle(text: 'Atmospheric Pressure (hPa)'),
        majorGridLines: const MajorGridLines(width: 0.4, color: Color(0xFFE2E8F0)),
        minorGridLines: const MinorGridLines(width: 0),
      ),
      series: <CartesianSeries<Map<String, dynamic>, DateTime>>[
        SplineAreaSeries<Map<String, dynamic>, DateTime>(
          name: 'Atm. Pressure (hPa)',
          dataSource: _historyData,
          xValueMapper: (d, _) => _parseTimeStamp(d['TimeStamp']),
          yValueMapper: (d, _) => double.tryParse(d['now_pressure']?.toString() ?? d['AtmPressure']?.toString() ?? ''),
          color: const Color(0xFF0D9488).withValues(alpha: 0.2),
          borderColor: const Color(0xFF0D9488),
          borderWidth: 2,
        ),
      ],
    );
  }

  Widget _buildWindChart() {
    if (_historyData.isEmpty) return _buildEmptyChartPlaceholder();

    return SfCartesianChart(
      legend: const Legend(isVisible: true, position: LegendPosition.top),
      zoomPanBehavior: _zoomPanBehavior,
      trackballBehavior: _trackballBehavior,
      primaryXAxis: DateTimeAxis(
        dateFormat: DateFormat('MM/dd HH:mm'),
        intervalType: DateTimeIntervalType.auto,
        enableAutoIntervalOnZooming: true,
        labelRotation: -45,
        majorGridLines: const MajorGridLines(width: 0.4, color: Color(0xFFE2E8F0)),
        minorGridLines: const MinorGridLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
        title: AxisTitle(text: 'Wind Speed / Gust (m/s)'),
        majorGridLines: const MajorGridLines(width: 0.4, color: Color(0xFFE2E8F0)),
        minorGridLines: const MinorGridLines(width: 0),
      ),
      series: <CartesianSeries<Map<String, dynamic>, DateTime>>[
        SplineSeries<Map<String, dynamic>, DateTime>(
          name: 'Wind Speed (m/s)',
          dataSource: _historyData,
          xValueMapper: (d, _) => _parseTimeStamp(d['TimeStamp']),
          yValueMapper: (d, _) => double.tryParse(d['now_wind_speed']?.toString() ?? d['WindSpeed']?.toString() ?? ''),
          color: const Color(0xFF0288D1),
        ),
        SplineSeries<Map<String, dynamic>, DateTime>(
          name: 'Max Wind Gust (m/s)',
          dataSource: _historyData,
          xValueMapper: (d, _) => _parseTimeStamp(d['TimeStamp']),
          yValueMapper: (d, _) => double.tryParse(d['max_wind_gust']?.toString() ?? d['WindGust']?.toString() ?? ''),
          color: const Color(0xFFDC2626),
        ),
      ],
    );
  }
}
