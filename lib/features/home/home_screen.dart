import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/images.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/core/theme/styles.dart';
import 'package:flutter_application_1/features/home/widgets/filter_button.dart';
import 'package:flutter_application_1/features/home/widgets/head_line.dart';
import 'package:flutter_application_1/features/home/widgets/horz_job_card.dart';
import 'package:flutter_application_1/features/home/widgets/profile_image.dart';
import 'package:flutter_application_1/features/home/widgets/search_bar.dart';
import 'package:flutter_application_1/features/home/widgets/vert_job_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.secondaryColor.withValues(alpha: .4),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(top: 28.h, left: 24.w, right: 28.w),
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
                    ProfileImage(),
                  ],
                ),
                SizedBox(height: 44.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 262.w,
                      height: 55.h,
                      child: CustomSearchBar(),
                    ),
                    FilterButton(),
                  ],
                ),
                SizedBox(height: 40.h),
                HeadLine(title: "Featured Jobs"),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    VertJobCard(
                      jobIcon: Images.jRimage,
                      position: "Jr Executive",
                      company: "Pinterest",
                      salary: "\$96,000/y",
                    ),
                    VertJobCard(
                      jobIcon: Images.srImage,
                      position: "Sr Developer",
                      company: "Spotify",
                      salary: "\$115,000/y",
                    ),
                  ],
                ),
                SizedBox(height: 40.h),
                HeadLine(title: "Popular Jobs"),
                SizedBox(height: 20.h),
                HorzJobCard(
                  jobIcon: Images.burgerImage,
                  position: "Jr Executive",
                  company: "Burger King",
                  salary: "\$96,000/y",
                  location: "Los Angels, US",
                ),
                HorzJobCard(
                  jobIcon: Images.productImage,
                  position: "Product Manager",
                  company: "Beats",
                  salary: "\$84,000/y",
                  location: "Florida, US",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
