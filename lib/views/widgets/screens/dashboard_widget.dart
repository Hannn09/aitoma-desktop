import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/utils/constants/app_theme_text.dart';
import 'package:flutter/material.dart';

class DashboardWidget extends StatefulWidget {
  const DashboardWidget({super.key});

  @override
  State<DashboardWidget> createState() => _DashboardWidgetState();
}

class _DashboardWidgetState extends State<DashboardWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height,
      padding: const EdgeInsets.all(25),
      decoration: const BoxDecoration(
        color: AppColors.greyColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _cardDashboard(0, 'Incidents\nThis weeks'),
              const SizedBox(width: 20),
              _cardDashboard(5, 'Devices\nOnline'),
              const SizedBox(width: 20),
              _cardDashboard(6, 'Sensors\nOffline'),
              const SizedBox(width: 20),
              _cardDashboard(6, 'Actuators\nOffline'),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              _cardTemperature(
                  Text('Temperature',
                      style: boldTextStyle.copyWith(
                          color: AppColors.lightGreyColor, fontSize: 12)),
                  1),
              const SizedBox(width: 20),
              _cardTemperature(
                  Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset('assets/icon/ic_incident_outline.png',
                              width: 12),
                          const SizedBox(width: 5),
                          Text('Incidents',
                              style: boldTextStyle.copyWith(
                                  color: AppColors.lightGreyColor,
                                  fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 30),
                      Text(
                        'Incidents Not Found',
                        style: boldTextStyle.copyWith(
                            color: AppColors.secondaryColor, fontSize: 16),
                      )
                    ],
                  ),
                  2),
              const SizedBox(width: 20),
              _cardTemperature(
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset('assets/icon/ic_location.png', width: 12),
                      const SizedBox(width: 10),
                      Text('Location',
                          style: boldTextStyle.copyWith(
                              color: AppColors.lightGreyColor, fontSize: 12)),
                    ],
                  ),
                  1),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              _cardTemperature(
                  Center(
                    child: Text(
                      'Sensors Not Found',
                      style: boldTextStyle.copyWith(
                          color: AppColors.secondaryColor, fontSize: 16),
                    ),
                  ),
                  3),
              const SizedBox(width: 20),
              _cardTemperature(Container(), 3),
              const SizedBox(width: 20),
              Expanded(flex: 2, child: Container())
            ],
          ),
        ],
      ),
    );
  }

  Widget _cardDashboard(int total, String title) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
        decoration: const BoxDecoration(
          color: AppColors.blackColor,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(total.toString(),
                    style: boldTextStyle.copyWith(
                        fontSize: 35, color: AppColors.lightGreyColor)),
                const SizedBox(width: 10),
                Text(title,
                    style: regularTextStyle.copyWith(
                        color: AppColors.lightGreyColor, fontSize: 12))
              ],
            ),
            Image.asset('assets/icon/ic_share.png', width: 18),
          ],
        ),
      ),
    );
  }

  Widget _cardTemperature(Widget? widget, int? flex) {
    return Expanded(
      flex: flex ?? 1,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.2,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        decoration: const BoxDecoration(
          color: AppColors.blackColor,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('John Doe',
                style: mediumTextStyle.copyWith(
                    color: AppColors.secondaryColor, fontSize: 12)),
            const SizedBox(height: 10),
            widget ?? Container()
          ],
        ),
      ),
    );
  }
}
