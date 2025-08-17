import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:image_picker/image_picker.dart';

import '../../utils/local_storage.dart';
import '../../utils/toast.dart';
import '../model/city_model.dart';
import '../model/location_model.dart';
import '../model/service_model.dart';
import '../model/state_model.dart';
import '../model/term_conditionInfo.dart';
import '../service/auth_service.dart';

class AuthProvider with ChangeNotifier {
  int myCurrentIndex = 0;

  onTabChange(int index) {
    myCurrentIndex = index;
    notifyListeners();
  }

  changePage(int index) {
    if (index != myCurrentIndex) myCurrentIndex = index;
    notifyListeners();
  }

  List pages = [
    // SellerHomeView(),
    // OrderView(),
    // AllServicesView(),
    // WalletScreen(),
  ];

  bool loading = false;
  final authService = AuthService();
  Future<void> fetchAuth() async {
    loading = true;
    notifyListeners();
    try {
      final resp = await authService.fetchAuth();
      if (resp != null) {
        if (resp.apiAuth?.isNotEmpty ?? false) {
          await LocalStorage.saveUsername(resp.apiAuth?[0].username ?? "");
          await LocalStorage.savePassword(resp.apiAuth?[0].password ?? "");
        }
      } else {
        AppUtils.show(resp?.message ?? "");
      }
      loading = false;
      notifyListeners();
    } catch (e) {
      loading = false;
      notifyListeners();
    }
  }

  bool loadLogin = false;
  Future<bool> sendOtp(String? phone) async {
    loadLogin = true;
    notifyListeners();
    try {
      final resp = await authService.sendOtp(phone: phone ?? "");
      if (resp != null && resp.status == "success") {
        if (resp.data != null) {
          loadLogin = false;
          AppUtils.show(resp.message ?? "");
          notifyListeners();
          return true;
        }
      } else {
        AppUtils.show(resp?.message ?? "");
        loadLogin = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      loadLogin = false;
      notifyListeners();
      return false;
    }
    return false;
  }

  bool loadVerifyOtp = false;

  verifyOtp({String? phone, String? otp}) async {
    try {
      loadVerifyOtp = true;
      notifyListeners();
      final resp = await authService.verifyOtp(phone: phone, otp: otp);
      if (resp != null && resp.status == "success") {
        AppUtils.show(resp.message ?? "");
        // await LocalStorage.saveUserID(resp.data?.sellerId ?? "");
        loadVerifyOtp = false;
        notifyListeners();
        return true;
      } else {
        AppUtils.show(resp?.message ?? "");
        loadVerifyOtp = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      loadVerifyOtp = false;
      notifyListeners();
      return false;
    }
  }

  int currentStep = 0;
  bool validateStep1() {
    if (shopNameCon.text.isEmpty ||
        sellerNameCon.text.isEmpty ||
        phoneCon.text.isEmpty ||
        emailController.text.isEmpty ||
        addressCon.text.isEmpty ||
        landmarkCon.text.isEmpty ||
        selectedRang == null ||
        disCon.text.isEmpty ||
        selectedService == null) {
      AppUtils.show("Please fill all required fields");
      return false;
    }
    return true;
  }

  bool validateStep2() {
    if (sellerImage == null || shopImage == null || aadharImage == null || panImage == null) {
      AppUtils.show("Please select all required images");
      return false;
    }
    return true;
  }

  Future<void> handleNextOrSubmit(BuildContext context, GlobalKey<FormState> formKey) async {
    if (currentStep == 0) {
      // Validate form using formKey
      if (formKey.currentState?.validate() ?? false) {
        currentStep = 1;
        notifyListeners();
      }
    } else if (currentStep == 1) {
      if (validateStep2()) {
        final success = await signup();
        if (success) {
          AppUtils.show("Signup successful");
          Navigator.pop(context); // or navigate to home screen
        }
      }
    }
  }

  ///
  final shopNameCon = TextEditingController();
  final sellerNameCon = TextEditingController();
  final addressCon = TextEditingController();
  final phoneCon = TextEditingController();
  final landmarkCon = TextEditingController();
  final disCon = TextEditingController();
  final emailController = TextEditingController();

  final stateCon = TextEditingController();
  final cityCon = TextEditingController();
  final districtCon = TextEditingController();
  final pinCodeCon = TextEditingController();

  int? selectedRang;
  File? sellerImage;
  File? shopImage;
  File? aadharImage;
  File? panImage;

  changeRang(int? range) {
    selectedRang = range;
    notifyListeners();
  }

  chooseImage(String type) async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      final file = File(image.path);
      final fileSize = await file.length();
      if (fileSize < 2 * 1024 * 1024) {
        if (type == "seller") {
          sellerImage = File(image.path);
        } else if (type == "shop") {
          shopImage = File(image.path);
        } else if (type == "pan") {
          panImage = File(image.path);
        } else {
          aadharImage = File(image.path);
        }
      } else {
        AppUtils.show("Please select image size lower then 2MB");
      }
    }
    notifyListeners();
  }

  bool loadSignup = false;
  Future<bool> signup() async {
    loadSignup = true;
    notifyListeners();
    try {
      final resp = await authService.signUp(
          email: emailController.text,
          phone: phoneCon.text,
          address: addressCon.text,
          city: cityCon.text,
          delivery_range: selectedRang.toString(),
          district: districtCon.text,
          landmark: landmarkCon.text,
          pincode: pinCodeCon.text,
          sel_name: sellerNameCon.text,
          shop_name: shopNameCon.text,
          short_descript: disCon.text,
          state: stateCon.text,
          sel_image: sellerImage,
          pan_doc: panImage,
          aadar_doc: aadharImage,
          shop_image: shopImage,
          service_id: selectedService?.serviceId ?? "",
          service_name: selectedService?.serviceName ?? "",
          lat: lat,
          lng: lng);
      if (resp ?? false) {
        loadSignup = false;
        notifyListeners();
        return true;
      } else {
        loadSignup = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      loadSignup = false;
      notifyListeners();
      return false;
    }
  }

  onServiceChange(ServiceListModel? value) {
    selectedService = value;
    notifyListeners();
  }

  List<ServiceListModel> serviceList = [];
  List<StateList> stateList = [];
  StateList? selectedState;
  List<CityList> cityList = [];
  CityList? selectedCity;
  ServiceListModel? selectedService;
  getServices() async {
    try {
      final resp = await authService.getServices();
      if (resp != null) {
        final data = resp.data;
        if (data != null) {
          serviceList = data.list ?? [];
        }
      }
      notifyListeners();
    } catch (e) {
      notifyListeners();
    }
  }

  List<ResultModel> locationList = [];
  void getPlaces(String val) async {
    try {
      final resp = await authService.popularPlaces(val);
      if (resp != null && resp.status?.toLowerCase() == "ok") {
        locationList = resp.results ?? [];
      } else {
        locationList = [];
      }
      notifyListeners();
    } catch (e) {
      locationList = [];
      notifyListeners();
    }
  }

  double? lat, lng;

  onAddressSelect(ResultModel option) async {
    List<Placemark> place =
        await placemarkFromCoordinates(option.geometry?.location?.lat ?? 0.0, option.geometry?.location?.lng ?? 0.0);
    lat = option.geometry?.location?.lat ?? 0.0;
    lng = option.geometry?.location?.lng ?? 0.0;
    if (place.isNotEmpty) {
      final resp = place[0];
      addressCon.text = option.formattedAddress ?? "";
      stateCon.text = resp.administrativeArea ?? "";
      cityCon.text = resp.locality ?? "";
      districtCon.text = resp.subAdministrativeArea ?? "-";
      if (RegExp(r'\b\d{6}\b').hasMatch(option.formattedAddress ?? "")) {
        final match = RegExp(r'\b\d{6}\b').firstMatch(option.formattedAddress ?? "");
        pinCodeCon.text = match?.group(0) ?? "";
      } else {
        pinCodeCon.text = resp.postalCode ?? "";
      }
    }
  }

  bool isSelect = false;
  onSelect(bool? value) {
    isSelect = !isSelect;
    notifyListeners();
  }

  TermInfoModel? termInfoModel;
  Future<bool> termCondition() async {
    try {
      final resp = await authService.termCondition();
      if (resp != 200) {
        termInfoModel = resp;
        notifyListeners();
        return true;
      } else {
        AppUtils.show(resp?.message ?? "Failed");
        notifyListeners();
        return false;
      }
    } catch (e) {
      notifyListeners();
      return false;
    }
  }

  int seconds = 60;
  Timer? _timer;

  void startTimer() {
    _timer?.cancel();
    seconds = 60;
    notifyListeners();

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (seconds > 0) {
        seconds--;
        notifyListeners();
      } else {
        timer.cancel();
        notifyListeners();
      }
    });
  }
}
