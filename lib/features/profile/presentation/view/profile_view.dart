import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:untitled12/core/utils/app_assets.dart';
import 'package:untitled12/features/profile/presentation/view/update_profile_view.dart';
import '../../../../core/helper/mu_navigator.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';
import 'change_password_view.dart';
import 'language_view.dart';


class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final profile = TextEditingController();
  final changePassword = TextEditingController();
  final settings = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
              size: 16,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
            Row(
            children: [
            const CircleAvatar(
            radius: 25,
              backgroundImage:
              AssetImage('assets/images/flag.png'),
            ),

            const SizedBox(width: 15),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hello!",
                  style: TextStyle(
                    color: AppColors.blackLight,
                    fontSize: 14,
                    fontWeight: AppFontWeight.regular,
                  ),
                ),

                Text(
                  currentUsername ?? "",
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 18,
                    fontWeight: AppFontWeight.semiBold,
                  ),
                ),
              ],
            ),
            ],
          ),

        SizedBox(height: 30,),
                ListTile(
                  shape: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  leading: SvgPicture.asset(AppAssets.profile),
                  title: Text("Profile"),
                  trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () async {
                      var result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const UpdateProfileView(username: ""),
                        ),
                      );

                      if (result == true) {
                        setState(() {});
                      }
                    },
                  ),

        SizedBox(
          height: 30,
        ),

                ListTile(
                  shape: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  leading: Image.asset(AppAssets.lock),
                  title: Text("Change Password"),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {goTo(context,  toPage: ChangePasswordView());},
                ),

        SizedBox(
          height: 30,
        ),

                ListTile(
                  shape: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  leading: Image.asset(AppAssets.settings),
                  title: Text("Settings"),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {goTo(context,  toPage: LanguageView());},
                ),

      ],
            ),
          ),
          ),
          );
  }
}
