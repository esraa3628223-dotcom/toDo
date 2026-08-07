import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:untitled12/core/utils/app_assets.dart';
import 'package:untitled12/core/utils/app_colors.dart';
import 'package:untitled12/core/utils/app_text_styles.dart';

import '../../../../../core/helper/mu_navigator.dart';
import 'lets_start_views.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2)).then((v){
      goTo(context, toPage: LetsStartView(), type: NavigatorType.replace);
    });
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppAssets.logo),

            SizedBox(height: 24,),
            Text('TODO',
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: AppFontWeight.black,
              fontSize: 36

            )
              ,),


          ],
          ),
        ),
      ),
    );
  }
}
