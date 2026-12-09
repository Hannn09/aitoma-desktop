import 'package:aitoma_scada/controllers/sidebar_controller.dart';
import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/utils/constants/app_theme_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class SideMenu extends StatefulWidget {
  const SideMenu({super.key});

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  final controller = Get.put(SidebarController());
  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const BeveledRectangleBorder(),
      child: Container(
        decoration: const BoxDecoration(color: AppColors.blackColor),
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset('assets/icon/icon.png', width: 60),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Aitoma',
                          style: boldTextStyle.copyWith(
                              fontSize: 32, color: AppColors.lightGreyColor)),
                      Text(
                        'By Hayago Indonesia',
                        style: mediumTextStyle.copyWith(
                            color: AppColors.lightGreyColor),
                      )
                    ],
                  )
                ],
              ),
              const SizedBox(height: 50),
              _buildTitleListTile('Branch'),
              _buildTileRequest(),
              _buildTileUser(),
              _buildTitleListTile('Menu'),
              _buildListTile('Dashboard', 'assets/icon/ic_dashboard.png',
                  'assets/icon/ic_dashboard_white.png', 0),
              _buildListTile('Devices', 'assets/icon/ic_devices.png',
                  'assets/icon/ic_devices_white.png', 1),
              _buildListTile('Datasheets', 'assets/icon/ic_datasheets.png',
                  'assets/icon/ic_datasheets_white.png', 2),
              _buildListTile('Incidents', 'assets/icon/ic_incident.png',
                  'assets/icon/ic_incident_white.png', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTileRequest() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 7),
      child: ElevatedButton(
        onPressed: () {},
        style: ButtonStyle(
          padding: WidgetStateProperty.all(const EdgeInsets.all(20)),
          elevation: WidgetStateProperty.all(0),
          shape: WidgetStateProperty.all(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          )),
          backgroundColor: WidgetStateProperty.resolveWith(
            (Set<WidgetState> states) {
              if (states.contains(WidgetState.hovered)) {
                return AppColors.hoverColor;
              }
              return AppColors.blackColor;
            },
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/icon/ic_request.png', width: 20),
            const SizedBox(width: 10),
            Text(
              'Request New',
              style: boldTextStyle.copyWith(color: AppColors.lightGreyColor),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTileUser() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 7),
      child: ElevatedButton(
        onPressed: () {},
        onHover: (value) {},
        style: ButtonStyle(
          elevation: WidgetStateProperty.all(0),
          padding: WidgetStateProperty.all(const EdgeInsets.all(15)),
          shape: WidgetStateProperty.all(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          )),
          backgroundColor: WidgetStateProperty.resolveWith(
            (Set<WidgetState> states) {
              if (states.contains(WidgetState.hovered)) {
                return AppColors.blackColor;
              }
              return AppColors.blueColor;
            },
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/dev.png', width: 20),
            const SizedBox(width: 10),
            Text(
              'John Doe',
              style: boldTextStyle.copyWith(color: AppColors.whiteColor),
            ),
            const Spacer(),
            Container(
                padding: const EdgeInsets.symmetric(vertical: 5),
                decoration: const BoxDecoration(
                  color: AppColors.blueColor,
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                child: const Icon(Icons.more_vert,
                    color: AppColors.whiteColor, size: 20))
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(
      String title, String icon, String selectedIcon, int index) {
    return Obx(
      () => InkWell(
        hoverColor: AppColors.hoverColor,
        onHover: (value) {
          controller.isHover[index].value = value;
        },
        onTap: () => controller.selectedIndex.value = index,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          margin: const EdgeInsets.symmetric(vertical: 7),
          decoration: BoxDecoration(
              color: controller.isHover[index].value
                  ? AppColors.hoverColor
                  : (controller.selectedIndex.value == index
                      ? AppColors.blueColor
                      : Colors.transparent),
              borderRadius: const BorderRadius.all(Radius.circular(10))),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                  controller.selectedIndex.value == index ? selectedIcon : icon,
                  width: 20),
              const SizedBox(width: 10),
              Text(
                title,
                style: boldTextStyle.copyWith(
                    color: controller.selectedIndex.value == index
                        ? AppColors.whiteColor
                        : AppColors.lightGreyColor),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitleListTile(String title) {
    return Row(
      children: [
        Expanded(
            child: Container(
                margin: const EdgeInsets.only(right: 25),
                child:
                    const Divider(color: AppColors.borderColor, thickness: 2))),
        Text(
          title,
          style: boldTextStyle.copyWith(color: AppColors.lightGreyColor),
        ),
        Expanded(
            child: Container(
                margin: const EdgeInsets.only(left: 25),
                child:
                    const Divider(color: AppColors.borderColor, thickness: 2))),
      ],
    );
  }
}
