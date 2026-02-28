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
                            borderSide: BorderSide(
                              color: Appcolors.primaryColor,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: Appcolors.primaryColor,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hintText: "Search a job or position",
                          hintStyle: Styles.poppins16Regular.copyWith(
                            color: Colors.grey,
                          ),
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
                        child: Image.asset(Images.filterIcon),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Featured Jobs",
                      style: Styles.poppins16medium.copyWith(
                        color: Appcolors.primaryColor,
                      ),
                    ),
                    Text(
                      "See all",
                      style: Styles.poppins14medium.copyWith(
                        color: Color(0xff95969D),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 156,
                      height: 164,
                      decoration: BoxDecoration(
                        color: Appcolors.secondaryColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 5,
                        children: [
                          Image.asset(Images.jRimage, width: 56, height: 56),
                          Text(
                            "Jr Executive",
                            style: Styles.poppins14semibold.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            "Pinterest",
                            style: Styles.poppins16Regular.copyWith(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          Text(
                            "\$96,000/y",
                            style: Styles.poppins14medium.copyWith(
                              fontSize: 12,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 156,
                      height: 164,
                      decoration: BoxDecoration(
                        color: Appcolors.secondaryColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 5,
                        children: [
                          Image.asset(Images.srImage, width: 52, height: 52),
                          Text(
                            "Sr Developer",
                            style: Styles.poppins14semibold.copyWith(
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            "Spotify",
                            style: Styles.poppins16Regular.copyWith(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          Text(
                            "\$115,000/y",
                            style: Styles.poppins14medium.copyWith(
                              fontSize: 12,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Popular Jobs",
                      style: Styles.poppins16medium.copyWith(
                        color: Appcolors.primaryColor,
                      ),
                    ),
                    Text(
                      "See all",
                      style: Styles.poppins14medium.copyWith(
                        color: Color(0xff95969D),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  width: 327,
                  height: 74,
                  decoration: BoxDecoration(
                    color: Appcolors.secondaryColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ListTile(
                    leading: Image.asset(
                      Images.burgerImage,
                      width: 41,
                      height: 43,
                    ),
                    title: Text(
                      "Jr Executive",
                      style: Styles.poppins14semibold.copyWith(
                        color: Colors.black,
                      ),
                    ),
                    subtitle: Text(
                      "Burger King",
                      style: Styles.poppins16Regular.copyWith(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "\$96,000/y",
                          style: Styles.poppins14semibold.copyWith(
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          "Los Angels, US",
                          style: Styles.poppins16Regular.copyWith(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 17),
                Container(
                  width: 327,
                  height: 74,
                  decoration: BoxDecoration(
                    color: Appcolors.secondaryColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ListTile(
                    leading: Image.asset(
                      Images.productImage,
                      width: 41,
                      height: 43,
                    ),
                    title: Text(
                      "Product Manager",
                      style: Styles.poppins14semibold.copyWith(
                        color: Colors.black,
                      ),
                    ),
                    subtitle: Text(
                      "Beats",
                      style: Styles.poppins16Regular.copyWith(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "\$84,000/y",
                          style: Styles.poppins14semibold.copyWith(
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          "Florida, US",
                          style: Styles.poppins16Regular.copyWith(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
