abstract class EndPoints {

  static const String baseUrl = 'https://ntitodo-production-edbc.up.railway.app/api/';
  static const String login = 'login';
  static const String register = 'register';
  static const String newTask = 'new_task';
  static const String myTasks = 'my_tasks';
  static const String updateTasks = 'tasks/4';
  static const String deleteTasks = 'tasks/10';
  static const String changePassword = 'change_password';
  static const String updateProfile = 'update_profile';
  static String update(int id) => 'tasks/$id';

}

