
import '../../data/model/get_task_response.dart';

abstract class HomeState{}
class HomeInitState extends HomeState{}

class HomeLoadingState extends HomeState{}
class HomeSuccessState extends HomeState{
  late final List<Task> tasks;

  HomeSuccessState(this.tasks);
}

class HomeErrorState extends HomeState {
  final String message;

  HomeErrorState(this.message);
}
