import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/end_points.dart';
import '../../../../core/network/error_model.dart';
import '../model/change_password_response.dart';
import '../model/update_profile_response.dart';

class ProfileRepo {
  Future<Either<ErrorModel, String>> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      var result = await ApiHelper.dio.post(
        EndPoints.changePassword,
        data: FormData.fromMap({
          'current_password': currentPassword,
          'new_password': newPassword,
          'new_password_confirm': confirmPassword,
        }),
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
          },
        ),
      );


      var jsonResponse = result.data as Map<String, dynamic>;
      ChangePasswordResponse changePasswordResponse =
      ChangePasswordResponse.fromJson(jsonResponse);

      return right(changePasswordResponse.message!);
    } catch (e) {
      return left(ErrorModel.detect(e));
    }
  }


  Future<Either<ErrorModel, String>> updateProfile({
    required String username,
  }) async {
    try {
      var result = await ApiHelper.dio.put(
        EndPoints.updateProfile,
        data: FormData.fromMap({
          'username': username,
        }),
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
          },
        ),
      );

      var jsonResponse = result.data as Map<String, dynamic>;
      UpdateProfileResponse updateProfileResponse = UpdateProfileResponse
          .fromJson(jsonResponse);

      return right(updateProfileResponse.message!);
    } catch (e) {
      return left(ErrorModel.detect(e));
    }
  }
}


