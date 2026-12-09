import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/utils/constants/app_theme_text.dart';
import 'package:flutter/material.dart';

class CardDevices extends StatelessWidget {
  const CardDevices({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (MediaQuery.of(context).size.width) / 4,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: AppColors.blackColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: AppColors.lightGreyColor,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text(
                  'hayago',
                  maxLines: 1,
                  style: boldTextStyle.copyWith(color: AppColors.blackColor),
                ),
              ),
              const Icon(Icons.more_vert, color: AppColors.lightGreyColor)
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Device 1',
            style: boldTextStyle.copyWith(
                fontSize: 16, color: AppColors.lightGreyColor),
          ),
          const SizedBox(height: 10),
          Text(
            'Location System',
            style: mediumTextStyle.copyWith(
                fontSize: 12, color: AppColors.secondaryColor),
          ),
          const SizedBox(height: 5),
          Text(
            '1 Actuators 10 Sensors',
            style: boldTextStyle.copyWith(
                fontSize: 12, color: AppColors.lightGreyColor),
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '26/10/2024 23.18',
                style: mediumTextStyle.copyWith(
                    fontSize: 12, color: AppColors.secondaryColor),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(Icons.battery_full,
                      color: AppColors.secondaryColor, size: 18),
                  Text(
                    '00%',
                    style:
                        boldTextStyle.copyWith(color: AppColors.secondaryColor),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
