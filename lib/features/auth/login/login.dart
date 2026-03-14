import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/core/theme/styles.dart';
import 'package:flutter_application_1/features/auth/register/register.dart';
import 'package:flutter_application_1/features/auth/widgets/custom_text_field.dart';
import 'package:flutter_application_1/features/bottom_nav_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 97.h),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("Login here", style: Styles.poppins24Bold),
              SizedBox(height: 34.h),
              Text(
                "Welcome back you’ve been missed!",
                style: Styles.poppins16Regular,
              ),
              SizedBox(height: 89.h),
              CustomTextField(hintText: "Email"),
              SizedBox(height: 29.h),
              CustomTextField(hintText: "Password", obscureText: true),
              SizedBox(height: 30.h),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "Forgot your password?",
                  style: Styles.poppins14semibold.copyWith(
                    color: Appcolors.primaryColor,
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => BottomNavBar()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  elevation: 6,
                  backgroundColor: Appcolors.primaryColor,
                  minimumSize: Size(323.w, 60.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child: Text(
                  "Sign in",
                  style: Styles.poppins14semibold.copyWith(
                    color: Colors.white,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => RegisterScreen()),
                  );
                },
                child: Text(
                  "Create new account",
                  style: Styles.poppins14semibold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
