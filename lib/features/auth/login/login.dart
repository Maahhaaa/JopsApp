import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/appColors.dart';
import 'package:flutter_application_1/core/theme/styles.dart';
import 'package:flutter_application_1/features/auth/register/register.dart';
import 'package:flutter_application_1/features/auth/widgets/custom_text_field.dart';
import 'package:flutter_application_1/features/bottom_nav_bar.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 26.0, vertical: 97.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("Login here", style: Styles.poppins24Bold),
              SizedBox(height: 34),
              Text(
                "Welcome back you’ve been missed!",
                style: Styles.poppins16Regular,
              ),
              SizedBox(height: 89),
              CustomTextField(hintText: "Email"),
              SizedBox(height: 29),
              CustomTextField(hintText: "Password", obscureText: true),
              SizedBox(height: 30),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "Forgot your password?",
                  style: Styles.poppins14semibold.copyWith(
                    color: Appcolors.primaryColor,
                  ),
                ),
              ),
              SizedBox(height: 30),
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
                  minimumSize: Size(323, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  "Sign in",
                  style: Styles.poppins14semibold.copyWith(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(height: 40),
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
