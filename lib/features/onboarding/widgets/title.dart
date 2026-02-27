import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/strings.dart';
import 'package:flutter_application_1/core/theme/appColors.dart';

class OnboardingTitle extends StatelessWidget {
  const OnboardingTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(bottom: 20, top: 5),
      child: SizedBox(
        width: 270,
        child: Text(
          Strings.onboardingTitle,
          style: TextStyle(
            color: Appcolors.primaryColor,
            fontSize: 35,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}