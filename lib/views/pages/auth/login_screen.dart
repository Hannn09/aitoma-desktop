import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/utils/constants/app_theme_text.dart';
import 'package:aitoma_scada/utils/responsive.dart';
import 'package:aitoma_scada/views/pages/auth/register_screen.dart';
import 'package:aitoma_scada/views/pages/main/main_screen.dart';
import 'package:aitoma_scada/views/widgets/form/text_field_widget.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            if (isDesktop)
              Expanded(
                flex: 1,
                child: Container(
                  height: MediaQuery.of(context).size.height,
                  color: AppColors.blackColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.asset(
                            'assets/images/illustration_login.png',
                            width: MediaQuery.of(context).size.width * 0.35,
                            fit: BoxFit.fill,
                          ),
                          Positioned(
                            top: MediaQuery.of(context).size.height * 0.10,
                            left: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppColors.blueColor,
                              ),
                              child: Text(
                                'Artificial Intelligence',
                                style: boldTextStyle.copyWith(
                                    fontSize: 16, color: AppColors.whiteColor),
                              ),
                            ),
                          ),
                          Positioned(
                            top: MediaQuery.of(context).size.height * 0.30,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppColors.lightGreyColor,
                              ),
                              child: Text(
                                'Industry Otomation',
                                style: boldTextStyle.copyWith(
                                    fontSize: 16, color: AppColors.blackColor),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: MediaQuery.of(context).size.height * 0.17,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppColors.blueColor,
                              ),
                              child: Text(
                                'Universal System',
                                style: boldTextStyle.copyWith(
                                    fontSize: 16, color: AppColors.whiteColor),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.center,
                height: MediaQuery.of(context).size.height,
                color: AppColors.greyColor,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.1,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        alignment: Alignment.center,
                        margin: const EdgeInsets.only(bottom: 35),
                        child: Image.asset('assets/icon/icon.png',
                            width: 64, fit: BoxFit.cover),
                      ),
                      _buildBoldText('Welcome Back!'),
                      _buildRegularText('Email'),
                      const TextFieldWidget(hintName: 'user@domain.com'),
                      const SizedBox(height: 15),
                      _buildRegularText('Password'),
                      const TextFieldWidget(
                        hideText: true,
                        hintName: 'Keep Secret',
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 25),
                        width: MediaQuery.of(context).size.width,
                        height: 50,
                        child: ElevatedButton(
                            style: ButtonStyle(
                              elevation: WidgetStateProperty.all(0),
                              backgroundColor: WidgetStateProperty.resolveWith(
                                (Set<WidgetState> states) {
                                  if (states.contains(WidgetState.hovered)) {
                                    return AppColors.blackColor;
                                  }
                                  return AppColors.blueColor;
                                },
                              ),
                              shape: WidgetStateProperty.all(
                                  RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              )),
                            ),
                            onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const MainScreen())),
                            child: Text(
                              'Log In',
                              style: boldTextStyle.copyWith(
                                  color: AppColors.whiteColor),
                            )),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 10, bottom: 25),
                        width: MediaQuery.of(context).size.width,
                        height: 50,
                        child: ElevatedButton(
                            style: ButtonStyle(
                              elevation: WidgetStateProperty.all(0),
                              backgroundColor: WidgetStateProperty.resolveWith(
                                (Set<WidgetState> states) {
                                  if (states.contains(WidgetState.hovered)) {
                                    return AppColors.blackColor;
                                  }
                                  return AppColors.buttonColor;
                                },
                              ),
                              animationDuration:
                                  const Duration(milliseconds: 300),
                              shape: WidgetStateProperty.all(
                                  RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              )),
                            ),
                            onPressed: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/icon/ic_google.png',
                                  width: 12,
                                  fit: BoxFit.cover,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  'Login with Google',
                                  style: boldTextStyle.copyWith(
                                      color: AppColors.lightGreyColor),
                                ),
                              ],
                            )),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Don\'t have an account? ',
                            style: regularTextStyle.copyWith(
                                fontSize: 16, color: AppColors.lightGreyColor),
                          ),
                          InkWell(
                            onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const RegisterScreen())),
                            child: Text(
                              'Register',
                              style: boldTextStyle.copyWith(
                                  fontSize: 16,
                                  color: AppColors.lightGreyColor),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRegularText(String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: regularTextStyle.copyWith(
            fontSize: 16, color: AppColors.lightGreyColor),
      ),
    );
  }

  Widget _buildBoldText(String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Text(
        text,
        style: boldTextStyle.copyWith(
            fontSize: 24, color: AppColors.lightGreyColor),
      ),
    );
  }

  Widget _buildElevatedButton(Widget widget) {
    return ElevatedButton(onPressed: () {}, child: widget);
  }
}
