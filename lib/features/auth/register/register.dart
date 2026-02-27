import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/appColors.dart';
import 'package:flutter_application_1/core/theme/styles.dart';
import 'package:flutter_application_1/features/auth/login/login.dart';
import 'package:flutter_application_1/features/auth/widgets/custom_text_field.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 26.0, vertical: 97.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("Create Account", style: Styles.poppins24Bold),
              SizedBox(height: 34),
              Text(
                "Create an account so you can explore all the existing jobs",
                style: Styles.poppins14semibold.copyWith(
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 89),
              CustomTextField(hintText: "Email"),
              SizedBox(height: 29),
              CustomTextField(hintText: "Password", obscureText: true),
              SizedBox(height: 30),
              CustomTextField(hintText: "Confirm Password", obscureText: true),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  elevation: 6,
                  backgroundColor: Appcolors.primaryColor,
                  minimumSize: Size(323, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  "Sign up",
                  style: Styles.poppins14semibold.copyWith(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 30),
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
