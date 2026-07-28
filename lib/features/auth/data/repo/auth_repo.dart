import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/end_points.dart';
import '../../../../core/network/error_model.dart';
import '../model/login_response.dart';
import '../model/register_response.dart';

class AuthRepo {

  Future<Either<ErrorModel, User>> login({
    required String username,
    required String password,
  }) async
  {
    try {
      var response = await ApiHelper.dio.post(

        EndPoints.login,
        data: FormData.fromMap({'username': username, 'password': password}),
      );

      var mapResponse = response.data as Map<String, dynamic>;
      LoginResponse loginResponse = LoginResponse.fromJson(mapResponse);
      accessToken = loginResponse.accessToken;
      refreshToken = loginResponse.refreshToken;
      currentUsername = loginResponse.user?.username;
      print(mapResponse.toString());
      return right(loginResponse.user!);
    } catch (e) {
      print(e.toString());
      return left(ErrorModel.detect(e));
    }
  }

  Future<Either<ErrorModel, String>> register({
    required String username,
    required String password, required String confirmPassword,

    String? image,
  }) async
  {
    try {
      var result = await ApiHelper.dio.post(
          EndPoints.register,
          data: FormData.fromMap({
            'username': username,
            'password': password,
            'confirmPassword': confirmPassword,
            if(image != null)
            'image':await MultipartFile.fromFile(image)
          })
      );
      var jsonResponse = result.data as Map<String, dynamic>;
      var response = RegisterResponse.fromJson(jsonResponse);
      return right(response.message!);
    } catch (e) {
      return left(ErrorModel.detect(e));
    }
  }
}