import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:untitled12/core/utils/app_assets.dart';

class EmptyTask extends StatelessWidget {
  const EmptyTask({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "There are no tasks yet,\nPress the button\nTo add New Task",
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        SvgPicture.asset(AppAssets.OBJECTS),
      ],
    );
  }
}