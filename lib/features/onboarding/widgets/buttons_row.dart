import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/strings.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/auth/login/login.dart';
import 'package:flutter_application_1/features/auth/register/register.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingButtonsRow extends StatelessWidget {
  const OnboardingButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(top: 60.h, bottom: 15.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              elevation: 4,
              backgroundColor: Appcolors.primaryColor,
              minimumSize: Size(160.w, 60.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text(
              Strings.loginText,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20.sp,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => RegisterScreen()),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.black,
              minimumSize: Size(160.w, 60.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text(
              Strings.registerText,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
            ),
          ),
        ],
      ),
    );
  }
}
