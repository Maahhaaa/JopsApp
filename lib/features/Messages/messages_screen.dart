import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/images.dart';
import 'package:flutter_application_1/core/theme/styles.dart';
import 'package:flutter_application_1/features/Messages/widgets/cust_search_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 60.h,
        backgroundColor: Colors.white,
        title: Text("Messages" , style: Styles.poppins16medium,),
        actionsPadding: EdgeInsets.symmetric(horizontal: 24.w),
        actions: [
          Image.asset(Images.searchblueIcone ,width: 24.w,height: 24.h),
          SizedBox(width: 20.w,),
          Image.asset(Images.editIcon ,width: 24.w,height: 24.h),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.only(right: 24.w,left: 24.w,top: 16.h),
        child: Column(
          children: [
            CustSearchBar(),
            Text("Companies" ,style: Styles.poppins14semibold.copyWith(color: Colors.black),),
            
          ],
        ),
      )
    );
  }
}