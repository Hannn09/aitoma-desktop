import 'package:aitoma_scada/controllers/sidebar_controller.dart';
import 'package:flutter/material.dart';
import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/views/widgets/layouts/side_menu.dart';
import 'package:get/get.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final controller = Get.put(SidebarController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.greyColor,
      body: SafeArea(
        child: Row(
          children: [
            const Expanded(child: SideMenu()),
            Expanded(
              // Page in here
              flex: 4,
              child:
                  Obx(() => controller.pages[controller.selectedIndex.value]),
            ),
          ],
        ),
      ),
    );
  }
}
