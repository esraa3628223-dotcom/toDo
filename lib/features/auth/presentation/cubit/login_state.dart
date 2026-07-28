import 'package:untitled12/features/auth/data/model/login_response.dart';

import '../../../../core/network/error_model.dart';

abstract class LoginState {}
class LoginInitState extends LoginState{}
class LoginPasswordSecureChangedState extends LoginState {}

class LoginLoadingState extends LoginState{}
class LoginSuccessState extends LoginState{
  User user;
  LoginSuccessState(this.user);
}

class LoginErrorState extends LoginState {
  ErrorModel errorModel;
  LoginErrorState(this.errorModel);
}