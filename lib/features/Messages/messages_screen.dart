import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/images.dart';
import 'package:flutter_application_1/core/theme/styles.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Messages" , style: Styles.poppins16medium,),
        actions: [
          Image.asset(Images.searchIcone),
          Image.asset(Images.editIcon),
        ],
      ),
      body: Center(child: Text("messages"),),
    );
  }
}