import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:untitled12/core/network/api_helper.dart';
import 'package:untitled12/core/network/end_points.dart';
import 'package:untitled12/core/network/error_model.dart';
import 'package:untitled12/features/home/data/model/delete_response.dart';
import 'package:untitled12/features/home/data/model/get_task_response.dart';
import 'package:untitled12/features/home/data/model/new_task_response_model.dart';
import 'package:untitled12/features/home/data/model/update_task.dart';

class TaskRepo {

  Future<Either<ErrorModel, String>> newTask({
    required String title,
    required String description,

  }) async {
    try {
      var response = await ApiHelper.dio.post(
        EndPoints.newTask,
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
          },
        ),
        data: FormData.fromMap({
          'title': title,
          'description': description,

        }),
      );

      var mapResponse = response.data as Map<String, dynamic>;
      NewTaskResponse newTaskResponse =
      NewTaskResponse.fromJson(mapResponse);

      return right(newTaskResponse.message!);
    } catch (e) {
      return left(ErrorModel.detect(e));
    }
  }

  Future<Either<ErrorModel, GetMyTasksResponse>> myTasks() async {
    try {
      var response = await ApiHelper.dio.get(
        EndPoints.myTasks,
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
          },
        ),
      );

      var mapResponse = response.data as Map<String, dynamic>;
      print(mapResponse);

      GetMyTasksResponse myTasksResponse =
      GetMyTasksResponse.fromJson(mapResponse);
      print(myTasksResponse.tasks?.length);

      return right(myTasksResponse);
    } catch (e) {
      return left(ErrorModel.detect(e));
    }
  }

  Future<Either<ErrorModel, String>> updateTasks({
    required int id,
    required String title,
    required String description,

  }) async {
    try {
      var response = await ApiHelper.dio.put(
        EndPoints.update(id),
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
          },
        ),
        data: FormData.fromMap({
          'title': title,
          'description': description,
        }),
      );

      var mapResponse = response.data as Map<String, dynamic>;

      UpdateTaskResponse updateTaskResponse =
      UpdateTaskResponse.fromJson(mapResponse);

      return right(updateTaskResponse.message!);
    } catch (e) {
      return left(ErrorModel.detect(e));
    }
  }

  Future<Either<ErrorModel, String>> deleteTasks({
    required int id,
  }) async {
    try {
      var response = await ApiHelper.dio.delete(
        EndPoints.update(id),
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
          },
        ),
      );

      var mapResponse = response.data as Map<String, dynamic>;

      DeleteTaskResponse deleteTaskResponse =
      DeleteTaskResponse.fromJson(mapResponse);

      return right(deleteTaskResponse.message!);
    } catch (e) {
      return left(ErrorModel.detect(e));
    }
  }
}