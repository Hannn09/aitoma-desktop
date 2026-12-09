import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/utils/constants/app_theme_text.dart';
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final String? title;
  const Header({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      decoration: const BoxDecoration(color: AppColors.blackColor),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title ?? '',
            style: boldTextStyle.copyWith(
                fontSize: 16, color: AppColors.lightGreyColor),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset('assets/icon/ic_sun.png', width: 20),
              const SizedBox(width: 20),
              Image.asset('assets/icon/ic_language.png', width: 20),
              const SizedBox(width: 20),
              Image.asset('assets/icon/ic_notification.png', width: 20),
              const SizedBox(width: 20),
              ClipOval(
                child: SizedBox.fromSize(
                  size: const Size.fromRadius(20),
                  child: Image.asset('assets/images/avatar.png',
                      fit: BoxFit.cover),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
