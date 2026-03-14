import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/strings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingDescription extends StatelessWidget {
  const OnboardingDescription({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300.w,
      child: Text(
        Strings.onboardingDescribtion,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 15.sp),
      ),
    );
  }
}