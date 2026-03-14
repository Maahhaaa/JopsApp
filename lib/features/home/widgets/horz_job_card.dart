import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HorzJobCard extends StatelessWidget {
  const HorzJobCard({super.key, required this.jobIcon, required this.position, required this.company, required this.salary, required this.location});
  final String jobIcon;
  final String position;
  final String company;
  final String salary;
  final String location;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(bottom: 17.h),
      child: Container(
        width: 327.w,
        height: 74.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: ListTile(
          leading: Image.asset(jobIcon, width: 41.w, height: 43.h),
          title: Text(
            position,
            style: Styles.poppins14semibold.copyWith(color: Colors.black),
          ),
          subtitle: Text(
            company,
            style: Styles.poppins16Regular.copyWith(
              fontSize: 13.sp,
              color: Colors.grey,
            ),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                salary,
                style: Styles.poppins14semibold.copyWith(color: Colors.black),
              ),
              Text(
                location,
                style: Styles.poppins16Regular.copyWith(
                  fontSize: 13.sp,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
