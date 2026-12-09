import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/views/widgets/layouts/header.dart';
import 'package:aitoma_scada/views/widgets/screens/dashboard_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.blackColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Header(
                title: 'Dashboard',
              ),
              DashboardWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
