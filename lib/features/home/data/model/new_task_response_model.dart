class NewTaskResponse{
  String? message;
  bool? status;
  NewTaskResponse({this.message, this.status});
  NewTaskResponse.fromJson(Map<String, dynamic> json){
    message = json['message'];
    status = json['status'];
  }
}