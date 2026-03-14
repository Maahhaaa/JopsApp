import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/images.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/Messages/messages_screen.dart';
import 'package:flutter_application_1/features/home/home_screen.dart';
import 'package:flutter_application_1/features/notifications/notifications_screen.dart';
import 'package:flutter_application_1/features/saved/saved_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  late PersistentTabController controller;
  @override
  void initState() {
    super.initState();
    controller = PersistentTabController(initialIndex: 0);
  }

  @override
  Widget build(BuildContext context) {
    List<PersistentTabConfig> tabs = [
      PersistentTabConfig(
        item: ItemConfig(
          icon: Image.asset(
            Images.homenavIcone,
            width: 24.w,
            height: 24.h,
            color: controller.index == 0 ? Appcolors.primaryColor : Colors.grey,
          ),
        ),
        screen: HomeScreen(),
      ),
      PersistentTabConfig(
        item: ItemConfig(
          icon: Image.asset(
            Images.messagesnavIcone,
            width: 24.w,
            height: 24.h,
            color: controller.index == 1 ? Appcolors.primaryColor : Colors.grey,
          ),
        ),
        screen: MessagesScreen(),
      ),
      PersistentTabConfig(
        item: ItemConfig(
          icon: Image.asset(
            Images.savednavIcone,
            width: 24.w,
            height: 24.h,
            color: controller.index == 2 ? Appcolors.primaryColor : Colors.grey,
          ),
        ),
        screen: SavedScreen(),
      ),
      PersistentTabConfig(
        item: ItemConfig(
          icon: Image.asset(
            Images.notificationsnavIcone,
            width: 24.w,
            height: 24.h,
            color: controller.index == 3 ? Appcolors.primaryColor : Colors.grey,
          ),
        ),
        screen: NotificationsScreen(),
      ),
    ];

    return PersistentTabView(
      onTabChanged: (value) {
        setState(() {
        });
      },
      controller: controller,
      tabs: tabs,
      navBarBuilder: (navBarConfig) =>
          Style10BottomNavBar(navBarConfig: navBarConfig ,height: 50.h,navBarDecoration: NavBarDecoration(
            color: Colors.white
          ),),
    );
  }
}
