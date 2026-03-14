import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/strings.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingTitle extends StatelessWidget {
  const OnboardingTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(bottom: 20.h, top: 5.h),
      child: SizedBox(
        width: 270.w,
        child: Text(
          Strings.onboardingTitle,
          style: TextStyle(
            color: Appcolors.primaryColor,
            fontSize: 35.sp,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}