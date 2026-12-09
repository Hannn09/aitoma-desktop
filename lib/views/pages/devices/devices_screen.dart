import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/views/widgets/component/card_devices.dart';
import 'package:aitoma_scada/views/widgets/layouts/header.dart';
import 'package:flutter/material.dart';

class DevicesScreen extends StatefulWidget {
  const DevicesScreen({super.key});

  @override
  State<DevicesScreen> createState() => _DevicesScreenState();
}

class _DevicesScreenState extends State<DevicesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        elevation: 0,
        backgroundColor: AppColors.blueColor,
        child: const Icon(Icons.add, color: AppColors.whiteColor),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Header(
                title: 'Devices (5)',
              ),
              Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  padding: const EdgeInsets.all(25),
                  decoration: const BoxDecoration(
                    color: AppColors.greyColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                    ),
                  ),
                  child: Wrap(
                    runSpacing: 10,
                    spacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.start,
                    children: List.generate(4, (index) => const CardDevices()),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
