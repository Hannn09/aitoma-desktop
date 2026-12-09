import 'package:aitoma_scada/utils/constants/app_colors.dart';
import 'package:aitoma_scada/utils/constants/app_theme_text.dart';
import 'package:aitoma_scada/views/widgets/layouts/header.dart';
import 'package:flutter/material.dart';

class IncidentScreen extends StatefulWidget {
  const IncidentScreen({super.key});

  @override
  State<IncidentScreen> createState() => _IncidentScreenState();
}

class _IncidentScreenState extends State<IncidentScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.blackColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Header(
                  title: 'Incidents',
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
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                                    'Add Incident',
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
                      _buildTableIncident()
                    ],
                  ),
                ),
              ],
            ),
          ),
        ));
  }

  Widget _buildTableIncident() {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.all(16.0),
      child: DataTable(
        columnSpacing: 2,
        border: const TableBorder(
            horizontalInside: BorderSide(
          width: 1.8,
          color: AppColors.blackColor,
        )),
        columns: [
          DataColumn(label: Container()),
          DataColumn(
              label: Container(
                  width: 120,
                  child: Text('Incident',
                      style: mediumTextStyle.copyWith(
                          color: AppColors.headerColor, fontSize: 12)))),
          DataColumn(
              label: SizedBox(
                  width: 200,
                  child: Text('Description',
                      style: mediumTextStyle.copyWith(
                          color: AppColors.headerColor, fontSize: 12)))),
          DataColumn(
              label: SizedBox(
                  width: 100,
                  child: Text('Location',
                      style: mediumTextStyle.copyWith(
                          color: AppColors.headerColor, fontSize: 12)))),
          DataColumn(
              label: Container(
                  width: 150,
                  child: Text('Time',
                      style: mediumTextStyle.copyWith(
                          color: AppColors.headerColor, fontSize: 12)))),
          DataColumn(
              label: SizedBox(
                  width: 100,
                  child: Text('Action',
                      style: mediumTextStyle.copyWith(
                          color: AppColors.headerColor, fontSize: 12)))),
        ],
        rows: [
          DataRow(cells: [
            DataCell(Container(
                width: 10,
                child: Text('1',
                    style: boldTextStyle.copyWith(
                        color: AppColors.lightGreyColor, fontSize: 12)))),
            DataCell(SizedBox(
                width: 150,
                child: Text('Incident\'s Example',
                    style: boldTextStyle.copyWith(
                        color: AppColors.lightGreyColor, fontSize: 12)))),
            DataCell(SizedBox(
                width: 200,
                child: Text('Temperature exceded',
                    style: boldTextStyle.copyWith(
                        color: AppColors.lightGreyColor, fontSize: 12)))),
            DataCell(SizedBox(
                width: 100,
                child: Text('Surabaya',
                    style: boldTextStyle.copyWith(
                        color: AppColors.lightGreyColor, fontSize: 12)))),
            DataCell(Container(
                width: 150,
                child: Text('31-9-2024 1:35',
                    style: boldTextStyle.copyWith(
                        color: AppColors.lightGreyColor, fontSize: 12)))),
            DataCell(Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {},
                  child: Container(
                    margin: const EdgeInsets.only(right: 5),
                    padding:
                        const EdgeInsets.symmetric(vertical: 7, horizontal: 10),
                    decoration: BoxDecoration(
                        color: AppColors.blackColor,
                        borderRadius: BorderRadius.circular(8)),
                    child: Image.asset('assets/icon/ic_document_export.png',
                        width: 15),
                  ),
                ),
                InkWell(
                  onTap: () {},
                  child: Container(
                    margin: const EdgeInsets.only(right: 5),
                    padding:
                        const EdgeInsets.symmetric(vertical: 7, horizontal: 10),
                    decoration: BoxDecoration(
                        color: AppColors.successColor,
                        borderRadius: BorderRadius.circular(8)),
                    child:
                        Image.asset('assets/icon/ic_edit_black.png', width: 15),
                  ),
                ),
                InkWell(
                  onTap: () {},
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 7, horizontal: 10),
                    decoration: BoxDecoration(
                        color: AppColors.errorColor,
                        borderRadius: BorderRadius.circular(8)),
                    child: Image.asset('assets/icon/ic_delete_black.png',
                        width: 15),
                  ),
                ),
              ],
            )),
          ]),
        ],
      ),
    );
  }
}
