import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/images.dart';
import 'package:flutter_application_1/core/theme/appColors.dart';
import 'package:flutter_application_1/core/theme/styles.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withValues(alpha: .1),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 28, left: 24, right: 28),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome to Jobseek!",
                          style: Styles.poppins14medium,
                        ),
                        Text(
                          "Discover Jobs 🔥",
                          style: Styles.poppins24Bold.copyWith(fontSize: 22),
                        ),
                      ],
                    ),
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 35,
                          child: Image.asset(Images.profileimage),
                        ),
                        Positioned(
                          right: 0,
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: 10,
                            child: CircleAvatar(
                              radius: 5,
                              backgroundColor: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 44),
                Row(
                  spacing: 14,
                  children: [
                  SizedBox(
                    width: 270,
                    height: 55,
                    child: TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Appcolors.secondaryColor,
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(11.0),
                        child: Image.asset(
                          Images.searchIcone,
                          width: 15,
                          height: 14,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Appcolors.primaryColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Appcolors.primaryColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      hintText: "Search a job or position",
                      hintStyle: Styles.poppins16Regular.copyWith(color: Colors.grey),
                    ),
                                    ),
                  ),
                  Container(
                    width: 55,
                    height: 55,
                    decoration: BoxDecoration(
                      color: Appcolors.secondaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(11.0),
                      child: Image.asset(Images.filtericon),
                    ),
                  )
                  ],
                ),
                SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Featured Jobs",style: Styles.poppins16medium.copyWith(color: Appcolors.primaryColor),),
                    Text("See all" , style: Styles.poppins14medium .copyWith(color: Color(0xff95969D)),)
                  ],
                ),
                Row(
                  children: [
                    Container(
                      
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
