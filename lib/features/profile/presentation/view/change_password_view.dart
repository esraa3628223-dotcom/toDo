import 'package:flutter/material.dart';
import 'package:untitled12/core/widgets/custom_btn.dart';

import '../../../../core/widgets/custome_text_form_field.dart';
import '../../data/repo/profile_repo.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

bool isLoading = false;
ProfileRepo repo = ProfileRepo();
final usernameController = TextEditingController();

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final oldPassword = TextEditingController();
  final newPassword = TextEditingController();
  final confirmPassword = TextEditingController();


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
        child: Image.asset('assets/images/flag.png')),
    SizedBox(height: 24,),

    CustomeTextFormField(
    controller: oldPassword,
    hintText: 'Old Password',
    suffixIcon: null,
    prefixIcon: null,
    ),
    SizedBox(height: 10,),

    CustomeTextFormField(
    controller: newPassword,
    hintText: 'New Password',
    suffixIcon: null,
    prefixIcon: null,
    ),

    SizedBox(height: 10,),
    CustomeTextFormField(
    controller: confirmPassword,
    hintText: 'Confirm Password',
    suffixIcon: null,
    ),
    SizedBox(height: 24,),

    isLoading
    ? const CircularProgressIndicator()
        : CustomBtn(
    text: "Save",
    onPressed: onSavePasswordPressed,
    ),
    ],
    ),
    ),
    );
  }

  Future<void> onSavePasswordPressed() async {
    setState(() {
      isLoading = true;
    });

    var result = await repo.changePassword(
      currentPassword: oldPassword.text,
      newPassword: newPassword.text,
      confirmPassword: confirmPassword.text,
    );

    setState(() {
      isLoading = false;
    });

    result.fold(
          (error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(error.message),
          ),
        );
      },
          (message) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text(message),
          ),
        );

        Navigator.pop(context, true);
      },
    );
  }
}