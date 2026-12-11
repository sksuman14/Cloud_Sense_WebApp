import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/ksdma_models.dart';
import 'ksdma_api_service.dart';

class KsdmaStateService extends ChangeNotifier {
  // AWS RDS PostgreSQL via Lambda REST API Service
  final KsdmaApiService apiService = KsdmaApiService();

  // Active User Profile
  late KsdmaUser currentUser;
  bool isLoggedIn = false;

  // === Auto-Refresh Settings & State ===
  int autoRefreshIntervalMinutes = 10;
  bool isAutoRefreshEnabled = true;
  DateTime? lastRefreshedAt;
  Timer? _autoRefreshTimer;

  String get lastRefreshedAtFormatted {
    final dt = lastRefreshedAt ?? DateTime.now();
    final hour = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$hour:$min IST';
  }

  void initAutoRefreshTimer() {
    _autoRefreshTimer?.cancel();
    if (!isAutoRefreshEnabled || autoRefreshIntervalMinutes <= 0) return;

    _autoRefreshTimer = Timer.periodic(Duration(minutes: autoRefreshIntervalMinutes), (_) {
      triggerSilentAutoRefresh();
    });
  }

  Future<void> triggerSilentAutoRefresh() async {
    lastRefreshedAt = DateTime.now();
    await fetchStationsIfNeeded(forceRefresh: true);
    await fetchObservationsIfNeeded(forceRefresh: true);
    lastRefreshedAt = DateTime.now();
    notifyListeners();
  }

  Future<void> updateAutoRefreshSettings(int intervalMinutes) async {
    autoRefreshIntervalMinutes = intervalMinutes;
    isAutoRefreshEnabled = intervalMinutes > 0;
    initAutoRefreshTimer();
    await _saveAutoRefreshPrefs();
    notifyListeners();
  }

  Future<void> _saveAutoRefreshPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('ksdma_auto_refresh_minutes', autoRefreshIntervalMinutes);
      await prefs.setBool('ksdma_auto_refresh_enabled', isAutoRefreshEnabled);
    } catch (_) {}
  }

  Future<void> _restoreAutoRefreshPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.containsKey('ksdma_auto_refresh_minutes')) {
        final val = prefs.getInt('ksdma_auto_refresh_minutes') ?? 10;
        if (val == 10 || val == 30 || val == 60) {
          autoRefreshIntervalMinutes = val;
        } else {
          autoRefreshIntervalMinutes = 10;
        }
        isAutoRefreshEnabled = prefs.getBool('ksdma_auto_refresh_enabled') ?? true;
      } else {
        autoRefreshIntervalMinutes = 10;
        isAutoRefreshEnabled = true;
      }
      initAutoRefreshTimer();
      notifyListeners();
    } catch (_) {}
  }

  // Datasets
  final List<KsdmaStation> _stations = [];
  final List<KsdmaObservation> _observations = [];
  final List<KsdmaUser> _champions = [];

  // Locally tracked rejected/approved station IDs — persist across re-fetches
  // so API timing issues never bring a rejected station back as pending
  final Set<String> _locallyRejectedIds = {};
  final Set<String> _locallyApprovedIds = {};

  // === Lazy Loading State ===
  // Loading flags — prevent duplicate concurrent fetches
  bool _stationsLoading = false;
  bool _observationsLoading = false;
  bool _championsLoading = false;

  // Last fetch timestamps — 5-minute cache to avoid redundant API calls
  DateTime? _stationsFetchedAt;
  DateTime? _observationsFetchedAt;
  DateTime? _championsFetchedAt;

  static const Duration _cacheValidity = Duration(minutes: 5);

  bool get stationsLoaded => _stations.isNotEmpty;
  bool get observationsLoaded => _observations.isNotEmpty;
  bool get championsLoaded => _champions.isNotEmpty;
  bool get stationsLoading => _stationsLoading;
  bool get observationsLoading => _observationsLoading;
  bool get championsLoading => _championsLoading;

  Map<String, dynamic>? getWsDeviceRaw(String deviceId) => apiService.getWsDeviceRaw(deviceId);

  // Filter & View State
  String selectedParameter = 'rainfall'; // rainfall, maxTemp, minTemp, humidity, riverLevel
  String selectedStationCategory = 'ALL'; // ALL, MANUAL, AWS
  String selectedAggregation = 'Today'; // Today, 2 Days, 3 Days, 5 Days, Weekly, Monthly
  String selectedDistrict = 'All Districts';
  String selectedTaluk = 'All Taluks';
  String selectedGramaPanchayat = 'All Panchayats';

  // PostGIS Spatial Search State
  double searchRadiusKm = 10.0;
  List<KsdmaStation> nearbyStations = [];
  bool isSearchingNearby = false;

  KsdmaStateService() {
    _initDefaultUser();
    _restoreSessionFromPrefs();
  }

  List<Map<String, dynamic>> _boundaries = [];
  List<Map<String, dynamic>> get boundaries => List.unmodifiable(_boundaries);

  List<String> get districtNames {
    final names = _boundaries
        .map((b) => (b['district_name'] ?? b['name'] ?? '').toString().trim())
        .where((n) => n.isNotEmpty)
        .toSet()
        .toList();
    names.addAll(_stations.map((s) => s.district.trim()).where((d) => d.isNotEmpty));
    final unique = names.toSet().toList();
    unique.sort();
    if (unique.isEmpty) {
      return KeralaAdminData.districtsAlphabetical;
    }
    return unique;
  }

  /// Dynamic District Center coordinates from PostgreSQL `administrative_boundaries` DB table
  ({double lat, double lng}) getDistrictCenterFromDb(String district) {
    for (var b in _boundaries) {
      final name = (b['district_name'] ?? b['name'] ?? '').toString().trim();
      if (name.toLowerCase() == district.toLowerCase().trim()) {
        final lat = double.tryParse(b['latitude']?.toString() ?? '');
        final lng = double.tryParse(b['longitude']?.toString() ?? '');
        if (lat != null && lng != null) {
          return (lat: lat, lng: lng);
        }
      }
    }
    return KeralaAdminData.getDistrictCenter(district);
  }

  /// Dynamic Nearest District lookup from PostgreSQL `administrative_boundaries` DB table
  String findNearestDistrictFromDb(double lat, double lng) {
    if (_boundaries.isEmpty) return KeralaAdminData.findNearestDistrict(lat, lng);

    String nearest = 'Kozhikode';
    double minDistance = double.infinity;
    for (var b in _boundaries) {
      final name = (b['district_name'] ?? b['name'] ?? '').toString().trim();
      final bLat = double.tryParse(b['latitude']?.toString() ?? '');
      final bLng = double.tryParse(b['longitude']?.toString() ?? '');
      if (name.isNotEmpty && bLat != null && bLng != null) {
        final dLat = bLat - lat;
        final dLng = bLng - lng;
        final distSq = dLat * dLat + dLng * dLng;
        if (distSq < minDistance) {
          minDistance = distSq;
          nearest = name;
        }
      }
    }
    return nearest;
  }

  Map<String, Map<String, List<String>>> _adminHierarchy = {};
  Map<String, Map<String, List<String>>> get adminHierarchy => _adminHierarchy;

  List<String> getTaluksForDistrict(String district) {
    if (district.trim().isEmpty) return [];
    final cleanDist = district.trim().toLowerCase();

    // Strict filtering: exclude 'district' rows; read taluk_name from taluk/panchayat rows
    final tSet = _boundaries
        .where((b) {
          final bDist = (b['district_name'] ?? '').toString().trim().toLowerCase();
          final bType = (b['boundary_type'] ?? '').toString().trim().toLowerCase();
          if (bType == 'district') return false;

          final tName = (b['taluk_name'] ?? (bType == 'taluk' ? b['name'] : '') ?? '').toString().trim();
          final isPanchayatRow = bType == 'panchayat' || (b['panchayat_name'] != null && (b['panchayat_name'] ?? '').toString().isNotEmpty);

          final distMatches = bDist == cleanDist;
          final isTalukType = bType == 'taluk' || (isPanchayatRow && tName.isNotEmpty);

          return distMatches && isTalukType && tName.isNotEmpty;
        })
        .map((b) {
          final bType = (b['boundary_type'] ?? '').toString().trim().toLowerCase();
          return (b['taluk_name'] ?? (bType == 'taluk' ? b['name'] : '') ?? '').toString().trim();
        })
        .where((n) => n.isNotEmpty)
        .toSet()
        .toList();

    if (tSet.isNotEmpty) {
      tSet.sort();
      return tSet;
    }

    if (_adminHierarchy.containsKey(district)) {
      final keys = _adminHierarchy[district]!.keys.toList();
      if (keys.isNotEmpty) {
        keys.sort();
        return keys;
      }
    }

    return [
      '$district HQ Taluk',
      '$district North',
      '$district South',
    ];
  }

  List<String> getPanchayatsForTaluk(String district, String taluk) {
    if (district.trim().isEmpty || taluk.trim().isEmpty) return [];

    final cleanDist = district.trim().toLowerCase();
    final cleanTaluk = taluk.trim().toLowerCase();

    // Strict cascading: boundary_type is 'panchayat', district matches AND taluk_name matches selected taluk
    final pSet = _boundaries
        .where((b) {
          final bType = (b['boundary_type'] ?? '').toString().trim().toLowerCase();
          if (bType == 'district' || bType == 'taluk') return false;

          final bDist = (b['district_name'] ?? '').toString().trim().toLowerCase();
          final bTaluk = (b['taluk_name'] ?? '').toString().trim().toLowerCase();
          final pName = (b['panchayat_name'] ?? b['name'] ?? '').toString().trim();

          final isPanchayatRow = bType == 'panchayat' || (b['panchayat_name'] != null && (b['panchayat_name'] ?? '').toString().isNotEmpty);
          final distMatches = bDist == cleanDist;
          final talukMatches = bTaluk == cleanTaluk || (bType == 'panchayat' && bTaluk.isEmpty);

          return isPanchayatRow && distMatches && talukMatches && pName.isNotEmpty;
        })
        .map((b) => (b['panchayat_name'] ?? b['name'] ?? '').toString().trim())
        .where((n) => n.isNotEmpty)
        .toSet()
        .toList();

    if (pSet.isNotEmpty) {
      pSet.sort();
      return pSet;
    }

    // Hierarchy tree match fallback
    if (_adminHierarchy.containsKey(district) && _adminHierarchy[district]!.containsKey(taluk)) {
      final list = List<String>.from(_adminHierarchy[district]![taluk]!);
      if (list.isNotEmpty) {
        list.sort();
        return list;
      }
    }

    // Default fallback names for the selected Taluk
    return [
      '$taluk Panchayat',
      '$taluk North',
      '$taluk South',
      '$taluk Central',
      '$taluk East',
    ];
  }

  List<String> get talukNames {
    if (selectedDistrict == 'All Districts') return ['All Taluks'];
    final tSet = _stations
        .where((s) => s.district.toLowerCase() == selectedDistrict.toLowerCase() && s.taluk.isNotEmpty)
        .map((s) => s.taluk.trim())
        .toSet()
        .toList();
    tSet.sort();
    return ['All Taluks', ...tSet];
  }

  List<String> get panchayatNames {
    final pSet = _stations
        .where((s) {
          if (selectedDistrict != 'All Districts' && s.district.toLowerCase() != selectedDistrict.toLowerCase()) return false;
          if (selectedTaluk != 'All Taluks' && s.taluk.toLowerCase() != selectedTaluk.toLowerCase()) return false;
          return s.gramaPanchayat.isNotEmpty;
        })
        .map((s) => s.gramaPanchayat.trim())
        .toSet()
        .toList();
    pSet.sort();
    return ['All Panchayats', ...pSet];
  }

  Future<void> searchNearbyStations(double lat, double lng, double radiusKm) async {
    isSearchingNearby = true;
    searchRadiusKm = radiusKm;
    notifyListeners();

    nearbyStations = await apiService.fetchNearbyStations(latitude: lat, longitude: lng, radiusKm: radiusKm);
    isSearchingNearby = false;
    notifyListeners();
  }

  List<KsdmaStation> get stations => List.unmodifiable(_stations);
  List<KsdmaObservation> get observations => List.unmodifiable(_observations);
  List<KsdmaUser> get champions {
    return _champions.where((u) => u.role == UserRole.volunteer && !u.userId.contains('admin') && u.category != UserCategory.adminHq).toList();
  }

  List<KsdmaStation> get approvedStations {
    return _stations.where((s) => s.approvalStatus == ApprovalStatus.approved).toList();
  }

  List<KsdmaStation> get pendingStations {
    return _stations.where((s) => s.approvalStatus == ApprovalStatus.pending).toList();
  }

  bool matchesStationCategory(KsdmaStation s) {
    final bool isAws = s.category == StationCategory.aws ||
        s.instrumentType == InstrumentType.awsAutomaticStation;
    if (selectedStationCategory == 'AWS') return isAws;
    if (selectedStationCategory == 'MANUAL') return !isAws;
    return true;
  }

  void setStationCategory(String category) {
    if (selectedStationCategory != category) {
      selectedStationCategory = category;
      notifyListeners();
    }
  }

  List<KsdmaStation> get filteredStations {
    return approvedStations.where((s) {
      if (!matchesStationCategory(s)) {
        return false;
      }
      if (selectedDistrict != 'All Districts' && s.district != selectedDistrict) {
        return false;
      }
      return true;
    }).toList();
  }

  void _initDefaultUser() {
    currentUser = KsdmaUser(
      userId: '',
      fullName: '',
      mobileNumber: '',
      email: '',
      role: UserRole.citizen,
      category: UserCategory.generalPublic,
      district: '',
      taluk: '',
      gramaPanchayat: '',
      village: '',
      streakDays: 0,
      totalObservations: 0,
      badgeTier: 'BRONZE',
    );
    isLoggedIn = false;
    lastRefreshedAt = DateTime.now();
    _restoreAutoRefreshPrefs();
    // Instant fast paint: load live AWS stations & observations within ~300ms, then enrich
    _initFastLiveData();
  }

  /// Progressive Fast Hydration:
  /// 1. Paint live AWS telemetry immediately (< 400ms)
  /// 2. Asynchronously load citizen stations, historical/yesterday AWS records, and metadata
  Future<void> _initFastLiveData() async {
    try {
      final wsDevices = await apiService.fetchWsNearestSensors();
      if (_stations.isEmpty && wsDevices.isNotEmpty) {
        _stations.addAll(apiService.mapWsDevicesToStations(wsDevices));
      }
      if (_observations.isEmpty && wsDevices.isNotEmpty) {
        _observations.addAll(apiService.mapWsDevicesToObservations(wsDevices));
      }
      notifyListeners();
    } catch (_) {}

    // In parallel, load full stations, observations, yesterday AWS telemetry & champions
    fetchStationsIfNeeded();
    fetchObservationsIfNeeded();
    fetchChampionsIfNeeded();
  }

  // Restore saved session from SharedPreferences on page refresh (F5)
  Future<void> _restoreSessionFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedName = prefs.getString('ksdma_user_name');
      final savedCategoryStr = prefs.getString('ksdma_user_category');
      final savedRoleStr = prefs.getString('ksdma_user_role');
      final savedToken = prefs.getString('ksdma_jwt_token');

      if (savedToken != null && savedToken.isNotEmpty) {
        apiService.jwtToken = savedToken;
      }

      if (savedName != null && savedName.isNotEmpty && savedCategoryStr != null) {
        final cat = UserCategory.values.firstWhere(
          (e) => e.name == savedCategoryStr,
          orElse: () => UserCategory.generalPublic,
        );
        final role = UserRole.values.firstWhere(
          (e) => e.name == savedRoleStr,
          orElse: () {
            if (cat == UserCategory.adminHq || savedName.contains('Admin')) return UserRole.admin;
            if (cat == UserCategory.districtOfficer || savedName.contains('Officer')) return UserRole.officer;
            return UserRole.volunteer;
          },
        );

        final userId = prefs.getString('ksdma_user_id') ?? '';
        final trainings = _loadCompletedTrainings(prefs, userId);

        currentUser = KsdmaUser(
          userId: userId,
          fullName: savedName,
          mobileNumber: prefs.getString('ksdma_user_phone') ?? '',
          email: prefs.getString('ksdma_user_email') ?? '',
          role: role,
          category: cat,
          district: prefs.getString('ksdma_user_district') ?? '',
          taluk: prefs.getString('ksdma_user_taluk') ?? '',
          gramaPanchayat: prefs.getString('ksdma_user_panchayat') ?? '',
          village: prefs.getString('ksdma_user_village') ?? '',
          streakDays: prefs.getInt('ksdma_user_streak') ?? 0,
          totalObservations: prefs.getInt('ksdma_user_obs') ?? 0,
          badgeTier: prefs.getString('ksdma_user_badge') ?? 'BRONZE',
          completedTrainings: trainings,
          avatarUrl: '',
        );
        isLoggedIn = true;
        notifyListeners();
      }
    } catch (e) {
      print('Notice restoring session: $e');
    }
  }

  Set<InstrumentType> _loadCompletedTrainings(SharedPreferences prefs, String userId) {
    final list = prefs.getStringList('ksdma_user_trainings_$userId') ??
                 prefs.getStringList('ksdma_user_trainings_global') ?? [];
    final set = <InstrumentType>{};
    for (var name in list) {
      for (var type in InstrumentType.values) {
        if (type.name == name) {
          set.add(type);
          break;
        }
      }
    }
    return set;
  }

  /// Checks if training is completed for a specific instrument type (Admins & Officers bypass)
  bool isInstrumentTrainingCompleted(InstrumentType type) {
    if (currentUser.role == UserRole.admin ||
        currentUser.role == UserRole.officer ||
        currentUser.category == UserCategory.adminHq ||
        currentUser.category == UserCategory.districtOfficer) {
      return true;
    }
    return currentUser.completedTrainings.contains(type);
  }

  /// Marks training completed for a given instrument type
  Future<void> completeTraining(InstrumentType type) async {
    currentUser.completedTrainings.add(type);
    try {
      final prefs = await SharedPreferences.getInstance();
      final list = currentUser.completedTrainings.map((t) => t.name).toList();
      final userId = currentUser.userId.isNotEmpty ? currentUser.userId : 'guest';
      await prefs.setStringList('ksdma_user_trainings_$userId', list);
      await prefs.setStringList('ksdma_user_trainings_global', list);

      // Async sync to AWS Lambda Backend API
      if (currentUser.userId.isNotEmpty) {
        apiService.updateUserTraining(currentUser.userId, type.name);
      }
    } catch (e) {
      print('Error saving completed training: $e');
    }
    notifyListeners();
  }

  // ============================================================
  // LAZY LOADING — Each view calls only the data it needs
  // ============================================================

  /// Called by Map Views, Dashboard, Admin Station panels
  Future<void> fetchStationsIfNeeded({bool forceRefresh = false}) async {
    if (_stationsLoading) return;
    final isStale = _stationsFetchedAt == null ||
        DateTime.now().difference(_stationsFetchedAt!) > _cacheValidity;
    if (!forceRefresh && !isStale && _stations.isNotEmpty) return;

    _stationsLoading = true;
    notifyListeners();
    try {
      final results = await Future.wait([
        apiService.fetchStations(),
        apiService.fetchPendingStations(),
        apiService.fetchBoundaries(),
        apiService.fetchAdminHierarchy(),
      ]);

      final apiStations = results[0] as List<KsdmaStation>;
      final pendingStations = results[1] as List<KsdmaStation>;
      final apiBoundaries = results[2] as List<Map<String, dynamic>>;
      final dynamicHierarchy = results[3] as Map<String, Map<String, List<String>>>;

      if (apiBoundaries.isNotEmpty) {
        _boundaries.clear();
        _boundaries.addAll(apiBoundaries);
      }

      if (dynamicHierarchy.isNotEmpty) {
        _adminHierarchy = dynamicHierarchy;
      }

      final Map<String, KsdmaStation> stationMap = {};
      for (var s in apiStations) {
        stationMap[s.stationId] = s;
      }
      for (var p in pendingStations) {
        if (!stationMap.containsKey(p.stationId)) {
          final ownerName = (p.ownerName == 'Volunteer Observer' || p.ownerName.isEmpty) ? currentUser.fullName : p.ownerName;
          final ownerCat = (p.ownerName == 'Volunteer Observer' || p.ownerName.isEmpty) ? currentUser.category : p.ownerCategory;
          stationMap[p.stationId] = KsdmaStation(
            stationId: p.stationId, ownerUserId: p.ownerUserId, ownerName: ownerName,
            ownerCategory: ownerCat, category: p.category, instrumentType: p.instrumentType,
            deviceMake: p.deviceMake, measurementLocation: p.measurementLocation,
            devicePhotoUrl: p.devicePhotoUrl, latitude: p.latitude, longitude: p.longitude,
            district: p.district, taluk: p.taluk, gramaPanchayat: p.gramaPanchayat,
            village: p.village, approvalStatus: p.approvalStatus,
            rejectionReason: p.rejectionReason, createdAt: p.createdAt,
          );
        }
      }
      // Apply local moderation overrides
      for (final id in _locallyRejectedIds) {
        if (stationMap.containsKey(id) && stationMap[id]!.approvalStatus != ApprovalStatus.rejected) {
          final s = stationMap[id]!;
          stationMap[id] = KsdmaStation(
            stationId: s.stationId, ownerUserId: s.ownerUserId, ownerName: s.ownerName,
            ownerCategory: s.ownerCategory, category: s.category, instrumentType: s.instrumentType,
            deviceMake: s.deviceMake, measurementLocation: s.measurementLocation, devicePhotoUrl: s.devicePhotoUrl,
            latitude: s.latitude, longitude: s.longitude, district: s.district, taluk: s.taluk,
            gramaPanchayat: s.gramaPanchayat, village: s.village,
            approvalStatus: ApprovalStatus.rejected, rejectionReason: s.rejectionReason, createdAt: s.createdAt,
          );
        }
      }
      for (final id in _locallyApprovedIds) {
        if (stationMap.containsKey(id) && stationMap[id]!.approvalStatus != ApprovalStatus.approved) {
          final s = stationMap[id]!;
          stationMap[id] = KsdmaStation(
            stationId: s.stationId, ownerUserId: s.ownerUserId, ownerName: s.ownerName,
            ownerCategory: s.ownerCategory, category: s.category, instrumentType: s.instrumentType,
            deviceMake: s.deviceMake, measurementLocation: s.measurementLocation, devicePhotoUrl: s.devicePhotoUrl,
            latitude: s.latitude, longitude: s.longitude, district: s.district, taluk: s.taluk,
            gramaPanchayat: s.gramaPanchayat, village: s.village,
            approvalStatus: ApprovalStatus.approved, rejectionReason: s.rejectionReason, createdAt: s.createdAt,
          );
        }
      }
      if (stationMap.isNotEmpty) {
        _stations.clear();
        _stations.addAll(stationMap.values);
      }
      _stationsFetchedAt = DateTime.now();
    } catch (e) {
      print('Stations Fetch Notice: $e');
    } finally {
      _stationsLoading = false;
      notifyListeners();
    }

    // Trigger AWS background telemetry enrichment once stations are populated
    _fetchAwsTelemetryInBackground();
  }

  bool _isEnrichingTelemetry = false;

  /// Background progressive enrichment for yesterday comparisons and telemetry
  Future<void> _fetchAwsTelemetryInBackground() async {
    if (_isEnrichingTelemetry) return;
    _isEnrichingTelemetry = true;
    try {
      List<String> awsDeviceIds = _stations
          .where((s) => s.category == StationCategory.aws || s.stationId.startsWith('WS_'))
          .map((s) => s.stationId)
          .toList();

      if (awsDeviceIds.isEmpty) {
        final wsSensors = await apiService.fetchWsNearestSensors();
        awsDeviceIds = wsSensors
            .map((d) => d['DeviceId']?.toString() ?? d['Annam_ID']?.toString() ?? '')
            .where((id) => id.isNotEmpty)
            .toList();
      }
      if (awsDeviceIds.isEmpty) return;

      final fullAwsObs = await apiService.fetchTodayAndYesterdayAwsObservations(awsDeviceIds);
      if (fullAwsObs.isNotEmpty) {
        final fullStationIdsToday = fullAwsObs.where((o) => DateUtils.isSameDay(o.observationDate, DateTime.now())).map((o) => o.stationId).toSet();
        if (fullStationIdsToday.isNotEmpty) {
          _observations.removeWhere((o) => fullStationIdsToday.contains(o.stationId) && o.source == 'WS_NEAREST_SENSORS_API');
        }
        _observations.addAll(fullAwsObs);
        notifyListeners();
      }
    } catch (e) {
      print('Background AWS telemetry notice: $e');
    } finally {
      _isEnrichingTelemetry = false;
    }
  }

  /// Called by Observation Entry, Dashboard charts, Admin data panels
  Future<void> fetchObservationsIfNeeded({bool forceRefresh = false}) async {
    if (_observationsLoading) return;
    final isStale = _observationsFetchedAt == null ||
        DateTime.now().difference(_observationsFetchedAt!) > _cacheValidity;
    if (!forceRefresh && !isStale && _observations.isNotEmpty) return;

    _observationsLoading = true;
    notifyListeners();
    try {
      final apiObs = await apiService.fetchObservations();
      if (apiObs.isNotEmpty) {
        _observations.clear();
        _observations.addAll(apiObs);
      }
      _observationsFetchedAt = DateTime.now();
    } catch (e) {
      print('Observations Fetch Notice: $e');
    } finally {
      _observationsLoading = false;
      notifyListeners();
    }

    // Trigger background telemetry enrichment without blocking initial dashboard load
    _fetchAwsTelemetryInBackground();
  }

  /// Called ONLY by Champions / Leaderboard view
  Future<void> fetchChampionsIfNeeded({bool forceRefresh = false}) async {
    if (_championsLoading) return;
    final isStale = _championsFetchedAt == null ||
        DateTime.now().difference(_championsFetchedAt!) > _cacheValidity;
    if (!forceRefresh && !isStale && _champions.isNotEmpty) return;

    _championsLoading = true;
    notifyListeners();
    try {
      final apiChampions = await apiService.fetchChampions();
      if (apiChampions.isNotEmpty) {
        _champions.clear();
        _champions.addAll(apiChampions);
      }
      _championsFetchedAt = DateTime.now();
    } catch (e) {
      print('Champions Fetch Notice: $e');
    } finally {
      _championsLoading = false;
      notifyListeners();
    }
  }

  /// Force-refresh ALL data (used by pull-to-refresh or after major actions)
  Future<void> refreshLiveData() async {
    await Future.wait([
      fetchStationsIfNeeded(forceRefresh: true),
      fetchObservationsIfNeeded(forceRefresh: true),
      fetchChampionsIfNeeded(forceRefresh: true),
    ]);
  }

  /// Legacy alias — used after station approval/rejection/registration
  Future<void> _loadLiveData() async {
    await fetchStationsIfNeeded(forceRefresh: true);
  }

  // Register & Login Real User via AWS RDS with JWT Token
  Future<Map<String, dynamic>> registerAndLoginUser({
    required String fullName,
    required String mobileNumber,
    required String email,
    required String password,
    UserRole role = UserRole.volunteer,
    required UserCategory category,
    String? otp,
  }) async {
    final result = await apiService.registerUser(
      fullName: fullName,
      mobileNumber: mobileNumber,
      email: email,
      password: password,
      role: role,
      category: category,
      otp: otp,
    );

    if (result['success'] == true && result['user'] != null) {
      final user = result['user'] as KsdmaUser;
      currentUser = user;
      isLoggedIn = true;
      if (!_champions.any((c) => c.userId == user.userId)) {
        _champions.add(user);
      }
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('ksdma_user_name', user.fullName);
        await prefs.setString('ksdma_user_category', user.category.name);
        await prefs.setString('ksdma_user_role', user.role.name);
        await prefs.setString('ksdma_user_id', user.userId);
        await prefs.setString('ksdma_user_email', user.email);
        await prefs.setString('ksdma_user_phone', user.mobileNumber);
        if (result['token'] != null) {
          await prefs.setString('ksdma_jwt_token', result['token'].toString());
        }
      } catch (_) {}
      notifyListeners();
      _loadLiveData();
      return {'success': true, 'user': user};
    }
    return {
      'success': false,
      'already_exists': result['already_exists'] == true,
      'message': result['message'] ?? 'Registration failed.'
    };
  }

  // Password Login with JWT Token Storage
  Future<Map<String, dynamic>> loginUserWithCredentials({
    required String identifier,
    required String password,
  }) async {
    final result = await apiService.loginUserWithCredentials(
      identifier: identifier,
      password: password,
    );
    if (result['success'] == true && result['user'] != null) {
      final user = result['user'] as KsdmaUser;
      currentUser = user;
      isLoggedIn = true;
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('ksdma_user_name', user.fullName);
        await prefs.setString('ksdma_user_category', user.category.name);
        await prefs.setString('ksdma_user_role', user.role.name);
        await prefs.setString('ksdma_user_id', user.userId);
        await prefs.setString('ksdma_user_email', user.email);
        await prefs.setString('ksdma_user_phone', user.mobileNumber);
        if (result['token'] != null) {
          await prefs.setString('ksdma_jwt_token', result['token'].toString());
        }
      } catch (_) {}
      notifyListeners();
      return {'success': true, 'user': user};
    }
    return {'success': false, 'message': result['message'] ?? 'Login failed. Invalid password.'};
  }

  Future<bool> loginUserWithPhone(String mobileNumber, {String password = ''}) async {
    final result = await loginUserWithCredentials(identifier: mobileNumber, password: password);
    return result['success'] == true;
  }

  /// Login Volunteer via Email OTP verification
  Future<Map<String, dynamic>> loginWithEmailOtp({
    required String email,
    required String otp,
  }) async {
    final result = await apiService.verifyLoginOtp(
      email: email,
      otp: otp,
    );
    if (result['success'] == true && result['user'] != null) {
      final user = result['user'] as KsdmaUser;
      currentUser = user;
      isLoggedIn = true;
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('ksdma_user_name', user.fullName);
        await prefs.setString('ksdma_user_category', user.category.name);
        await prefs.setString('ksdma_user_role', user.role.name);
        await prefs.setString('ksdma_user_id', user.userId);
        await prefs.setString('ksdma_user_email', user.email);
        await prefs.setString('ksdma_user_phone', user.mobileNumber);
        if (result['token'] != null) {
          await prefs.setString('ksdma_jwt_token', result['token'].toString());
        }
      } catch (_) {}
      notifyListeners();
      _loadLiveData();
      return {'success': true, 'user': user};
    }
    return {'success': false, 'message': result['message'] ?? 'Login failed. Invalid or expired OTP.'};
  }

  /// Officer / Admin login — strictly verifies DB credentials & password
  Future<String?> loginUserWithEmail(String email, String role, {String password = ''}) async {
    final cleanEmail = email.trim();
    if (cleanEmail.isEmpty) {
      return 'Email address is required.';
    }

    try {
      final result = await apiService.loginUserWithEmail(cleanEmail, role, password: password);
      if (result['success'] == true && result['user'] != null) {
        currentUser = result['user'] as KsdmaUser;
        isLoggedIn = true;
        try {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('ksdma_user_name', currentUser.fullName);
          await prefs.setString('ksdma_user_category', currentUser.category.name);
          await prefs.setString('ksdma_user_role', currentUser.role.name);
          await prefs.setString('ksdma_user_id', currentUser.userId);
          await prefs.setString('ksdma_user_email', currentUser.email);
          await prefs.setString('ksdma_user_phone', currentUser.mobileNumber);
          if (result['token'] != null) {
            await prefs.setString('ksdma_jwt_token', result['token'].toString());
          }
        } catch (_) {}
        notifyListeners();
        return null; // null = success
      }
      return result['message'] ?? 'Invalid officer/admin credentials. Please check your email & password.';
    } catch (e) {
      return 'Server unreachable. Please check your network connection.';
    }
  }

  void logout() async {
    isLoggedIn = false;
    _initDefaultUser();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('ksdma_user_name');
      await prefs.remove('ksdma_user_category');
      await prefs.remove('ksdma_user_role');
      await prefs.remove('ksdma_user_id');
      await prefs.remove('ksdma_user_email');
      await prefs.remove('ksdma_user_phone');
      await prefs.remove('ksdma_jwt_token');
    } catch (_) {}
    notifyListeners();
  }

  // Switch User Role & Persist to SharedPreferences
  void switchUserRole(UserCategory category, String name) async {
    UserRole role = UserRole.volunteer;
    if (category == UserCategory.adminHq || name.contains('Admin')) {
      role = UserRole.admin;
    } else if (category == UserCategory.districtOfficer || name.contains('Officer')) {
      role = UserRole.officer;
    }

    currentUser = KsdmaUser(
      userId: 'usr_active_${category.name}',
      fullName: name,
      mobileNumber: '',
      email: '${name.toLowerCase().replaceAll(" ", ".")}@ksdma.kerala.gov.in',
      role: role,
      category: category,
      district: '',
      taluk: '',
      gramaPanchayat: '',
      village: '',
      streakDays: 0,
      totalObservations: 0,
      badgeTier: 'BRONZE',
      avatarUrl: '',
    );
    isLoggedIn = true;

    // Save to SharedPreferences for page refresh persistence
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('ksdma_user_name', name);
      await prefs.setString('ksdma_user_category', category.name);
      await prefs.setString('ksdma_user_role', role.name);
      await prefs.setString('ksdma_user_id', currentUser.userId);
      await prefs.setString('ksdma_user_email', currentUser.email);
    } catch (e) {
      print('Notice saving session: $e');
    }

    notifyListeners();
  }

  // Clear Session on Logout
  void logoutUser() async {
    _initDefaultUser();
    isLoggedIn = false;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('ksdma_user_name');
      await prefs.remove('ksdma_user_category');
      await prefs.remove('ksdma_user_role');
      await prefs.remove('ksdma_user_id');
      await prefs.remove('ksdma_user_email');
      await prefs.remove('ksdma_jwt_token');
    } catch (_) {}
    notifyListeners();
  }

  // Station Moderation
  Future<void> approveStation(String stationId) async {
    // 1. Track locally so re-fetches don't revert the decision
    _locallyApprovedIds.add(stationId);
    _locallyRejectedIds.remove(stationId);

    // 2. Update local state immediately for instant UI feedback
    final idx = _stations.indexWhere((s) => s.stationId == stationId);
    if (idx != -1) {
      final old = _stations[idx];
      _stations[idx] = KsdmaStation(
        stationId: old.stationId,
        ownerUserId: old.ownerUserId,
        ownerName: old.ownerName,
        ownerCategory: old.ownerCategory,
        category: old.category,
        instrumentType: old.instrumentType,
        deviceMake: old.deviceMake,
        measurementLocation: old.measurementLocation,
        devicePhotoUrl: old.devicePhotoUrl,
        latitude: old.latitude,
        longitude: old.longitude,
        district: old.district,
        taluk: old.taluk,
        gramaPanchayat: old.gramaPanchayat,
        village: old.village,
        approvalStatus: ApprovalStatus.approved,
        createdAt: old.createdAt,
      );
      notifyListeners();
    }

    // 3. Persist to AWS RDS via Lambda API
    await apiService.approveStation(stationId);

    // 4. Refresh from DB (local override above ensures approved stays approved)
    _loadLiveData();
  }

  Future<void> rejectStationWithReason(String stationId, String reason) async {
    // 1. Track locally so re-fetches don't revert the decision
    _locallyRejectedIds.add(stationId);
    _locallyApprovedIds.remove(stationId);

    // 2. Update local state immediately for instant UI feedback
    final idx = _stations.indexWhere((s) => s.stationId == stationId);
    if (idx != -1) {
      final old = _stations[idx];
      _stations[idx] = KsdmaStation(
        stationId: old.stationId,
        ownerUserId: old.ownerUserId,
        ownerName: old.ownerName,
        ownerCategory: old.ownerCategory,
        category: old.category,
        instrumentType: old.instrumentType,
        deviceMake: old.deviceMake,
        measurementLocation: old.measurementLocation,
        devicePhotoUrl: old.devicePhotoUrl,
        latitude: old.latitude,
        longitude: old.longitude,
        district: old.district,
        taluk: old.taluk,
        gramaPanchayat: old.gramaPanchayat,
        village: old.village,
        approvalStatus: ApprovalStatus.rejected,
        rejectionReason: reason,
        createdAt: old.createdAt,
      );
      notifyListeners();
    }

    // 3. Persist to AWS RDS via Lambda API
    await apiService.rejectStation(stationId, reason: reason);

    // 4. Refresh from DB (local override above ensures rejected stays rejected)
    _loadLiveData();
  }

  // Observations Helpers
  int get uniqueStreakDays {
    if (_observations.isEmpty) return 0;
    return _observations
        .where((o) => !o.isRemoved)
        .map((o) => "${o.observationDate.year}-${o.observationDate.month}-${o.observationDate.day}")
        .toSet()
        .length;
  }

  bool _matchStationId(String a, String b) {
    if (a == b) return true;
    final cleanA = a.startsWith('WS_') ? a.substring(3) : a;
    final cleanB = b.startsWith('WS_') ? b.substring(3) : b;
    return cleanA == cleanB;
  }

  KsdmaStation? getStation(String stationId) {
    for (var s in _stations) {
      if (_matchStationId(s.stationId, stationId)) return s;
    }
    return null;
  }

  KsdmaObservation? getTodayObservation(String stationId) {
    final now = DateTime.now();
    final list = _observations.where((o) {
      if (!_matchStationId(o.stationId, stationId) || o.isRemoved) return false;
      final d = o.observationDate.toLocal();
      return d.year == now.year && d.month == now.month && d.day == now.day;
    }).toList();
    if (list.isNotEmpty) return list.last;
    return null;
  }

  /// Returns standard 24h rainfall (recorded at 08:30 AM IST daily)
  double? getStandard24hRainfall(String stationId) {
    final todayObs = getTodayObservation(stationId);
    if (todayObs?.rainfall830Mm != null) {
      return todayObs!.rainfall830Mm;
    }
    if (todayObs?.rainfallMm != null) {
      return todayObs!.rainfallMm;
    }
    final raw = getWsDeviceRaw(stationId);
    final rawVal = raw?['Rainfall_Cumulative_mm'] ?? raw?['Rainfall_Cumulative'] ?? raw?['Rainfall'] ?? raw?['rainfall'];
    return double.tryParse(rawVal?.toString() ?? '');
  }

  /// Returns live rainfall accumulated since today 08:30 AM
  double? getLiveRainfallSince830(String stationId) {
    final todayObs = getTodayObservation(stationId);
    if (todayObs?.rainfallSince830Mm != null) {
      return todayObs!.rainfallSince830Mm;
    }
    if (todayObs?.rainfallMm != null) {
      return todayObs!.rainfallMm;
    }
    final raw = getWsDeviceRaw(stationId);
    final rawVal = raw?['Rainfall'] ?? raw?['rainfall'];
    return double.tryParse(rawVal?.toString() ?? '');
  }

  KsdmaObservation? getTodayRemovedObservation(String stationId) {
    final now = DateTime.now();
    final list = _observations.where((o) {
      if (!_matchStationId(o.stationId, stationId) || !o.isRemoved) return false;
      final d = o.observationDate.toLocal();
      return d.year == now.year && d.month == now.month && d.day == now.day;
    }).toList();
    if (list.isNotEmpty) return list.last;
    return null;
  }

  KsdmaObservation? getLatestObservation(String stationId) {
    final list = _observations.where((o) => _matchStationId(o.stationId, stationId) && !o.isRemoved).toList();
    if (list.isEmpty) return null;
    return list.last;
  }

  Map<String, int> getVolunteerStats(KsdmaUser user) {
    final myStationIds = _stations
        .where((s) =>
            (user.userId.isNotEmpty && s.ownerUserId == user.userId) ||
            (user.mobileNumber.isNotEmpty &&
                (s.ownerUserId.contains(user.mobileNumber) ||
                    s.ownerUserId == 'usr_${user.mobileNumber}')) ||
            (user.fullName.isNotEmpty &&
                s.ownerName.toLowerCase().trim() == user.fullName.toLowerCase().trim()))
        .map((s) => s.stationId)
        .toSet();

    final userObs = _observations.where((o) =>
      !o.isRemoved &&
      (o.submittedByUserId == user.userId ||
       o.submittedByUserId == user.mobileNumber ||
       o.submittedByUserId == 'usr_${user.mobileNumber}' ||
       (user.userId.isNotEmpty && o.submittedByUserId.contains(user.userId)) ||
       (user.mobileNumber.isNotEmpty && o.submittedByUserId.contains(user.mobileNumber)) ||
       myStationIds.any((sid) => _matchStationId(sid, o.stationId)))
    ).toList();

    // Total Observations count (real-time from observations table)
    final int actualTotal = userObs.length > user.totalObservations ? userObs.length : user.totalObservations;

    // Get sorted unique local dates (YYYY-MM-DD)
    final List<DateTime> dateList = userObs
        .map((o) {
          final d = o.observationDate.toLocal();
          return DateTime(d.year, d.month, d.day);
        })
        .toSet()
        .toList()..sort((a, b) => a.compareTo(b));

    int currentStreak = 0;
    int calculatedMaxStreak = 0;

    if (dateList.isNotEmpty) {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final yesterday = today.subtract(const Duration(days: 1));

      // Calculate max streak historically across all consecutive day sequences
      int tempStreak = 1;
      calculatedMaxStreak = 1;
      for (int i = 1; i < dateList.length; i++) {
        if (dateList[i].difference(dateList[i - 1]).inDays == 1) {
          tempStreak++;
        } else if (dateList[i] != dateList[i - 1]) {
          tempStreak = 1;
        }
        if (tempStreak > calculatedMaxStreak) {
          calculatedMaxStreak = tempStreak;
        }
      }

      // Calculate active current streak (must include today or yesterday)
      final lastDate = dateList.last;
      if (lastDate == today || lastDate == yesterday) {
        currentStreak = 1;
        for (int i = dateList.length - 1; i > 0; i--) {
          if (dateList[i].difference(dateList[i - 1]).inDays == 1) {
            currentStreak++;
          } else {
            break;
          }
        }
      } else {
        currentStreak = 0; // Streak breaks if no submission today or yesterday
      }
    }

    final int displayStreak = currentStreak > user.streakDays ? currentStreak : user.streakDays;
    final int displayMaxStreak = calculatedMaxStreak > user.maxStreak
        ? calculatedMaxStreak
        : (user.maxStreak > 0 ? user.maxStreak : displayStreak);
    final int totalObservationDays = dateList.length > user.streakDays ? dateList.length : user.streakDays;

    return {
      'streak': displayStreak,
      'maxStreak': displayMaxStreak,
      'totalReadings': actualTotal,
      'todayReadings': user.todayReadings,
      'totalObservationDays': totalObservationDays,
    };
  }

  static const int certificateRequiredDays = 100;

  int getCumulativeObservationDays(KsdmaUser user) {
    return getVolunteerStats(user)['totalObservationDays'] ?? 0;
  }

  bool isCertificateEligible(KsdmaUser user) {
    return getCumulativeObservationDays(user) >= certificateRequiredDays;
  }

  List<KsdmaObservation> get todayObservations {
    final now = DateTime.now();
    return _observations.where((o) {
      if (o.isRemoved) return false;
      final d = o.observationDate.toLocal();
      return d.year == now.year && d.month == now.month && d.day == now.day;
    }).toList();
  }

  KsdmaObservation? getYesterdayObservation(String stationId) {
    final yest = DateTime.now().subtract(const Duration(days: 1));
    final list = _observations.where((o) =>
      _matchStationId(o.stationId, stationId) &&
      !o.isRemoved &&
      o.observationDate.year == yest.year &&
      o.observationDate.month == yest.month &&
      o.observationDate.day == yest.day
    ).toList();
    if (list.isNotEmpty) return list.last;
    return null;
  }

  void removeObservation(String observationId, String reason) {
    bool foundAny = false;
    for (int i = 0; i < _observations.length; i++) {
      final o = _observations[i];
      if (o.observationId == observationId || o.stationId == observationId) {
        _observations[i] = KsdmaObservation(
          observationId: o.observationId,
          stationId: o.stationId,
          submittedByUserId: o.submittedByUserId,
          observationDate: o.observationDate,
          observationTime: o.observationTime,
          submissionTimestamp: o.submissionTimestamp,
          rainfallMm: o.rainfallMm,
          maxTemperatureC: o.maxTemperatureC,
          minTemperatureC: o.minTemperatureC,
          riverWaterLevelM: o.riverWaterLevelM,
          humidityPercent: o.humidityPercent,
          source: o.source,
          isRemoved: true,
          removalReason: reason,
        );
        apiService.deleteObservation(o.observationId, reason);
        foundAny = true;
      }
    }
    if (foundAny) {
      notifyListeners();
    }
  }

  int bulkUploadObservations(List<Map<String, dynamic>> records) {
    int insertedCount = 0;
    final now = DateTime.now();
    for (var r in records) {
      _observations.add(KsdmaObservation(
        observationId: 'BULK-${now.millisecondsSinceEpoch}-${r['stationId']}',
        stationId: r['stationId'],
        submittedByUserId: 'ADMIN_BULK',
        observationDate: r['date'] ?? DateTime.now(),
        observationTime: const TimeOfDay(hour: 8, minute: 0),
        submissionTimestamp: now,
        source: 'CSV_BULK_UPLOAD',
        rainfallMm: r['rainfallMm'] != null ? (r['rainfallMm'] as num).toDouble() : null,
      ));
      insertedCount++;
    }
    apiService.bulkUploadObservations(records);
    notifyListeners();
    return insertedCount;
  }

  /// Bulk upload list of parsed KsdmaObservation records directly into state & AWS API database
  Future<int> addBulkObservations(List<KsdmaObservation> obsList) async {
    if (obsList.isEmpty) return 0;
    final fallbackUserId = currentUser.userId.isNotEmpty ? currentUser.userId : 'usr_admin_hq';

    final List<Map<String, dynamic>> recordsPayload = obsList.map((obs) {
      return {
        'observation_id': obs.observationId,
        'station_id': obs.stationId,
        'submitted_by_user_id': obs.submittedByUserId.isNotEmpty ? obs.submittedByUserId : fallbackUserId,
        'observation_date': "${obs.observationDate.year}-${obs.observationDate.month.toString().padLeft(2, '0')}-${obs.observationDate.day.toString().padLeft(2, '0')}",
        'observation_time': '${obs.observationTime.hour.toString().padLeft(2, '0')}:${obs.observationTime.minute.toString().padLeft(2, '0')}:00',
        'rainfall_mm': obs.rainfallMm,
        'max_temperature_c': obs.maxTemperatureC,
        'min_temperature_c': obs.minTemperatureC,
        'river_water_level_m': obs.riverWaterLevelM,
        'humidity_percent': obs.humidityPercent,
        'source': obs.source,
        'status': 'approved',
      };
    }).toList();

    // Send full array payload in single/batch API request to AWS Lambda (/api/observations/bulk)
    int apiCount = 0;
    const int bulkChunkSize = 300;
    for (int i = 0; i < recordsPayload.length; i += bulkChunkSize) {
      final chunkPayload = recordsPayload.skip(i).take(bulkChunkSize).toList();
      final count = await apiService.bulkUploadObservations(chunkPayload);
      if (count == 0) {
        // Atomic Failure Guard: If Lambda bulk endpoint returns 0/fails, stop immediately
        return 0;
      }
      apiCount += count;
    }

    if (apiCount > 0) {
      // Update local in-memory state so user sees imported data immediately
      for (var obs in obsList) {
        _observations.removeWhere((o) => o.observationId == obs.observationId);
        _observations.add(obs);
      }
      notifyListeners();
    }

    return apiCount;
  }

  // Submit or Edit Observation and sync to AWS RDS via API
  Future<void> submitObservation({
    required String stationId,
    double? rainfallMm,
    double? maxTempC,
    double? minTempC,
    double? riverLevelM,
    double? humidityPercent,
  }) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final userId = currentUser.userId.isEmpty ? 'usr_active_volunteer' : currentUser.userId;

    final existingIdx = _observations.indexWhere((o) {
      if (o.stationId != stationId || o.isRemoved) return false;
      final d = o.observationDate.toLocal();
      return d.year == today.year && d.month == today.month && d.day == today.day;
    });

    final isEdit = existingIdx != -1;
    final station = getStation(stationId) ?? (_stations.isNotEmpty ? _stations.first : null);
    if (station == null) {
      throw Exception('Station $stationId not found.');
    }

    // Enforce Time Window Restrictions for rainfall observation entry (8:00 AM - 9:00 AM IST)
    if (!isObservationWindowOpen(station.instrumentType, isEdit: isEdit)) {
      throw Exception(
        '⚠️ Observation Window Locked: Daily rainfall observation data can only be entered or edited between 8:00 AM and 9:00 AM IST.'
      );
    }

    KsdmaObservation targetObs;

    if (existingIdx != -1) {
      // EDIT existing observation for today: update in-place without duplicating
      final old = _observations[existingIdx];
      targetObs = KsdmaObservation(
        observationId: old.observationId,
        stationId: stationId,
        submittedByUserId: userId,
        observationDate: today,
        observationTime: TimeOfDay.now(),
        submissionTimestamp: now,
        rainfallMm: rainfallMm ?? old.rainfallMm,
        maxTemperatureC: maxTempC ?? old.maxTemperatureC,
        minTemperatureC: minTempC ?? old.minTemperatureC,
        riverWaterLevelM: riverLevelM ?? old.riverWaterLevelM,
        humidityPercent: humidityPercent ?? old.humidityPercent,
        isEdited: true,
      );
      _observations[existingIdx] = targetObs;
    } else {
      // BRAND NEW observation for today
      targetObs = KsdmaObservation(
        observationId: 'OBS-${now.millisecondsSinceEpoch}',
        stationId: stationId,
        submittedByUserId: userId,
        observationDate: today,
        observationTime: TimeOfDay.now(),
        submissionTimestamp: now,
        rainfallMm: rainfallMm,
        maxTemperatureC: maxTempC,
        minTemperatureC: minTempC,
        riverWaterLevelM: riverLevelM,
        humidityPercent: humidityPercent,
      );
      _observations.add(targetObs);
    }

    final myStnIds = _stations.where((s) => s.ownerUserId == userId || s.ownerUserId == currentUser.userId || s.ownerUserId == 'usr_active_volunteer').map((s) => s.stationId).toSet();

    final userObs = _observations.where((o) => !o.isRemoved && (o.submittedByUserId == userId || o.submittedByUserId == currentUser.userId || myStnIds.contains(o.stationId))).toList();
    final uniqueDates = userObs.map((o) => "${o.observationDate.year}-${o.observationDate.month}-${o.observationDate.day}").toSet();

    currentUser.streakDays = uniqueDates.length > 0 ? uniqueDates.length : 1;
    currentUser.totalObservations = userObs.length;

    notifyListeners();

    // Write to AWS RDS via Lambda REST API
    await apiService.submitObservation(targetObs);
  }

  // Register New Weather Station (Pushes Pending Status for Admin Approval)
  Future<void> registerStation(KsdmaStation station) async {
    final pendingStation = KsdmaStation(
      stationId: station.stationId,
      ownerUserId: currentUser.userId.isEmpty ? 'usr_active_volunteer' : currentUser.userId,
      ownerName: currentUser.fullName,
      ownerCategory: currentUser.category,
      category: station.category,
      instrumentType: station.instrumentType,
      deviceMake: station.deviceMake,
      measurementLocation: station.measurementLocation,
      devicePhotoUrl: station.devicePhotoUrl,
      latitude: station.latitude,
      longitude: station.longitude,
      district: station.district,
      taluk: station.taluk,
      gramaPanchayat: station.gramaPanchayat,
      village: station.village,
      approvalStatus: ApprovalStatus.pending,
      createdAt: DateTime.now(),
    );

    _stations.removeWhere((s) => s.stationId == pendingStation.stationId);
    _stations.add(pendingStation);
    notifyListeners();

    // Write to AWS RDS via Lambda REST API
    await apiService.registerStation(pendingStation);
    _loadLiveData();
  }

  bool isObservationWindowOpen(InstrumentType instrumentType, {bool isEdit = false}) {
    // Only rainfall observations are restricted to the 8:00 AM - 9:00 AM IST window.
    // All other observation types have no time restrictions on data entry.
    if (instrumentType != InstrumentType.rainGauge) {
      return true;
    }

    final now = TimeOfDay.now();
    return now.hour >= 8 && now.hour < 9;
  }

  bool isRainfallEditWindowOpen() {
    return isObservationWindowOpen(InstrumentType.rainGauge);
  }

  double getCumulativeRainfall(String stationId, int days) {
    final now = DateTime.now();
    final todayMidnight = DateTime(now.year, now.month, now.day);
    final cutoff = todayMidnight.subtract(Duration(days: days - 1));
    double sum = 0.0;
    for (var o in _observations) {
      final obsLocal = o.observationDate.toLocal();
      final obsDate = DateTime(obsLocal.year, obsLocal.month, obsLocal.day);
      if (o.stationId == stationId && !o.isRemoved && !obsDate.isBefore(cutoff) && o.rainfallMm != null) {
        sum += o.rainfallMm!;
      }
    }
    return sum;
  }

  @override
  void dispose() {
    _autoRefreshTimer?.cancel();
    super.dispose();
  }
}
