class RegisterResponse{
  String? message;
  bool? status;
  RegisterResponse({this.message, this.status});
  RegisterResponse.fromJson(Map<String, dynamic> json){
    message = json['message'];
    status = json['status'];
  }
}