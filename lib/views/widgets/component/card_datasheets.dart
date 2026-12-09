import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/utils/constants/app_theme_text.dart';
import 'package:flutter/material.dart';

class CardDatasheets extends StatelessWidget {
  const CardDatasheets({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (MediaQuery.of(context).size.width),
      height: MediaQuery.of(context).size.height * 0.7,
      padding: const EdgeInsets.fromLTRB(20, 20, 30, 30),
      decoration: BoxDecoration(
        color: AppColors.blackColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.blackColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            margin: const EdgeInsets.only(bottom: 15),
            decoration: BoxDecoration(
              color: AppColors.blueColor,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Text(
              'Actuators',
              style: boldTextStyle.copyWith(color: AppColors.whiteColor),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Object\'s Name',
                      style: boldTextStyle.copyWith(
                          color: AppColors.lightGreyColor),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Application\'s Name | Serial\'s Number Device',
                      style: boldTextStyle.copyWith(
                          color: AppColors.lightGreyColor, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Object\'s Model Device',
                    style:
                        boldTextStyle.copyWith(color: AppColors.lightGreyColor),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Manufacturer Devices',
                    style: boldTextStyle.copyWith(
                        color: AppColors.lightGreyColor, fontSize: 12),
                  ),
                ],
              ),
              Container(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  margin: const EdgeInsets.only(left: 20),
                  decoration: const BoxDecoration(
                    color: AppColors.greyColor,
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                  child: const Icon(Icons.more_vert,
                      color: AppColors.lightGreyColor, size: 20))
            ],
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Item',
                        style: extraboldTextStyle.copyWith(
                            color: AppColors.headerColor, fontSize: 12)),
                    const SizedBox(height: 10),
                    Text('Key Datasheet\'s',
                        style: extraboldTextStyle.copyWith(
                            color: AppColors.lightGreyColor, fontSize: 12)),
                  ],
                ),
              ),
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Value',
                        style: extraboldTextStyle.copyWith(
                            color: AppColors.headerColor, fontSize: 12)),
                    const SizedBox(height: 10),
                    Text('Value Datasheet\'s',
                        style: extraboldTextStyle.copyWith(
                            color: AppColors.lightGreyColor, fontSize: 12)),
                  ],
                ),
              ),
              Expanded(
                flex: 6,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Operational Data',
                        style: extraboldTextStyle.copyWith(
                            color: AppColors.lightGreyColor, fontSize: 16)),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Date',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.headerColor,
                                    fontSize: 12)),
                            const SizedBox(height: 10),
                            Text('2024-10-31',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.lightGreyColor,
                                    fontSize: 12)),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Current',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.headerColor,
                                    fontSize: 12)),
                            const SizedBox(height: 10),
                            Text('58 A',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.lightGreyColor,
                                    fontSize: 12)),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Voltage',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.headerColor,
                                    fontSize: 12)),
                            const SizedBox(height: 10),
                            Text('440 V',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.lightGreyColor,
                                    fontSize: 12)),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Power',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.headerColor,
                                    fontSize: 12)),
                            const SizedBox(height: 10),
                            Text('29.5 kW',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.lightGreyColor,
                                    fontSize: 12)),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Runtime',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.headerColor,
                                    fontSize: 12)),
                            const SizedBox(height: 10),
                            Text('1000 Hours',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.lightGreyColor,
                                    fontSize: 12)),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Vibration',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.headerColor,
                                    fontSize: 12)),
                            const SizedBox(height: 10),
                            Text('2.1 m/s \u00B2',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.lightGreyColor,
                                    fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    Text('Fault History',
                        style: extraboldTextStyle.copyWith(
                            color: AppColors.lightGreyColor, fontSize: 16)),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Date',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.headerColor,
                                    fontSize: 12)),
                            const SizedBox(height: 10),
                            Text('2024-10-31',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.lightGreyColor,
                                    fontSize: 12)),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Description',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.headerColor,
                                    fontSize: 12)),
                            const SizedBox(height: 10),
                            Text('Description',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.lightGreyColor,
                                    fontSize: 12)),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Duration(m)',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.headerColor,
                                    fontSize: 12)),
                            const SizedBox(height: 10),
                            Text('440',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.lightGreyColor,
                                    fontSize: 12)),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Action',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.headerColor,
                                    fontSize: 12)),
                            const SizedBox(height: 10),
                            Text('Stop',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.lightGreyColor,
                                    fontSize: 12)),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('By',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.headerColor,
                                    fontSize: 12)),
                            const SizedBox(height: 10),
                            Text('Stop',
                                style: extraboldTextStyle.copyWith(
                                    color: AppColors.lightGreyColor,
                                    fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    Text('Maintenance Schedule',
                        style: extraboldTextStyle.copyWith(
                            color: AppColors.lightGreyColor, fontSize: 16)),
                    const SizedBox(height: 15),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Item',
                                  style: extraboldTextStyle.copyWith(
                                      color: AppColors.headerColor,
                                      fontSize: 12)),
                              const SizedBox(height: 10),
                              Text('Initial Date',
                                  style: extraboldTextStyle.copyWith(
                                      color: AppColors.lightGreyColor,
                                      fontSize: 12)),
                              const SizedBox(height: 10),
                              Text('Lubrication Schedule',
                                  style: extraboldTextStyle.copyWith(
                                      color: AppColors.lightGreyColor,
                                      fontSize: 12)),
                              const SizedBox(height: 10),
                              Text('Interval',
                                  style: extraboldTextStyle.copyWith(
                                      color: AppColors.lightGreyColor,
                                      fontSize: 12)),
                              const SizedBox(height: 10),
                              Text('Recommended Spare Parts',
                                  style: extraboldTextStyle.copyWith(
                                      color: AppColors.lightGreyColor,
                                      fontSize: 12)),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Value',
                                  style: extraboldTextStyle.copyWith(
                                      color: AppColors.headerColor,
                                      fontSize: 12)),
                              const SizedBox(height: 10),
                              Text('2024-10-31',
                                  style: extraboldTextStyle.copyWith(
                                      color: AppColors.lightGreyColor,
                                      fontSize: 12)),
                              const SizedBox(height: 10),
                              Text('Every 6 months',
                                  style: extraboldTextStyle.copyWith(
                                      color: AppColors.lightGreyColor,
                                      fontSize: 12)),
                              const SizedBox(height: 10),
                              Text('5 Months',
                                  style: extraboldTextStyle.copyWith(
                                      color: AppColors.lightGreyColor,
                                      fontSize: 12)),
                              const SizedBox(height: 10),
                              Text('Bearing, Stator, Rotor',
                                  style: extraboldTextStyle.copyWith(
                                      color: AppColors.lightGreyColor,
                                      fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
