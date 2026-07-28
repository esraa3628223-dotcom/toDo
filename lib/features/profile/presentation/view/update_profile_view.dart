import 'package:flutter/material.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/widgets/custom_btn.dart';
import '../../../../core/widgets/custome_text_form_field.dart';
import '../../data/repo/profile_repo.dart';

class UpdateProfileView extends StatefulWidget {
  const UpdateProfileView({super.key, required String username});

  @override
  State<UpdateProfileView> createState() => _UpdateProfileViewState();
}

class _UpdateProfileViewState extends State<UpdateProfileView> {
  final usernameController = TextEditingController();

  bool isLoading = false;
  ProfileRepo repo = ProfileRepo();
  late final String username;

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
                controller: usernameController,
                hintText: 'User Name',
                suffixIcon: null,
                prefixIcon: null,
                ),

              SizedBox(height: 24,),

              isLoading
                  ? const CircularProgressIndicator()
                  : CustomBtn(
                text: "Update",
                onPressed: onUpdateUsernamePressed,
              ),
    ],
        ),
      ),
    );
  }

  Future<void> onUpdateUsernamePressed() async {
    setState(() {
      isLoading = true;
    });

    var result = await repo.updateProfile(
       username:  usernameController.text,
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
            currentUsername = usernameController.text;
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