class LoginResponse{
  String? accessToken;
  String? refreshToken;
  bool? status;
  User? user;
  LoginResponse({this.status, this.accessToken, this.refreshToken, this.user});
  LoginResponse.fromJson(Map<String, dynamic> json){
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
    status = json['status'];
    if(json['user'] != null){
      user = User.fromJson(json['user']);
    }
  }

}
class User{
  int? id;
  String? imagePath;
  String? username;
  User({this.id, this.username, this.imagePath});
  User.fromJson(Map<String, dynamic> json){
    id = json['id'];
    imagePath = json['image_path'];
    username = json['username'];
  }
}