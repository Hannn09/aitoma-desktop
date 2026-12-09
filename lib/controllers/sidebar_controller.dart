import 'package:aitoma_scada/views/pages/datasheets/datasheets_screen.dart';
import 'package:aitoma_scada/views/pages/devices/devices_screen.dart';
import 'package:aitoma_scada/views/pages/home/home_screen.dart';
import 'package:aitoma_scada/views/pages/incidents/incident_screen.dart';
import 'package:get/get.dart';

class SidebarController extends GetxController {
  RxInt selectedIndex = 0.obs;

  //List item hovering
  List<RxBool> isHover = List.generate(4, (_) => false.obs);

  var pages = const [
    HomeScreen(),
    DevicesScreen(),
    DatasheetsScreen(),
    IncidentScreen()
  ];
}
