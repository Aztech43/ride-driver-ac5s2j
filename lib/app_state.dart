import 'package:flutter/material.dart';
import 'flutter_flow/request_manager.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance._storeManager.clear();
    _instance._testManager.clear();
    _instance = FFAppState._internal();
  }

  @override
  void dispose() {
    _storeManager.clear();
    _testManager.clear();
    super.dispose();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _activeStatus = prefs.getBool('ff_activeStatus') ?? _activeStatus;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _isFindingRide = false;
  bool get isFindingRide => _isFindingRide;
  set isFindingRide(bool value) {
    _isFindingRide = value;
    notifyListeners();
  }

  String _routeDistance = '';
  String get routeDistance => _routeDistance;
  set routeDistance(String value) {
    _routeDistance = value;
    notifyListeners();
  }

  String _routeDuration = '';
  String get routeDuration => _routeDuration;
  set routeDuration(String value) {
    _routeDuration = value;
    notifyListeners();
  }

  bool _activeStatus = false;
  bool get activeStatus => _activeStatus;
  set activeStatus(bool value) {
    _activeStatus = value;
    prefs.setBool('ff_activeStatus', value);
    notifyListeners();
  }

  LatLng? _defaultLocation = const LatLng(23.579064, 58.31021);
  LatLng? get defaultLocation => _defaultLocation;
  set defaultLocation(LatLng? value) {
    _defaultLocation = value;
    notifyListeners();
  }

  // Transient signup credentials — held in memory only, never persisted or serialized into URLs
  String? _pendingSignupEmail;
  String? get pendingSignupEmail => _pendingSignupEmail;
  set pendingSignupEmail(String? value) {
    _pendingSignupEmail = value;
  }

  String? _pendingSignupPassword;
  String? get pendingSignupPassword => _pendingSignupPassword;
  set pendingSignupPassword(String? value) {
    _pendingSignupPassword = value;
  }

  void clearPendingSignupCredentials() {
    _pendingSignupEmail = null;
    _pendingSignupPassword = null;
    clearDriverSignupDraft();
  }

  // --- In-memory driver signup draft (survives ProfileCreate <-> DocUpload <-> VehicleAdd) ---
  String? _signupDraftDisplayName;
  String? _signupDraftDisplayPhoto;
  String? _signupDraftIdCard;
  String? _signupDraftLicense;
  /// Insurance **card document** upload URL (not the policy number text).
  String? _signupDraftInsuranceId;
  String? _signupDraftVehicleReg;
  String? _signupDraftVehiclePhoto;
  String? _signupDraftPlateNo;
  String? _signupDraftVehicleSize;
  String? _signupDraftVehicleType;
  String? _signupDraftMakeModel;
  String? _signupDraftVehicleYear;
  String? _signupDraftInsuranceProvider;
  String? _signupDraftInsurancePolicy;
  String? _signupDraftInsuranceExpiry;
  String? _signupDraftPreferredDelivery;

  String? get signupDraftDisplayName => _signupDraftDisplayName;
  String? get signupDraftDisplayPhoto => _signupDraftDisplayPhoto;
  String? get signupDraftIdCard => _signupDraftIdCard;
  String? get signupDraftLicense => _signupDraftLicense;
  String? get signupDraftInsuranceId => _signupDraftInsuranceId;
  String? get signupDraftVehicleReg => _signupDraftVehicleReg;
  String? get signupDraftVehiclePhoto => _signupDraftVehiclePhoto;
  String? get signupDraftPlateNo => _signupDraftPlateNo;
  String? get signupDraftVehicleSize => _signupDraftVehicleSize;
  String? get signupDraftVehicleType => _signupDraftVehicleType;
  String? get signupDraftMakeModel => _signupDraftMakeModel;
  String? get signupDraftVehicleYear => _signupDraftVehicleYear;
  String? get signupDraftInsuranceProvider => _signupDraftInsuranceProvider;
  String? get signupDraftInsurancePolicy => _signupDraftInsurancePolicy;
  String? get signupDraftInsuranceExpiry => _signupDraftInsuranceExpiry;
  String? get signupDraftPreferredDelivery => _signupDraftPreferredDelivery;

  static bool _draftNonEmpty(String? s) => s != null && s.trim().isNotEmpty;

  /// Merges only non-empty values so later steps do not wipe earlier data.
  ///
  /// [insuranceId] is the **insurance card document** URL from doc upload, not
  /// the policy number (see [insurancePolicy]).
  void mergeDriverSignupDraft({
    String? displayName,
    String? displayPhoto,
    String? idcard,
    String? license,
    String? insuranceId,
    String? vehicleReg,
    String? vehiclePhoto,
    String? plateNo,
    String? vehicleSize,
    String? vehicleType,
    String? makeModel,
    String? vehicleYear,
    String? insuranceProvider,
    String? insurancePolicy,
    String? insuranceExpiry,
    String? preferredDelivery,
  }) {
    if (_draftNonEmpty(displayName)) {
      _signupDraftDisplayName = displayName!.trim();
    }
    if (_draftNonEmpty(displayPhoto)) {
      _signupDraftDisplayPhoto = displayPhoto!.trim();
    }
    if (_draftNonEmpty(idcard)) {
      _signupDraftIdCard = idcard!.trim();
    }
    if (_draftNonEmpty(license)) {
      _signupDraftLicense = license!.trim();
    }
    if (_draftNonEmpty(insuranceId)) {
      _signupDraftInsuranceId = insuranceId!.trim();
    }
    if (_draftNonEmpty(vehicleReg)) {
      _signupDraftVehicleReg = vehicleReg!.trim();
    }
    if (_draftNonEmpty(vehiclePhoto)) {
      _signupDraftVehiclePhoto = vehiclePhoto!.trim();
    }
    if (_draftNonEmpty(plateNo)) {
      _signupDraftPlateNo = plateNo!.trim();
    }
    if (_draftNonEmpty(vehicleSize)) {
      _signupDraftVehicleSize = vehicleSize!.trim();
    }
    if (_draftNonEmpty(vehicleType)) {
      _signupDraftVehicleType = vehicleType!.trim();
    }
    if (_draftNonEmpty(makeModel)) {
      _signupDraftMakeModel = makeModel!.trim();
    }
    if (_draftNonEmpty(vehicleYear)) {
      _signupDraftVehicleYear = vehicleYear!.trim();
    }
    if (_draftNonEmpty(insuranceProvider)) {
      _signupDraftInsuranceProvider = insuranceProvider!.trim();
    }
    if (_draftNonEmpty(insurancePolicy)) {
      _signupDraftInsurancePolicy = insurancePolicy!.trim();
    }
    if (_draftNonEmpty(insuranceExpiry)) {
      _signupDraftInsuranceExpiry = insuranceExpiry!.trim();
    }
    if (_draftNonEmpty(preferredDelivery)) {
      _signupDraftPreferredDelivery = preferredDelivery!.trim();
    }
    notifyListeners();
  }

  void clearDriverSignupDraft() {
    _signupDraftDisplayName = null;
    _signupDraftDisplayPhoto = null;
    _signupDraftIdCard = null;
    _signupDraftLicense = null;
    _signupDraftInsuranceId = null;
    _signupDraftVehicleReg = null;
    _signupDraftVehiclePhoto = null;
    _signupDraftPlateNo = null;
    _signupDraftVehicleSize = null;
    _signupDraftVehicleType = null;
    _signupDraftMakeModel = null;
    _signupDraftVehicleYear = null;
    _signupDraftInsuranceProvider = null;
    _signupDraftInsurancePolicy = null;
    _signupDraftInsuranceExpiry = null;
    _signupDraftPreferredDelivery = null;
    notifyListeners();
  }

  /// After [mergeDriverSignupDraft] from route params + profile form.
  bool hasCompleteDriverSignupDraft() {
    return _draftNonEmpty(_signupDraftIdCard) &&
        _draftNonEmpty(_signupDraftLicense) &&
        _draftNonEmpty(_signupDraftVehicleReg) &&
        _draftNonEmpty(_signupDraftInsuranceId) &&
        _draftNonEmpty(_signupDraftVehiclePhoto) &&
        _draftNonEmpty(_signupDraftPlateNo) &&
        _draftNonEmpty(_signupDraftVehicleSize) &&
        _draftNonEmpty(_signupDraftVehicleType) &&
        _draftNonEmpty(_signupDraftDisplayName) &&
        _draftNonEmpty(_signupDraftPreferredDelivery) &&
        _draftNonEmpty(_signupDraftInsuranceProvider) &&
        _draftNonEmpty(_signupDraftInsurancePolicy) &&
        _draftNonEmpty(_signupDraftInsuranceExpiry);
  }

  final _storeManager = StreamRequestManager<List<OrdersRecord>>();
  Stream<List<OrdersRecord>> store({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<OrdersRecord>> Function() requestFn,
  }) =>
      _storeManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearStoreCache() => _storeManager.clear();
  void clearStoreCacheKey(String? uniqueKey) =>
      _storeManager.clearRequest(uniqueKey);

  final _testManager = StreamRequestManager<List<DriverDataRecord>>();
  Stream<List<DriverDataRecord>> test({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<DriverDataRecord>> Function() requestFn,
  }) =>
      _testManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearTestCache() => _testManager.clear();
  void clearTestCacheKey(String? uniqueKey) =>
      _testManager.clearRequest(uniqueKey);
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
