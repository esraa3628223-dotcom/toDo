import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled12/features/auth/presentation/cubit/register_state.dart';

import '../../data/repo/auth_repo.dart';

class RegisterCubit extends Cubit<RegisterState>{
  RegisterCubit(): super(RegisterInitState());
  static RegisterCubit get(context)=> BlocProvider.of(context);

  bool passwordSecure = true;
  void changedPasswordSecure(){
    passwordSecure = !passwordSecure;
    emit(RegisterPasswordSecureChangedState());
  }

  bool confirmPasswordSecure = true;
  void changedConfirmPasswordSecure(){
    confirmPasswordSecure = !confirmPasswordSecure;
    emit(RegisterConfirmPasswordSecureChangedState());
  }

  var username = TextEditingController();
  var password = TextEditingController();
  var confirmPassword = TextEditingController();
  var formKey = GlobalKey<FormState>();

  AuthRepo repo = AuthRepo();
  void onRegisterPressed ()async{
    if(formKey.currentState?.validate() == false) return;
    emit(RegisterLoadingState());
    var result = await repo.register(username: username.text, password: password.text, confirmPassword: confirmPassword.text);
    result.fold(
            (errorModel)=> emit(RegisterErrorState(errorModel)),
            (message)=> emit(RegisterSuccessState(message))
    );

  }
}