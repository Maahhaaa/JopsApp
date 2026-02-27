import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/images.dart';
import 'package:flutter_application_1/core/helper/strings.dart';
import 'package:flutter_application_1/core/theme/appColors.dart';
import 'package:flutter_application_1/features/onboarding/widgets/buttons_row.dart';
import 'package:flutter_application_1/features/onboarding/widgets/description.dart';
import 'package:flutter_application_1/features/onboarding/widgets/title.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // leading: Icon(Icons.arrow_back),
        toolbarHeight: 90,
        actions: [
          Padding(
            padding: EdgeInsetsGeometry.only(right: 20),
            child: Icon(
              Icons.arrow_forward_ios,
              size: 20,
              color: Appcolors.primaryColor,
            ),
          ),
        ],
        centerTitle: false,
        title: Padding(
          padding: EdgeInsetsGeometry.only(left: 20),
          child: Text(
            Strings.continueAsaguest,
            style: TextStyle(
              color: Appcolors.primaryColor,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
        child: Column(
          children: [
            Image.asset(Images.onboardingImage),
            OnboardingTitle(),
            OnboardingDescription(),
            OnboardingButtonsRow(),
          ],
        ),
      ),
    );
  }
}






