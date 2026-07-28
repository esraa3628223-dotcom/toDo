import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/auth_repo.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState>{
  LoginCubit():super(LoginInitState());
  static LoginCubit get(context)=> BlocProvider.of(context);

  bool passwordSecure = true;
  void changedPasswordSecure(){
    passwordSecure = !passwordSecure;
    emit(LoginPasswordSecureChangedState());
  }

  var username = TextEditingController();
  var password = TextEditingController();
  var formKey = GlobalKey<FormState>();

  AuthRepo repo = AuthRepo();
  void onLoginPressed ()async{
    if(formKey.currentState?.validate() == false) return;
    emit(LoginLoadingState());
    var result = await repo.login(username: username.text, password: password.text);
    result.fold(
            (errorModel)=> emit(LoginErrorState(errorModel)),
            (user)=> emit(LoginSuccessState(user))
    );

  }
}