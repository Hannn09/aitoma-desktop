import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/utils/constants/app_theme_text.dart';
import 'package:aitoma_scada/views/widgets/component/card_datasheets.dart';
import 'package:aitoma_scada/views/widgets/layouts/header.dart';
import 'package:flutter/material.dart';

class DatasheetsScreen extends StatefulWidget {
  const DatasheetsScreen({super.key});

  @override
  State<DatasheetsScreen> createState() => _DatasheetsScreenState();
}

class _DatasheetsScreenState extends State<DatasheetsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.blackColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Header(
                  title: 'Datasheets',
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
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                              style: ButtonStyle(
                                elevation: WidgetStateProperty.all(0),
                                backgroundColor:
                                    WidgetStateProperty.resolveWith(
                                  (Set<WidgetState> states) {
                                    if (states.contains(WidgetState.hovered)) {
                                      return AppColors.blackColor;
                                    }
                                    return AppColors.blueColor;
                                  },
                                ),
                                shape: WidgetStateProperty.all(
                                    RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                )),
                              ),
                              onPressed: () {},
                              child: Row(
                                children: [
                                  const Icon(Icons.add,
                                      color: AppColors.whiteColor),
                                  const SizedBox(width: 10),
                                  Text(
                                    'Add Datasheet',
                                    style: boldTextStyle.copyWith(
                                        color: AppColors.whiteColor),
                                  )
                                ],
                              )),
                          Row(
                            children: [
                              ElevatedButton(
                                  style: ButtonStyle(
                                    elevation: WidgetStateProperty.all(0),
                                    backgroundColor:
                                        WidgetStateProperty.resolveWith(
                                      (Set<WidgetState> states) {
                                        if (states
                                            .contains(WidgetState.hovered)) {
                                          return AppColors.blackColor;
                                        }
                                        return AppColors.blueColor;
                                      },
                                    ),
                                    shape: WidgetStateProperty.all(
                                        RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    )),
                                  ),
                                  onPressed: () {},
                                  child: Text(
                                    'Export Data',
                                    style: boldTextStyle.copyWith(
                                        color: AppColors.whiteColor),
                                  )),
                              const SizedBox(width: 10),
                              IconButton(
                                  onPressed: () {},
                                  icon: const Icon(Icons.more_vert,
                                      color: AppColors.lightGreyColor))
                            ],
                          )
                        ],
                      ),
                      const SizedBox(height: 30),
                      const CardDatasheets(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
