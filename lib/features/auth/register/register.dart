import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/core/theme/styles.dart';
import 'package:flutter_application_1/features/auth/login/login.dart';
import 'package:flutter_application_1/features/auth/widgets/custom_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 97.h),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("Create Account", style: Styles.poppins24Bold),
              SizedBox(height: 34.h),
              Text(
                "Create an account so you can explore all the existing jobs",
                style: Styles.poppins14semibold.copyWith(
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 89.h),
              CustomTextField(hintText: "Email"),
              SizedBox(height: 29.h),
              CustomTextField(hintText: "Password", obscureText: true),
              SizedBox(height: 30.h),
              CustomTextField(hintText: "Confirm Password", obscureText: true),
              SizedBox(height: 30.h),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  elevation: 6,
                  backgroundColor: Appcolors.primaryColor,
                  minimumSize: Size(323.w, 60.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child: Text(
                  "Sign up",
                  style: Styles.poppins14semibold.copyWith(
                    color: Colors.white,
                    fontSize: 20.sp,
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LoginScreen()),
                  );
                },
                child: Text(
                  "Already have an account",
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
