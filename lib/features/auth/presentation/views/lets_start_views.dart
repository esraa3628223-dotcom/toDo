import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:untitled12/core/utils/app_assets.dart';
import 'package:untitled12/core/utils/app_colors.dart';
import 'package:untitled12/core/utils/app_text_styles.dart';
import '../../../../../core/helper/mu_navigator.dart';
import '../../../../../core/widgets/custom_btn.dart';
import 'login_views.dart';


class LetsStartView extends StatefulWidget {
  const LetsStartView({super.key});

  @override
  State<LetsStartView> createState() => _LetsStartViewState();
}

class _LetsStartViewState extends State<LetsStartView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body :Center(
        child: Padding(
          padding: const EdgeInsets.all(22.22),
          child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SvgPicture.asset(AppAssets.OBJECTS012),
            // SizedBox(
            //   height: 60,
            // ),
            Text(
              'Welcome To  Do It !',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.blackLight,
                fontSize: 24,
                fontWeight: AppFontWeight.regular,
              ),
            ),
            // SizedBox(
            //   height: 40,
            // ),
            Text('Ready to conquer your tasks? Let is Do It together.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: 16,
                  fontWeight: AppFontWeight.medium,
                )),
            // SizedBox(height: 56,),
            CustomBtn(
              text: 'Let’s Start',
              onPressed: (){goTo(context,  toPage: LoginView());},
            )

          ],
          ),
        ),
      ),
    );
  }
}
