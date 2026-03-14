import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/core/theme/styles.dart';

class HeadLine extends StatelessWidget {
  const HeadLine({super.key,required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Styles.poppins16medium.copyWith(color: Appcolors.primaryColor),
        ),
        Text(
          "See all",
          style: Styles.poppins14medium.copyWith(color: Color(0xff95969D)),
        ),
      ],
    );
  }
}
