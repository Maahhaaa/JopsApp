import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VertJobCard extends StatelessWidget {
  const VertJobCard({super.key, required this.jobIcon, required this.position, required this.company, required this.salary});
  final String jobIcon;
  final String position;
  final String company;
  final String salary;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 156.w,
      height: 164.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 5.h,
        children: [
          Image.asset(jobIcon, width: 56.w, height: 56.h),
          Text(
            position,
            style: Styles.poppins14semibold.copyWith(color: Colors.black),
          ),
          Text(
            company,
            style: Styles.poppins16Regular.copyWith(
              fontSize: 12.sp,
              color: Colors.grey,
            ),
          ),
          Text(
            salary,
            style: Styles.poppins14medium.copyWith(
              fontSize: 12.sp,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
