class DeleteTaskResponse {
  String? message;
  bool? status;
  DeleteTaskResponse({this.message, this.status});
  DeleteTaskResponse.fromJson(Map<String, dynamic> json){
    message = json['message'];
    status = json['status'];
  }

}