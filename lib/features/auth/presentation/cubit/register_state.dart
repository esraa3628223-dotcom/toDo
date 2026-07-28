import '../../../../core/network/error_model.dart';
import '../../data/model/login_response.dart';

abstract class RegisterState{}
class RegisterInitState extends RegisterState{}

class RegisterPasswordSecureChangedState extends RegisterState {}
class RegisterConfirmPasswordSecureChangedState extends RegisterState {}

class RegisterLoadingState extends RegisterState {}
class RegisterSuccessState extends RegisterState {
  final String message;
  RegisterSuccessState(this.message);
}

class RegisterErrorState extends RegisterState {
  ErrorModel errorModel;
  RegisterErrorState(this.errorModel);
}