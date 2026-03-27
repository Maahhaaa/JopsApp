import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/images.dart';
import 'package:flutter_application_1/core/helper/strings.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/onboarding/widgets/buttons_row.dart';
import 'package:flutter_application_1/features/onboarding/widgets/description.dart';
import 'package:flutter_application_1/features/onboarding/widgets/title.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        // leading: Icon(Icons.arrow_back),
        toolbarHeight: 90.h,
        actions: [
          Padding(
            padding: EdgeInsetsGeometry.only(right: 20.w),
            child: Icon(
              Icons.arrow_forward_ios,
              size: 20.r,
              color: Appcolors.primaryColor,
            ),
          ),
        ],
        centerTitle: false,
        title: Padding(
          padding: EdgeInsetsGeometry.only(left: 20.w),
          child: Text(
            Strings.continueAsaguest,
            style: TextStyle(
              color: Appcolors.primaryColor,
              fontSize: 20.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Padding(
              padding:EdgeInsets.symmetric(horizontal: 12.w),
              child: Image.asset(Images.onboardingImage ,width: 300.w,height: 317.h,),
            ),
            OnboardingTitle(),
            OnboardingDescription(),
            OnboardingButtonsRow(),
          ],
        ),
      ),
    );
  }
}






