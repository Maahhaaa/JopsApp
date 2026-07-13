import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/images.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/core/theme/styles.dart';
import 'package:flutter_application_1/features/Messages/widgets/cust_search_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MessagesScreen extends StatefulWidget {
  MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final List<String> title = ["Google", "HP", "Spotify"];
  final List<String> subtitle = [
    "Are you available for an intervi......",
    "We are looking forward to takin.....",
    "Are you available for an interview ...............",
  ];
  final List<String> leading = [
    Images.googleIcon,
    Images.hpIcon,
    Images.spotifyIcon,
  ];
  final List<String> trailing = [
    Images.googleIcon,
    Images.hpIcon,
    Images.spotifyIcon,
  ];
  final List<String> numberOfMessages = ["4", "3", "1"];
  final List<bool> isRead = [false, false, true];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        toolbarHeight: 80.h,
        backgroundColor: Colors.white,
        title: Text("Messages", style: Styles.poppins16medium),
        actionsPadding: EdgeInsets.symmetric(horizontal: 24.w),
        actions: [
          Image.asset(Images.searchblueIcone, width: 24.w, height: 24.h),
          SizedBox(width: 20.w),
          Image.asset(Images.editIcon, width: 24.w, height: 24.h),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.only(right: 24.w, left: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustSearchBar(),
            SizedBox(height: 24.h),
            Text(
              "Companies",
              style: Styles.poppins14semibold.copyWith(color: Colors.black),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 3,
                padding: EdgeInsets.symmetric(vertical: 10.h),
                itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: EdgeInsets.symmetric(vertical: 10.h),
                    title: Text(
                      title[0],
                      style: Styles.poppins14medium.copyWith(fontSize: 15.sp),
                    ),
                    subtitle: Text(
                      subtitle[index],
                      style: Styles.poppins16Regular.copyWith(
                        fontSize: 14.sp,
                        color: isRead[index] == true
                            ? Colors.grey
                            : Colors.black,
                      ),
                    ),
                    leading: Image.asset(
                      leading[index],
                      width: 40.w,
                      height: 40.h,
                    ),
                    trailing: Column(
                      spacing: 3.h,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "11:45 am",
                          style: Styles.poppins14semibold.copyWith(
                            color: isRead[index] == true
                                ? Colors.grey
                                : Colors.black,
                          ),
                        ),
                        isRead[index] == true
                            ? SizedBox()
                            : Container(
                                width: 21.w,
                                height: 16.h,
                                decoration: BoxDecoration(
                                  color: Appcolors.primaryColor,
                                  borderRadius: BorderRadius.circular(198.r),
                                ),
                                child: Center(
                                  child: Text(
                                    numberOfMessages[index],
                                    style: Styles.poppins14medium.copyWith(
                                      color: Colors.white,
                                      fontSize: 10.sp,
                                    ),
                                  ),
                                ),
                              ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
