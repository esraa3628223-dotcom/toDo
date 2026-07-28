class GetMyTasksResponse{
  bool? status;
  List<Task>? tasks;
  GetMyTasksResponse({this.status, this.tasks});
  GetMyTasksResponse.fromJson(Map<String, dynamic> json){
    status = json['status'];
    if(json['tasks'] != null){
      tasks = [];
      json['tasks'].forEach((taskMap) {
        Task task = Task.fromJson(taskMap);
        tasks!.add(task);
      });
    }
  }
}
class Task {
  int? id;
  String? title;
  String? description;
  String? imagePath;
  String? createdAt;
  Task({this.id, this.title, this.description, this.imagePath, this.createdAt});
  Task.fromJson(Map<String, dynamic> json){
    id = json['id'];
    title = json['title'];
    description = json['description'];
    imagePath = json['image_path'];
    createdAt = json['created_at'];
  }


}