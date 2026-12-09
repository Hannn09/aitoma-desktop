import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/utils/constants/app_theme_text.dart';
import 'package:aitoma_scada/utils/responsive.dart';
import 'package:aitoma_scada/views/pages/auth/login_screen.dart';
import 'package:aitoma_scada/views/widgets/form/text_field_widget.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool isChecked = false;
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
                                      fontSize: 16,
                                      color: AppColors.whiteColor),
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
                                      fontSize: 16,
                                      color: AppColors.blackColor),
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
                                      fontSize: 16,
                                      color: AppColors.whiteColor),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            Expanded(
              flex: 1,
              child: Container(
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
                        height: 45,
                        margin: const EdgeInsets.only(bottom: 20),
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
                            shape:
                                WidgetStateProperty.all(RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            )),
                          ),
                          onPressed: () {},
                          child: Text(
                            'Back',
                            style: boldTextStyle.copyWith(
                                color: AppColors.lightGreyColor),
                          ),
                        ),
                      ),
                      _buildRegularText('Name'),
                      const TextFieldWidget(hintName: 'John Doe'),
                      const SizedBox(height: 15),
                      _buildRegularText('Email'),
                      const TextFieldWidget(hintName: 'user@domain.com'),
                      const SizedBox(height: 15),
                      _buildRegularText('Password'),
                      const TextFieldWidget(
                          hintName: 'Keep Secret', hideText: true),
                      const SizedBox(height: 15),
                      _buildRegularText('Confirm Password'),
                      const TextFieldWidget(
                          hintName: 'Keep Secret', hideText: true),
                      const SizedBox(height: 20),
                      _customCheckboxWidget(),
                      Container(
                        margin: const EdgeInsets.only(top: 25, bottom: 25),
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
                            onPressed: () {},
                            child: Text(
                              'Register',
                              style: boldTextStyle.copyWith(
                                  color: AppColors.whiteColor),
                            )),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Have an account? ',
                            style: regularTextStyle.copyWith(
                                fontSize: 16, color: AppColors.lightGreyColor),
                          ),
                          InkWell(
                            onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const LoginScreen())),
                            child: Text(
                              'Login',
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

  Widget _customCheckboxWidget() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          setState(() {
            isChecked = !isChecked;
          });
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Show Password',
              style: boldTextStyle.copyWith(
                color: AppColors.lightGreyColor,
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                border: Border.all(
                  color: isChecked
                      ? AppColors.blueColor
                      : AppColors.lightGreyColor,
                  width: 2,
                ),
                color: isChecked ? AppColors.blueColor : Colors.transparent,
              ),
              child: isChecked
                  ? const Icon(
                      Icons.check,
                      size: 16.0,
                      color: Colors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
