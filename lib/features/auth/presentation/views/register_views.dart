import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:untitled12/core/utils/app_assets.dart';
import 'package:untitled12/core/utils/app_colors.dart';
import 'package:untitled12/core/widgets/custome_text_form_field.dart';
import 'package:untitled12/features/auth/data/repo/auth_repo.dart';
import 'package:untitled12/features/auth/presentation/views/login_views.dart';

import '../../../../core/helper/mu_navigator.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/widgets/custom_btn.dart';

class RegisterViews extends StatefulWidget {
  const RegisterViews({super.key});

  @override
  State<RegisterViews> createState() => RegisterViewsState();
}

class RegisterViewsState extends State<RegisterViews> {
  final username = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  bool isLoading = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Column(
          children: [
            ClipRRect(
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
                child: Stack(
                  children: [
                    Image.asset('assets/images/flag.png'),
                    IconButton(onPressed:()async{
                      final picker = ImagePicker();
                      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
                    }, icon: Icon(Icons.camera))
                  ],
                )),
            SizedBox(height: 23,),

                CustomeTextFormField(
                  controller: username,
                  hintText: 'Username',
                  suffixIcon: null,
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SvgPicture.asset(AppAssets.profile),
                  ),
                ),
            SizedBox(
              height: 10,
            ),
            CustomeTextFormField(
                controller: password,
                hintText: 'Password',

                suffixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    AppAssets.unlock,
                  ),
                ),

                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(AppAssets.password),
                )),
            SizedBox(
              height: 10,
            ),
            CustomeTextFormField(
                controller: confirmPassword,
                hintText: 'Confirm Password',
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    AppAssets.unlock,
                  ),
                ),

                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(AppAssets.password),
                )),

            SizedBox(height: 10,),
            CustomBtn(text: 'Register',
              onPressed: onRegisterPressed,
            ),

            SizedBox(
              height: 10,
            ),

                 Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Text(
                      'Already Have An Account? ',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: AppFontWeight.extraLight,
                        color: Colors.grey,
                      ),
                     ),

              SizedBox(width: 8),
                     TextButton(
                       onPressed: (){goTo(context, toPage: LoginView());},
                       child: Text(
                         'Login',
                         style: TextStyle(
                           fontSize: 14,
                           fontWeight: AppFontWeight.regular,
                           color: AppColors.black,
                         ),
                       ),
                     ),

            ],
    ),
    ],
        ),
      ),
    );
  }
  onRegisterPressed() async {
    setState(() {
      isLoading = true;
    });
    AuthRepo repo = AuthRepo();
    var result = await repo.register(username: username.text, password: password.text, confirmPassword: confirmPassword.text);
    setState(() {
      isLoading = false;
    });
    result.fold(
        (errorModel){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.red,
              content: Row(
                children: [
                  Icon(Icons.info, color: Colors.white,),
                  SizedBox(width: 10,),
                  Text(errorModel.message),
                ],
              )
          ));
        },

          (message){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                backgroundColor: Colors.green,
                content: Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.white,),
                    SizedBox(width: 10,),
                    Text(message),
                  ],
                )
            ));
            goTo(context, toPage: LoginView());
          }

    );

  }
}
