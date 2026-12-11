import 'dart:async';
import 'dart:typed_data';
import 'package:universal_html/html.dart' as html;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../models/ksdma_models.dart';
import '../services/ksdma_state_service.dart';
import '../services/ksdma_api_service.dart';
import '../theme/ksdma_theme.dart';
import 'ksdma_auth_modal.dart';
import 'package:cloud_sense_webapp/src/utils/DeleteDevice.dart';

class KsdmaRegistrationView extends StatefulWidget {
  final VoidCallback? onSuccess;

  const KsdmaRegistrationView({super.key, this.onSuccess});

  @override
  State<KsdmaRegistrationView> createState() => _KsdmaRegistrationViewState();
}

class _KsdmaRegistrationViewState extends State<KsdmaRegistrationView> {
  int _currentStep = 1; // 1: Instrument, 2: Location, 3: Upload, 4: Submit

  InstrumentType _selectedType = InstrumentType.rainGauge;
  late final TextEditingController _nicknameController;
  late final TextEditingController _makeModelController;
  late final TextEditingController _dateController;
  String _ownershipType = 'Personal';
  late final TextEditingController _mobileController;
  late final TextEditingController _emailController;
  bool _confirmedImdProtocol = false;

  // Location Fields (Step 2)
  late final TextEditingController _districtController;
  late final TextEditingController _talukController;
  late final TextEditingController _gpController;
  late final TextEditingController _villageController;
  late final TextEditingController _latController;
  late final TextEditingController _lngController;
  late final TextEditingController _photoUrlController;

  final MapController _mapController = MapController();
  Timer? _coordSyncTimer;
  bool _isMapSatellite = false;
  bool _isLocatingGPS = false;
  bool _isOutsideKerala = false;
  Uint8List? _selectedPhotoBytes;
  String? _selectedPhotoContentType;
  String? _selectedPhotoName;
  bool _isSubmitting = false;

  void _onManualCoordChanged(String _) {
    _coordSyncTimer?.cancel();
    _coordSyncTimer = Timer(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      final lat = double.tryParse(_latController.text.trim());
      final lng = double.tryParse(_lngController.text.trim());
      if (lat == null || lng == null) return;
      if (lat < -90 || lat > 90 || lng < -180 || lng > 180) return;

      _mapController.move(LatLng(lat, lng), _mapController.camera.zoom);
      _syncPostGISLocation(showToast: false);
    });
  }

  void _onMapTapped(LatLng point) {
    final state = Provider.of<KsdmaStateService>(context, listen: false);
    final inKeralaBounds = point.latitude >= 8.0 &&
        point.latitude <= 13.1 &&
        point.longitude >= 74.5 &&
        point.longitude <= 77.8;

    setState(() {
      _latController.text = point.latitude.toStringAsFixed(4);
      _lngController.text = point.longitude.toStringAsFixed(4);

      if (!inKeralaBounds) {
        _isOutsideKerala = true;
        _districtController.text = '';
        _talukController.text = '';
        _gpController.text = '';
        _villageController.text = '';
        return;
      }

      _isOutsideKerala = false;
      final nearestDist = state.findNearestDistrictFromDb(point.latitude, point.longitude);
      if (_districtController.text != nearestDist) {
        _districtController.text = nearestDist;
        final taluks = state.getTaluksForDistrict(nearestDist);
        if (taluks.isNotEmpty) {
          _talukController.text = taluks.first;
        }
        final gps = state.getPanchayatsForTaluk(nearestDist, _talukController.text);
        if (gps.isNotEmpty) {
          _gpController.text = gps.first;
          _villageController.text = gps.first;
        }
      }
    });
    if (inKeralaBounds) {
      _syncPostGISLocation(showToast: false);
    } else {
      _showError('⚠️ Coordinates (${point.latitude.toStringAsFixed(4)}°N, ${point.longitude.toStringAsFixed(4)}°E) lie outside Kerala state boundaries!');
    }
  }

  Future<void> _autoDetectGPSLocation() async {
    setState(() => _isLocatingGPS = true);
    try {
      final pos = await html.window.navigator.geolocation.getCurrentPosition();
      final state = Provider.of<KsdmaStateService>(context, listen: false);
      final defaultCenter = state.getDistrictCenterFromDb(_districtController.text);
      final lat = (pos.coords?.latitude ?? defaultCenter.lat).toDouble();
      final lng = (pos.coords?.longitude ?? defaultCenter.lng).toDouble();

      setState(() {
        _latController.text = lat.toStringAsFixed(4);
        _lngController.text = lng.toStringAsFixed(4);
      });

      _mapController.move(LatLng(lat, lng), 11.5);
      await _syncPostGISLocation();
    } catch (e) {
      print('HTML5 Geolocation Error: $e');
      _showError('📍 Please allow Location Permission in your browser URL bar.');
    } finally {
      if (mounted) setState(() => _isLocatingGPS = false);
    }
  }

  Future<void> _syncPostGISLocation({bool showToast = true}) async {
    final lat = double.tryParse(_latController.text.trim());
    final lng = double.tryParse(_lngController.text.trim());
    if (lat == null || lng == null) {
      if (showToast) {
        _showError('⚠️ Enter valid Latitude and Longitude to sync PostGIS!');
      }
      return;
    }

    try {
      final api = KsdmaApiService();
      final geoRes = await api.reverseGeocodeLocation(lat, lng);

      if (geoRes != null) {
        final dist = (geoRes['district'] ?? '').trim();
        final taluk = (geoRes['taluk'] ?? '').trim();
        final gp = (geoRes['grama_panchayat'] ?? '').trim();

        if (dist == 'Outside Kerala' || geoRes['is_in_kerala'] == 'false') {
          if (mounted) {
            setState(() {
              _isOutsideKerala = true;
              _districtController.text = '';
              _talukController.text = '';
              _gpController.text = '';
              _villageController.text = '';
            });
          }
          _showError('⚠️ Coordinates (${lat.toStringAsFixed(4)}°N, ${lng.toStringAsFixed(4)}°E) lie outside Kerala state boundaries!');
          return;
        }

        if (!mounted) return;
        final state = Provider.of<KsdmaStateService>(context, listen: false);
        final districts = state.districtNames.isNotEmpty ? state.districtNames : KeralaAdminData.getDistricts();
        final matchedDist = districts.firstWhere(
          (d) => d.toLowerCase() == dist.toLowerCase(),
          orElse: () => '',
        );

        if (matchedDist.isNotEmpty) {
          setState(() {
            _isOutsideKerala = false;
            _districtController.text = matchedDist;
            final taluks = state.getTaluksForDistrict(matchedDist);
            final matchedTaluk = taluks.firstWhere(
              (t) => t.toLowerCase() == taluk.toLowerCase(),
              orElse: () => '',
            );
            if (matchedTaluk.isNotEmpty) {
              _talukController.text = matchedTaluk;
            } else if (taluks.isNotEmpty) {
              _talukController.text = taluks.first;
            }

            final gps = state.getPanchayatsForTaluk(matchedDist, _talukController.text);
            final matchedGp = gps.firstWhere(
              (g) => g.toLowerCase() == gp.toLowerCase(),
              orElse: () => '',
            );
            if (matchedGp.isNotEmpty) {
              _gpController.text = matchedGp;
            } else if (gp.isNotEmpty) {
              _gpController.text = gp;
            } else if (gps.isNotEmpty) {
              _gpController.text = gps.first;
            }
            _villageController.text = _gpController.text;
          });
        }
      }

      if (showToast) {
        _showToast('⚡ PostGIS Dynamic Geolocation Sync: ${_districtController.text} → ${_talukController.text} → ${_gpController.text}');
      }
    } catch (e) {
      if (showToast) {
        _showError('PostGIS Sync Error: $e');
      }
    }
  }

  Future<void> _showSearchablePanchayatDialog(List<String> gpOptions) async {
    String query = '';
    final selected = await showDialog<String>(
      context: context,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            final filtered = query.isEmpty
                ? gpOptions
                : gpOptions.where((g) => g.toLowerCase().contains(query.toLowerCase())).toList();

            return Dialog(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Container(
                width: 420,
                constraints: const BoxConstraints(maxHeight: 480),
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Select Grama Panchayat',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, size: 20, color: Color(0xFF475569)),
                          onPressed: () => Navigator.pop(dialogCtx),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      autofocus: true,
                      style: const TextStyle(fontSize: 13, color: Color(0xFF0F172A)),
                      decoration: InputDecoration(
                        hintText: 'Search Grama Panchayat...',
                        hintStyle: const TextStyle(fontSize: 12.5, color: Color(0xFF94A3B8)),
                        prefixIcon: const Icon(Icons.search, size: 18, color: Color(0xFF64748B)),
                        filled: true,
                        fillColor: const Color(0xFFF8FAFC),
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Color(0xFF0284C7), width: 1.5),
                        ),
                      ),
                      onChanged: (val) => setDialogState(() => query = val.trim()),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: filtered.isEmpty
                          ? const Center(
                              child: Text(
                                'No matching Grama Panchayat found.',
                                style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                              ),
                            )
                          : ListView.separated(
                              itemCount: filtered.length,
                              separatorBuilder: (_, __) => const Divider(height: 1, color: Color(0xFFF1F5F9)),
                              itemBuilder: (ctx, index) {
                                final item = filtered[index];
                                final isSelected = item == _gpController.text;
                                return ListTile(
                                  dense: true,
                                  title: Text(
                                    item,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                      color: isSelected ? const Color(0xFF0284C7) : const Color(0xFF0F172A),
                                    ),
                                  ),
                                  trailing: isSelected
                                      ? const Icon(Icons.check_circle, size: 18, color: Color(0xFF0284C7))
                                      : null,
                                  onTap: () => Navigator.pop(dialogCtx, item),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (selected != null && mounted) {
      setState(() {
        _gpController.text = selected;
        _villageController.text = selected;
      });
    }
  }

  String _maskPhone(String phone) {
    final clean = phone.trim();
    if (clean.length > 5) {
      return '${clean.substring(0, clean.length - 4)}XXXX';
    }
    return clean;
  }

  @override
  void initState() {
    super.initState();
    final state = Provider.of<KsdmaStateService>(context, listen: false);
    _nicknameController = TextEditingController();
    _makeModelController = TextEditingController();
    final now = DateTime.now();
    _dateController = TextEditingController(
      text: '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}',
    );
    final phone = state.currentUser.mobileNumber;
    _mobileController = TextEditingController(text: phone.isNotEmpty ? _maskPhone(phone) : '');
    _emailController = TextEditingController(text: state.currentUser.email);

    final initialDist = state.currentUser.district.isNotEmpty
        ? state.currentUser.district
        : (state.districtNames.isNotEmpty ? state.districtNames.first : 'Thiruvananthapuram');
    _districtController = TextEditingController(text: initialDist);
    _talukController = TextEditingController(text: state.currentUser.taluk.isNotEmpty ? state.currentUser.taluk : '');
    _gpController = TextEditingController(text: state.currentUser.gramaPanchayat.isNotEmpty ? state.currentUser.gramaPanchayat : '');
    _villageController = TextEditingController(text: state.currentUser.village.isNotEmpty ? state.currentUser.village : '');

    final center = state.getDistrictCenterFromDb(initialDist);
    _latController = TextEditingController(text: center.lat.toStringAsFixed(4));
    _lngController = TextEditingController(text: center.lng.toStringAsFixed(4));
    _photoUrlController = TextEditingController();
  }

  @override
  void dispose() {
    _coordSyncTimer?.cancel();
    _nicknameController.dispose();
    _makeModelController.dispose();
    _dateController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _districtController.dispose();
    _talukController.dispose();
    _gpController.dispose();
    _villageController.dispose();
    _latController.dispose();
    _lngController.dispose();
    _photoUrlController.dispose();
    super.dispose();
  }

  void _showError(String msg) {
    if (!mounted) return;
    DeleteDeviceUtils.showToastNotification(
      context: context,
      title: 'Alert',
      message: msg,
      isError: true,
    );
  }

  void _showToast(String msg, {bool isError = false}) {
    if (!mounted) return;
    DeleteDeviceUtils.showToastNotification(
      context: context,
      title: isError ? 'Alert' : 'Success',
      message: msg,
      isError: isError,
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<KsdmaStateService>(context);

    // If user is not signed in → prompt for login/registration
    if (!state.isLoggedIn) {
      return Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 480),
          margin: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.blue.shade100),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 20, offset: const Offset(0, 4)),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(color: Colors.blue.shade50, shape: BoxShape.circle),
                child: const Icon(Icons.person_add_alt_1_outlined, color: Color(0xFF2563EB), size: 32),
              ),
              const SizedBox(height: 20),
              const Text('🙋 Register as Volunteer First', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
              const SizedBox(height: 10),
              Text(
                'To register a weather instrument station and submit observations, please sign in or register as a Volunteer.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: Colors.black54, height: 1.5),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton.icon(
                  onPressed: () => KsdmaAuthModal.show(context, state),
                  icon: const Icon(Icons.app_registration, color: Colors.white, size: 18),
                  label: const Text('Sign In / Register as Volunteer', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 650;

        return SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 12.0 : 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Breadcrumb Header
              Row(
                children: const [
                  Text('Home > My Observations > ', style: TextStyle(fontSize: 11, color: Colors.grey)),
                  Text('Enter Observation', style: TextStyle(fontSize: 11, color: Color(0xFF2563EB), fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 12),

              // Title
              const Text('Register New Instrument', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
              const SizedBox(height: 16),

              // Stepper Ribbon
              if (isMobile)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF2563EB)),
                            child: Center(child: Text('$_currentStep', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11))),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _currentStep == 1 ? 'Instrument Details' : _currentStep == 2 ? 'Location Details' : 'Upload & Review',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F172A)),
                          ),
                        ],
                      ),
                      Text('Step $_currentStep of 3', style: const TextStyle(fontSize: 11, color: Color(0xFF64748B), fontWeight: FontWeight.w600)),
                    ],
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStepItem(1, 'Instrument Details', _currentStep == 1, _currentStep > 1),
                      const Expanded(child: Divider(indent: 10, endIndent: 10)),
                      _buildStepItem(2, 'Location Details', _currentStep == 2, _currentStep > 2),
                      const Expanded(child: Divider(indent: 10, endIndent: 10)),
                      _buildStepItem(3, 'Upload & Review', _currentStep == 3, _currentStep > 3),
                      const Expanded(child: Divider(indent: 10, endIndent: 10)),
                      _buildStepItem(4, 'Submit', _currentStep == 4, false),
                    ],
                  ),
                ),

              const SizedBox(height: 20),

              // Step Form Bodies
              if (_currentStep == 1) _buildStep1Form(isMobile),
              if (_currentStep == 2) _buildStep2Form(isMobile),
              if (_currentStep >= 3) _buildReviewSubmitForm(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStepItem(int number, String label, bool isActive, bool isDone) {
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive || isDone ? const Color(0xFF2563EB) : Colors.grey.shade200,
          ),
          child: Center(
            child: isDone
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : Text('$number', style: TextStyle(color: isActive || isDone ? Colors.white : Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            color: isActive ? const Color(0xFF1E293B) : Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildStep1Form(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Select Instrument Type *', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1E293B))),
        const SizedBox(height: 12),

        // Selection Cards Grid
        if (isMobile)
          GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 120,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            children: [
              _buildInstrumentCard(InstrumentType.rainGauge, 'Rain Gauge', '🌧'),
              _buildInstrumentCard(InstrumentType.maxMinThermometer, 'Max-Min Thermometer', '🌡'),
              _buildInstrumentCard(InstrumentType.riverGauge, 'River Gauge', '💧'),
              _buildInstrumentCard(InstrumentType.hygrometer, 'Hygrometer', '💨'),
            ],
          )
        else
          Row(
            children: [
              Expanded(child: _buildInstrumentCard(InstrumentType.rainGauge, 'Rain Gauge', '🌧')),
              const SizedBox(width: 12),
              Expanded(child: _buildInstrumentCard(InstrumentType.maxMinThermometer, 'Max-Min Thermometer', '🌡')),
              const SizedBox(width: 12),
              Expanded(child: _buildInstrumentCard(InstrumentType.riverGauge, 'River Level Gauge', '💧')),
              const SizedBox(width: 12),
              Expanded(child: _buildInstrumentCard(InstrumentType.hygrometer, 'Hygrometer', '💨')),
            ],
          ),

        const SizedBox(height: 16),

        // Info Alert Banner (Dynamic according to selected instrument)
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F9FF),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFBAE6FD)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.info_outline, color: Color(0xFF0284C7), size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_getInstrumentName(_selectedType), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0369A1))),
                    const SizedBox(height: 2),
                    Text(
                      _getInstrumentDesc(_selectedType),
                      style: const TextStyle(fontSize: 11, color: Color(0xFF0C4A6E)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Form Fields Row 1
        _buildFieldPair(
          isMobile,
          _buildTextField('Instrument Name / Nickname *', _nicknameController, hint: 'e.g. Terrace Rain Gauge'),
          _buildTextField('Make / Model ⓘ', _makeModelController, hint: 'e.g. Standard IMD Type'),
        ),

        const SizedBox(height: 14),

        // Form Fields Row 2
        _buildFieldPair(
          isMobile,
          _buildTextField(
            'Installation Date ⓘ',
            _dateController,
            suffixIcon: Icons.calendar_today_outlined,
            readOnly: true,
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime.now(),
              );
              if (picked != null) {
                setState(() {
                  _dateController.text = '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
                });
              }
            },
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Ownership Type ⓘ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5, color: Color(0xFF1E293B))),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFFCBD5E1)),
                ),
                child: DropdownButton<String>(
                  value: _ownershipType,
                  isExpanded: true,
                  dropdownColor: Colors.white,
                  underline: const SizedBox(),
                  style: const TextStyle(color: Color(0xFF0F172A), fontSize: 12.5, fontWeight: FontWeight.bold),
                  items: ['Personal', 'School / Institution', 'Panchayat', 'NGO'].map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 12.5, color: Color(0xFF0F172A), fontWeight: FontWeight.bold)))).toList(),
                  onChanged: (v) => setState(() => _ownershipType = v!),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 14),

        // Form Fields Row 3
        _buildFieldPair(
          isMobile,
          _buildTextField('Mobile Number *', _mobileController, hint: 'e.g. 9876543210'),
          _buildTextField('Email (Optional)', _emailController, hint: 'e.g. user@domain.com'),
        ),

        const SizedBox(height: 16),

        // Checkbox Confirm
        Row(
          children: [
            Checkbox(
              value: _confirmedImdProtocol,
              onChanged: (v) => setState(() => _confirmedImdProtocol = v!),
              activeColor: const Color(0xFF2563EB),
            ),
            const Expanded(
              child: Text('I confirm that I will take observations as per IMD standard methods. *', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Full Width Action Button (Next to Step 2 with validation)
        SizedBox(
          width: double.infinity,
          height: 44,
          child: ElevatedButton(
            onPressed: () {
              if (_nicknameController.text.trim().isEmpty) {
                _showError('⚠️ Instrument Name / Nickname is mandatory!');
                return;
              }
              if (_mobileController.text.trim().isEmpty) {
                _showError('⚠️ Mobile Number is mandatory!');
                return;
              }
              if (!_confirmedImdProtocol) {
                _showError('⚠️ Please check the box to confirm observation protocol!');
                return;
              }
              setState(() => _currentStep = 2);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2563EB),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            ),
            child: const Text('Next: Location Details', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ),
        ),
      ],
    );
  }

  Widget _buildStep2Form(bool isMobile) {
    final state = Provider.of<KsdmaStateService>(context);
    final districtOptions = state.districtNames;

    if (!_isOutsideKerala) {
      if (_districtController.text.isEmpty || !districtOptions.contains(_districtController.text)) {
        _districtController.text = districtOptions.isNotEmpty ? districtOptions.first : '';
      }
    }

    final talukOptions = _isOutsideKerala ? <String>[] : state.getTaluksForDistrict(_districtController.text);
    if (!_isOutsideKerala) {
      if (_talukController.text.isEmpty || !talukOptions.contains(_talukController.text)) {
        _talukController.text = talukOptions.isNotEmpty ? talukOptions.first : '';
      }
    }

    final gpOptions = _isOutsideKerala ? <String>[] : state.getPanchayatsForTaluk(_districtController.text, _talukController.text);
    if (!_isOutsideKerala) {
      if (_gpController.text.isEmpty || !gpOptions.contains(_gpController.text)) {
        _gpController.text = gpOptions.isNotEmpty ? gpOptions.first : '';
      }
      if (_villageController.text.isEmpty) {
        _villageController.text = _gpController.text;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Geographic Location Details', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0F172A))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: _isOutsideKerala ? const Color(0xFFFEE2E2) : const Color(0xFFDCFCE7),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: _isOutsideKerala ? const Color(0xFFFCA5A5) : const Color(0xFF86EFAC)),
              ),
              child: Text(
                _isOutsideKerala ? '⚠ Outside Kerala Boundaries' : '✓ Kerala Boundary Verified',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: _isOutsideKerala ? const Color(0xFFDC2626) : const Color(0xFF16A34A),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Row 1: Cascading District & Taluk Dropdowns
        _buildFieldPair(
          isMobile,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('District *', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5, color: Color(0xFF1E293B))),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFFCBD5E1)),
                ),
                child: DropdownButton<String>(
                  value: districtOptions.contains(_districtController.text) ? _districtController.text : null,
                  hint: const Text('Outside Kerala — Select District', style: TextStyle(fontSize: 12, color: Color(0xFFDC2626))),
                  isExpanded: true,
                  dropdownColor: Colors.white,
                  underline: const SizedBox(),
                  style: const TextStyle(color: Color(0xFF0F172A), fontSize: 12.5, fontWeight: FontWeight.bold),
                  items: districtOptions.map((d) => DropdownMenuItem(value: d, child: Text(d, style: const TextStyle(fontSize: 12.5, color: Color(0xFF0F172A), fontWeight: FontWeight.bold)))).toList(),
                  onChanged: (v) {
                    if (v != null) {
                      setState(() {
                        _isOutsideKerala = false;
                        _districtController.text = v;
                        final newTaluks = state.getTaluksForDistrict(v);
                        _talukController.text = newTaluks.isNotEmpty ? newTaluks.first : '';
                        final newPanchayats = state.getPanchayatsForTaluk(v, _talukController.text);
                        _gpController.text = newPanchayats.isNotEmpty ? newPanchayats.first : '';
                        _villageController.text = _gpController.text;

                        final center = state.getDistrictCenterFromDb(v);
                        _latController.text = center.lat.toStringAsFixed(4);
                        _lngController.text = center.lng.toStringAsFixed(4);
                        _mapController.move(LatLng(center.lat, center.lng), 10.5);
                      });
                    }
                  },
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Taluk *', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5, color: Color(0xFF1E293B))),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFFCBD5E1)),
                ),
                child: DropdownButton<String>(
                  value: talukOptions.contains(_talukController.text) ? _talukController.text : null,
                  hint: Text(
                    _isOutsideKerala ? 'Outside Kerala' : 'Select Taluk',
                    style: TextStyle(fontSize: 12, color: _isOutsideKerala ? const Color(0xFFDC2626) : const Color(0xFF94A3B8)),
                  ),
                  isExpanded: true,
                  dropdownColor: Colors.white,
                  underline: const SizedBox(),
                  style: const TextStyle(color: Color(0xFF0F172A), fontSize: 12.5, fontWeight: FontWeight.bold),
                  items: talukOptions.map((t) => DropdownMenuItem(value: t, child: Text(t, style: const TextStyle(fontSize: 12.5, color: Color(0xFF0F172A), fontWeight: FontWeight.bold)))).toList(),
                  onChanged: (v) {
                    if (v != null) {
                      setState(() {
                        _talukController.text = v;
                        final newPanchayats = state.getPanchayatsForTaluk(_districtController.text, v);
                        _gpController.text = newPanchayats.isNotEmpty ? newPanchayats.first : '';
                        _villageController.text = _gpController.text;
                      });
                    }
                  },
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Row 2: Cascading Grama Panchayat (Searchable) & Village
        _buildFieldPair(
          isMobile,
          gpOptions.isNotEmpty
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Grama Panchayat *', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5, color: Color(0xFF1E293B))),
                    const SizedBox(height: 6),
                    InkWell(
                      onTap: () => _showSearchablePanchayatDialog(gpOptions),
                      borderRadius: BorderRadius.circular(6),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: const Color(0xFFCBD5E1)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                gpOptions.contains(_gpController.text) ? _gpController.text : gpOptions.first,
                                style: const TextStyle(color: Color(0xFF0F172A), fontSize: 12.5, fontWeight: FontWeight.bold),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const Icon(Icons.search, size: 16, color: Color(0xFF64748B)),
                            const SizedBox(width: 4),
                            const Icon(Icons.arrow_drop_down, size: 20, color: Color(0xFF475569)),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              : _buildTextField('Grama Panchayat *', _gpController, hint: 'e.g. Ambalappuzha Panchayat'),
          _buildTextField('Village / Ward *', _villageController, hint: 'e.g. Village Name'),
        ),
        const SizedBox(height: 12),

        // Row 3: Latitude, Longitude Inputs (Read-Only: set via Map Pin or Auto-Detect GPS)
        _buildFieldPair(
          isMobile,
          _buildTextField('Latitude (°N) *', _latController, hint: 'e.g. 11.2588', readOnly: true),
          _buildTextField('Longitude (°E) *', _lngController, hint: 'e.g. 75.7804', readOnly: true),
        ),
        const SizedBox(height: 14),

        // Interactive Location Map Picker Card
        Container(
          height: 290,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF93C5FD), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              children: [
                FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: LatLng(
                      double.tryParse(_latController.text) ?? state.getDistrictCenterFromDb(_districtController.text).lat,
                      double.tryParse(_lngController.text) ?? state.getDistrictCenterFromDb(_districtController.text).lng,
                    ),
                    initialZoom: 10.0,
                    onTap: (tapPos, point) => _onMapTapped(point),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: _isMapSatellite
                          ? 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}'
                          : 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'gov.kerala.ksdma.cloudsense',
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: LatLng(
                            double.tryParse(_latController.text) ?? state.getDistrictCenterFromDb(_districtController.text).lat,
                            double.tryParse(_lngController.text) ?? state.getDistrictCenterFromDb(_districtController.text).lng,
                          ),
                          width: 48,
                          height: 48,
                          child: Container(
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
                            ),
                            child: const Icon(
                              Icons.location_on_rounded,
                              color: Colors.redAccent,
                              size: 42,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                // Top Header Overlay with Tap Hint & Controls
                Positioned(
                  top: 10,
                  left: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              const Icon(Icons.touch_app_rounded, size: 16, color: Color(0xFF2563EB)),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  'Tap map to set pin: ${_districtController.text} (${_latController.text}°N, ${_lngController.text}°E)',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5, color: Color(0xFF0F172A)),
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () => setState(() => _isMapSatellite = !_isMapSatellite),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: _isMapSatellite ? const Color(0xFF1E293B) : const Color(0xFFEFF6FF),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: const Color(0xFF3B82F6)),
                            ),
                            child: Text(
                              _isMapSatellite ? '🗺️ Street Map' : '🛰️ Satellite',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.bold,
                                color: _isMapSatellite ? Colors.white : const Color(0xFF1D4ED8),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // 1-Click GPS Auto-Detect & PostGIS Sync Action Bar
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F9FF),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFBAE6FD)),
          ),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _isLocatingGPS ? null : _autoDetectGPSLocation,
                  icon: _isLocatingGPS
                      ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Icon(Icons.my_location, size: 16),
                  label: Text(_isLocatingGPS ? 'Detecting Location...' : '📍 Auto-Detect GPS Location', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0284C7),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: _syncPostGISLocation,
                icon: const Icon(Icons.alt_route, size: 16, color: Color(0xFF0369A1)),
                label: const Text('⚡ Sync PostGIS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF0369A1))),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF0284C7)),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            OutlinedButton(
              onPressed: () => setState(() => _currentStep = 1),
              child: const Text('Back'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  if (_districtController.text.trim().isEmpty) {
                    _showError('⚠️ District is mandatory!');
                    return;
                  }
                  if (_talukController.text.trim().isEmpty) {
                    _showError('⚠️ Taluk is mandatory!');
                    return;
                  }
                  if (_gpController.text.trim().isEmpty) {
                    _showError('⚠️ Grama Panchayat is mandatory!');
                    return;
                  }

                  // Option 3: PostGIS Coordinates Boundary Validation
                  final lat = double.tryParse(_latController.text.trim());
                  final lng = double.tryParse(_lngController.text.trim());
                  if (lat == null || lng == null) {
                    _showError('⚠️ Please enter valid numeric Latitude and Longitude coordinates.');
                    return;
                  }
                  final coordErr = KeralaAdminData.validateCoordinates(lat, lng);
                  if (coordErr != null && coordErr.isNotEmpty) {
                    _showError(coordErr);
                    return;
                  }

                  setState(() => _currentStep = 3);
                },
                icon: const Icon(Icons.verified, size: 16),
                label: const Text('Validate & Next: Photo Upload', style: TextStyle(fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2563EB), foregroundColor: Colors.white),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _pickDevicePhoto() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        withData: true,
      );
      if (result != null && result.files.isNotEmpty) {
        final file = result.files.first;
        if (file.bytes != null) {
          if (file.bytes!.length > 5 * 1024 * 1024) {
            _showError('⚠️ Selected photo is too large (${(file.bytes!.length / (1024 * 1024)).toStringAsFixed(1)} MB). Please select an image under 5 MB.');
            return;
          }
          final ext = (file.extension ?? 'jpg').toLowerCase();
          final mime = ext == 'png'
              ? 'image/png'
              : ext == 'webp'
                  ? 'image/webp'
                  : 'image/jpeg';
          setState(() {
            _selectedPhotoBytes = file.bytes;
            _selectedPhotoContentType = mime;
            _selectedPhotoName = file.name;
            _photoUrlController.clear();
          });
          _showToast('📸 Photo "${file.name}" selected successfully!');
        }
      }
    } catch (e) {
      _showError('Error selecting photo from device: $e');
    }
  }

  Widget _buildPhotoImage({double? width, double? height, BoxFit fit = BoxFit.cover}) {
    if (_selectedPhotoBytes != null) {
      return Image.memory(
        _selectedPhotoBytes!,
        width: width,
        height: height,
        fit: fit,
      );
    }
    final imageUrl = _photoUrlController.text.trim().isNotEmpty
        ? _photoUrlController.text.trim()
        : 'https://images.unsplash.com/photo-1590055531615-f16d36ffe8ec?auto=format&fit=crop&w=400&q=80';
    return Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, __, ___) => Container(
        width: width,
        height: height,
        color: Colors.grey.shade300,
        padding: width == null ? const EdgeInsets.all(40) : EdgeInsets.zero,
        child: const Icon(Icons.broken_image, color: Colors.grey, size: 40),
      ),
    );
  }

  void _showZoomDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(16),
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            InteractiveViewer(
              panEnabled: true,
              minScale: 0.5,
              maxScale: 4.0,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: _buildPhotoImage(fit: BoxFit.contain),
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 28),
                style: IconButton.styleFrom(backgroundColor: Colors.black54),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewSubmitForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Upload Instrument Photo & Final Review', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),

        // Photo Upload Box
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.shade50.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: _showZoomDialog,
                    child: Tooltip(
                      message: '🔍 Click to Zoom Photo',
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: _buildPhotoImage(width: 120, height: 120, fit: BoxFit.cover),
                            ),
                            Container(
                              padding: const EdgeInsets.all(4),
                              margin: const EdgeInsets.all(4),
                              decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(4)),
                              child: const Icon(Icons.zoom_in, color: Colors.white, size: 16),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Upload Device Site Photo *', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        const SizedBox(height: 4),
                        const Text('Select an actual photo of your weather instrument taken from your Mobile camera or Gallery (max 5 MB).', style: TextStyle(fontSize: 11, color: Colors.blueGrey)),
                        const SizedBox(height: 10),
                        ElevatedButton.icon(
                          onPressed: _isSubmitting ? null : _pickDevicePhoto,
                          icon: const Icon(Icons.camera_alt_outlined, size: 18),
                          label: const Text('📁 Select Photo from Mobile / Computer', style: TextStyle(fontWeight: FontWeight.bold)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2563EB),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          ),
                        ),
                        if (_selectedPhotoBytes != null) ...[
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 16),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  'Selected: ${_selectedPhotoName ?? 'photo.jpg'} (${(_selectedPhotoBytes!.length / 1024).round()} KB)',
                                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF166534)),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              TextButton(
                                onPressed: _isSubmitting
                                    ? null
                                    : () => setState(() {
                                          _selectedPhotoBytes = null;
                                          _selectedPhotoContentType = null;
                                          _selectedPhotoName = null;
                                        }),
                                child: const Text('Clear', style: TextStyle(fontSize: 11)),
                              ),
                            ],
                          ),
                        ],
                        const SizedBox(height: 10),
                        TextField(
                          controller: _photoUrlController,
                          onChanged: (_) => setState(() {
                            _selectedPhotoBytes = null;
                            _selectedPhotoContentType = null;
                            _selectedPhotoName = null;
                          }),
                          decoration: const InputDecoration(
                            labelText: 'Or Paste Direct Photo URL',
                            hintText: 'https://...',
                            prefixIcon: Icon(Icons.link, size: 16),
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Checkbox confirmation
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(color: Colors.amber.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.amber.shade300)),
          child: CheckboxListTile(
            value: _confirmedImdProtocol,
            onChanged: (v) => setState(() => _confirmedImdProtocol = v ?? false),
            activeColor: const Color(0xFF16A34A),
            title: const Text(
              'I confirm this weather instrument is installed according to KSDMA/IMD guidelines (open ground, 1.5m height, away from trees/buildings).',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            dense: true,
          ),
        ),
        const SizedBox(height: 20),

        Row(
          children: [
            OutlinedButton(
              onPressed: _isSubmitting ? null : () => setState(() => _currentStep = 2),
              child: const Text('Back'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: _isSubmitting
                    ? null
                    : () async {
                        if (_nicknameController.text.trim().isEmpty) {
                          _showError('⚠️ Instrument Name / Nickname is mandatory!');
                          return;
                        }
                        if (_mobileController.text.trim().isEmpty) {
                          _showError('⚠️ Mobile Number is mandatory!');
                          return;
                        }
                        if (_districtController.text.trim().isEmpty || _talukController.text.trim().isEmpty || _gpController.text.trim().isEmpty || _villageController.text.trim().isEmpty) {
                          _showError('⚠️ Geographic Location details (District, Taluk, Panchayat, Village) are mandatory!');
                          return;
                        }
                        if (!_confirmedImdProtocol) {
                          _showError('⚠️ Please check the confirmation box to confirm observation protocol!');
                          return;
                        }

                        final state = Provider.of<KsdmaStateService>(context, listen: false);
                        final prefix = _selectedType == InstrumentType.rainGauge
                            ? 'RG'
                            : _selectedType == InstrumentType.maxMinThermometer
                                ? 'TM'
                                : _selectedType == InstrumentType.riverGauge
                                    ? 'RL'
                                    : 'WT';
                        final stationId = '$prefix-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

                        setState(() => _isSubmitting = true);
                        try {
                          String photoUrl;
                          if (_selectedPhotoBytes != null) {
                            final uploadedUrl = await state.apiService.uploadStationPhotoToS3(
                              bytes: _selectedPhotoBytes!,
                              contentType: _selectedPhotoContentType ?? 'image/jpeg',
                              stationId: stationId,
                            );
                            if (uploadedUrl == null || uploadedUrl.isEmpty) {
                              _showError('⚠️ Failed to upload photo. Please check your internet connection and try again.');
                              return;
                            }
                            photoUrl = uploadedUrl;
                          } else {
                            final typedUrl = _photoUrlController.text.trim();
                            photoUrl = (typedUrl.startsWith('http://') || typedUrl.startsWith('https://'))
                                ? typedUrl
                                : 'https://images.unsplash.com/photo-1590055531615-f16d36ffe8ec?auto=format&fit=crop&w=400&q=80';
                          }

                          final newStation = KsdmaStation(
                            stationId: stationId,
                            ownerUserId: state.currentUser.userId.isEmpty ? 'usr_admin_hq' : state.currentUser.userId,
                            ownerName: state.currentUser.fullName,
                            ownerCategory: state.currentUser.category,
                            category: StationCategory.manual,
                            instrumentType: _selectedType,
                            deviceMake: _makeModelController.text.isNotEmpty ? _makeModelController.text : _selectedType.displayName,
                            measurementLocation: _nicknameController.text.isNotEmpty ? _nicknameController.text : 'Main Site',
                            devicePhotoUrl: photoUrl,
                            latitude: double.tryParse(_latController.text) ?? state.getDistrictCenterFromDb(_districtController.text).lat,
                            longitude: double.tryParse(_lngController.text) ?? state.getDistrictCenterFromDb(_districtController.text).lng,
                            district: _districtController.text.trim(),
                            taluk: _talukController.text.trim(),
                            gramaPanchayat: _gpController.text.trim(),
                            village: _villageController.text.trim(),
                            approvalStatus: ApprovalStatus.pending,
                            createdAt: DateTime.now(),
                          );

                          await state.registerStation(newStation);

                          if (mounted) {
                            _showToast('Instrument $stationId registered! Saved to Cloud & Queued for Admin Approval.');
                            widget.onSuccess?.call();
                          }
                        } finally {
                          if (mounted) setState(() => _isSubmitting = false);
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF16A34A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: _isSubmitting
                    ? const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)),
                          SizedBox(width: 10),
                          Text('Uploading Photo & Submitting...', style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      )
                    : const Text('Submit & Send for Admin Approval', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInstrumentCard(InstrumentType type, String title, String emojiSymbol) {
    final sel = _selectedType == type;
    return GestureDetector(
      onTap: () => setState(() => _selectedType = type),
      child: Container(
        height: 105,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: sel ? KsdmaColors.primaryTint : KsdmaColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: sel ? KsdmaColors.primary : KsdmaColors.line, width: sel ? 2 : 1.5),
          boxShadow: sel ? KsdmaColors.cardShadow : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emojiSymbol, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 6),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: sel ? FontWeight.bold : FontWeight.w600,
                color: sel ? KsdmaColors.primaryDark : KsdmaColors.inkSoft,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getInstrumentName(InstrumentType type) {
    switch (type) {
      case InstrumentType.rainGauge:
        return 'Standard Rain Gauge';
      case InstrumentType.maxMinThermometer:
        return 'Maximum-Minimum Thermometer';
      case InstrumentType.riverGauge:
        return 'River Level Gauge';
      case InstrumentType.hygrometer:
      default:
        return 'Wet & Dry Bulb Thermometer (Psychrometer)';
    }
  }

  String _getInstrumentDesc(InstrumentType type) {
    switch (type) {
      case InstrumentType.rainGauge:
        return 'Measure daily accumulated rainfall (mm) at 08:30 AM IST standard IMD time.';
      case InstrumentType.maxMinThermometer:
        return 'Measure Maximum and Minimum daily air temperatures (°C).';
      case InstrumentType.riverGauge:
        return 'Measure river water stage level (m) above reference datum gauge.';
      case InstrumentType.hygrometer:
      default:
        return 'Measure Dry Bulb Temperature and Wet Bulb Temperature. Relative Humidity (%) will be calculated automatically.';
    }
  }

  Widget _buildFieldPair(bool isMobile, Widget child1, Widget child2) {
    if (isMobile) {
      return Column(
        children: [
          child1,
          const SizedBox(height: 12),
          child2,
        ],
      );
    }
    return Row(
      children: [
        Expanded(child: child1),
        const SizedBox(width: 16),
        Expanded(child: child2),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    String? hint,
    IconData? suffixIcon,
    VoidCallback? onTap,
    ValueChanged<String>? onChanged,
    bool readOnly = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5, color: Color(0xFF1E293B))),
        const SizedBox(height: 6),
        SizedBox(
          height: 40,
          child: TextField(
            controller: controller,
            readOnly: readOnly,
            onTap: onTap,
            onChanged: onChanged,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF0F172A), fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: hint,
              hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12, fontWeight: FontWeight.normal),
              suffixIcon: suffixIcon != null
                  ? IconButton(
                      icon: Icon(suffixIcon, size: 16, color: const Color(0xFF475569)),
                      onPressed: onTap,
                    )
                  : null,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: Color(0xFFCBD5E1))),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: Color(0xFFCBD5E1))),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5)),
            ),
          ),
        ),
      ],
    );
  }
}
