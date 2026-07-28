class UpdateTaskResponse{
  String? message;
  bool? status;
  Tasks? task;
  UpdateTaskResponse({this.message, this.status, this.task});
  UpdateTaskResponse.fromJson(Map<String, dynamic> json){
    message = json['message'];
    status = json['status'];
    if(json['task'] != null){
      task = Tasks.fromJson(json['task']);
    }
  }
}
class Tasks {
  int? id;
  String? title;
  String? description;
  String? imagePath;
  Tasks({this.id, this.title, this.description, this.imagePath});
  Tasks.fromJson(Map<String, dynamic> json){
    id = json['id'];
    title = json['title'];
    description = json['description'];
    imagePath = json['image_path'];
  }

}