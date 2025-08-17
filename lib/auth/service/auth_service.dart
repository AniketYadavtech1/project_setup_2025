import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

import '../../../utils/constant.dart';
import '../../api/dio_client.dart';
import '../../api/dio_exceptions.dart';
import '../../api/service_locator.dart';
import '../../utils/toast.dart';
import '../model/auth_model.dart';
import '../model/city_model.dart';
import '../model/location_model.dart';
import '../model/login_model.dart';
import '../model/service_model.dart';
import '../model/state_model.dart';
import '../model/term_conditionInfo.dart';
import '../model/verifyotp.dart';

class AuthService {
  final dio = getIt.get<DioClient>();

  Future<AuthModel?> fetchAuth() async {
    try {
      final resp = await dio.get(Endpoints.fetchAuth);
      if (resp?.statusCode == 200) {
        return AuthModel.fromJson(resp?.data);
      }
    } on DioException catch (e) {
      final errorMessage = DioExceptions.fromDioError(e).toString();
      throw errorMessage;
    }
    return null;
  }

  Future<LoginModel?> sendOtp({String? phone}) async {
    try {
      final resp = await dio.post(Endpoints.sendOtp, data: {"phone": phone});
      if (resp.statusCode == 200) {
        return LoginModel.fromJson(resp.data);
      }
    } on DioException catch (e) {
      final errorMessage = DioExceptions.fromDioError(e).toString();
      throw errorMessage;
    }
    return null;
  }

  Future<VerifyOtpModel?> verifyOtp({String? phone, String? otp}) async {
    try {
      final resp = await dio.post(Endpoints.verifyOtp, data: {"phone": phone, "otp": otp});
      if (resp.statusCode == 200) {
        return VerifyOtpModel.fromJson(resp.data);
      }
    } on DioException catch (e) {
      final errorMessage = DioExceptions.fromDioError(e).toString();
      throw errorMessage;
    }
    return null;
  }

  Future<bool?> signUp({
    String? shop_name,
    String? sel_name,
    String? address,
    String? phone,
    String? landmark,
    String? pincode,
    String? city,
    String? district,
    String? state,
    String? delivery_range,
    String? email,
    String? short_descript,
    String? service_id,
    String? service_name,
    String? password,
    double? lat,
    double? lng,
    File? sel_image,
    File? shop_image,
    File? aadar_doc,
    File? pan_doc,
  }) async {
    final request = FormData.fromMap({
      "shop_name": shop_name,
      "sel_name": sel_name,
      "address": address,
      "phone": phone,
      "landmark": landmark,
      "pincode": pincode,
      "city": city,
      "district": district,
      "state": state,
      "delivery_range": delivery_range,
      "email": email,
      "short_descript": short_descript,
      "service_id": service_id,
      "service_name": service_name,
      "password": password,
      "latitude": lat,
      "longitude": lng,
      "sel_image":
          await MultipartFile.fromFile(sel_image?.path ?? "", filename: sel_image?.path.split("/").toList().last),
      "shop_image":
          await MultipartFile.fromFile(shop_image?.path ?? "", filename: shop_image?.path.split("/").toList().last),
      "aadar_doc":
          await MultipartFile.fromFile(aadar_doc?.path ?? "", filename: aadar_doc?.path.split("/").toList().last),
      "pan_doc": await MultipartFile.fromFile(pan_doc?.path ?? "", filename: pan_doc?.path.split("/").toList().last),
    });
    try {
      final resp = await dio.post(Endpoints.signup, data: request);
      if (resp.statusCode == 200) {
        if (resp.data["status"] == "success") {
          AppUtils.show(resp.data["message"]);
          return true;
        } else {
          AppUtils.show(resp.data["message"]);
          return false;
        }
      } else {
        AppUtils.show(resp.data["message"]);
        return false;
      }
    } on DioException catch (e) {
      final errorMessage = DioExceptions.fromDioError(e).toString();
      throw errorMessage;
    }
  }

  Future<ServiceModel?> getServices() async {
    try {
      final resp = await dio.get(Endpoints.getService);
      if (resp?.statusCode == 200) {
        return ServiceModel.fromJson(resp?.data);
      }
    } on DioException catch (e) {
      final errorMessage = DioExceptions.fromDioError(e).toString();
      throw errorMessage;
    }
    return null;
  }

  Future<StateModel?> getState() async {
    try {
      final resp = await dio.get(Endpoints.getState);
      if (resp?.statusCode == 200) {
        return StateModel.fromJson(resp?.data);
      }
    } on DioException catch (e) {
      final errorMessage = DioExceptions.fromDioError(e).toString();
      throw errorMessage;
    }
    return null;
  }

  Future<CityModel?> getCity({String? id}) async {
    try {
      final resp = await dio.post(Endpoints.getCity, data: {"state_id": id});
      if (resp.statusCode == 200) {
        return CityModel.fromJson(resp.data);
      }
    } on DioException catch (e) {
      final errorMessage = DioExceptions.fromDioError(e).toString();
      throw errorMessage;
    }
    return null;
  }

  Future<LocationModel?> popularPlaces(String query) async {
    try {
      String apiKey = "AIzaSyA3B1yiLS5q2FLs44ddFa2NzMpu0MtD6_o";
      String baseURL = 'https://maps.googleapis.com/maps/api/place/textsearch/json';
      Map<String, dynamic> params = {"query": query, "key": apiKey, "location": "", "radius": "1000"};
      final Response? response = await dio.get(baseURL, queryParameters: jsonDecode(jsonEncode(params)));
      if (response?.statusCode == 200) {
        final list = LocationModel.fromJson(response?.data);
        return list;
      }
    } catch (e) {
      rethrow;
    }
    return null;
  }

  Future<TermInfoModel?> termCondition() async {
    try {
      final resp = await dio.get(Endpoints.termCondition, queryParameters: {"user_type": "seller"});
      if (resp?.statusCode == 200) {
        return TermInfoModel.fromJson(resp?.data);
      }
    } on DioException catch (e) {
      final errorMessage = DioExceptions.fromDioError(e).toString();
      throw errorMessage;
    }
    return null;
  }
}
