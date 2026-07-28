import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/repo_task.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitState());

  TaskRepo repo = TaskRepo();

  Future<void> getTasks() async {
    emit(HomeLoadingState());

    var result = await repo.myTasks();

    result.fold(
          (error) {
        emit(HomeErrorState(error.message));
      },
          (response) {
        emit(HomeSuccessState(response.tasks ?? []));
      },
    );
  }
}