import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:untitled12/core/utils/app_assets.dart';
import 'package:untitled12/core/widgets/custome_text_form_field.dart';
import 'package:untitled12/features/auth/presentation/views/register_views.dart';
import 'package:untitled12/features/home/presentation/views/home_view.dart';
import '../../../../core/helper/mu_navigator.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/widgets/custom_btn.dart';
import '../../../profile/presentation/view/change_password_view.dart';
import '../../data/repo/auth_repo.dart';
import '../cubit/login_cubit.dart';
import '../cubit/login_state.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=> LoginCubit(),
      child: Scaffold(
        body: SingleChildScrollView(
          child: BlocConsumer<LoginCubit, LoginState>(
              listener: (context, state) {
                if(state is LoginErrorState){
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      backgroundColor: Colors.red,
                      content: Row(
                        children: [
                          Icon(Icons.info, color: Colors.white,),
                          SizedBox(width: 10,),
                          Text(state.errorModel.message),
                        ],
                      )
                  ));
                }
                else if(state is LoginSuccessState){
                  goTo(context, toPage: const HomeView());
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      backgroundColor: Colors.green,
                      content: Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.white,),
                          SizedBox(width: 10,),
                          Text('Welcome ${state.user.username}'),
                        ],
                      )
                  ));
                }

              },
              builder: (context, state) {
                var cubit =  LoginCubit.get(context);
                return Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(20),
                        bottomLeft: Radius.circular(20),
                      ),
                      child: Image.asset(
                        AppAssets.flag,
                        width: double.infinity,
                        height: 300.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 23),
                    Padding(
                      padding: REdgeInsets.symmetric(horizontal: 22.0),
                      child: Form(
                        key: cubit.formKey,
                        child: Column(
                          children: [
                            CustomeTextFormField(
                              controller:cubit.username,
                              hintText: 'Username',
                              suffixIcon: null,
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SvgPicture.asset(AppAssets.profile),
                              ),
                              validator: (String? value) {
                                if (value != null && value.isNotEmpty) {
                                  return null;
                                }
                                return 'This field is required';
                              },
                            ),

                            SizedBox(height: 10),
                            CustomeTextFormField(
                              controller: cubit.password,
                              hintText: 'Password',
                              validator: (String? value) {
                                if (value != null && value.isNotEmpty) {
                                  return null;
                                }
                                return 'This field is required';
                              },
                              prefixIcon:Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SvgPicture.asset(AppAssets.password),
                              ),
                              obscureText: cubit.passwordSecure,
                              suffixIcon: IconButton(
                                  onPressed: cubit.changedPasswordSecure,
                                  icon: Image.asset(cubit.passwordSecure
                                      ? AppAssets.lock
                                      : AppAssets.unlock,),
                                ),

                            ),
                            SizedBox(height: 23),
                            if(state is LoginLoadingState)
                              CircularProgressIndicator()
                            else
                              CustomBtn(
                                text: 'Login',
                                onPressed: state is LoginLoadingState? null : cubit.onLoginPressed,
                              ),

                            SizedBox(height: 40),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Don’t Have An Account? ',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w200,
                                    color: AppColors.black,
                                  ),
                                ),
                                SizedBox(width: 5),
                                TextButton(
                                  onPressed: (){goTo(context, toPage: RegisterViews());},
                                  child: Text(
                                    'Register',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.black,
                                    ),
                                  ),
                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }
          ),
        ),


      ),
    );


  }


}