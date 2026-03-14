import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/images.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileImage extends StatelessWidget {
  const ProfileImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 35.r,
          child: Image.asset(Images.profileimage),
        ),
        Positioned(
          right: 0,
          child: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 10.r,
            child: CircleAvatar(
              radius: 5.r,
              backgroundColor: Colors.red,
            ),
          ),
        ),
      ],
    );
  }
}
