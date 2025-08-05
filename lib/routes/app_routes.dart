import 'package:get/get.dart';
import 'package:kishan_practicle/color_code/bindings/color_bindings.dart';
import 'package:kishan_practicle/color_code/color_screen.dart';
import 'package:kishan_practicle/dashboard/bindings/dashboard_bindings.dart';
import 'package:kishan_practicle/dashboard/dashboard_screen.dart';
import 'package:kishan_practicle/splash/splash_screen.dart';

class AppRoutes {
  static const String dashBoard = '/dashboard';
  static const String splash = '/';
  static const String colorScreen = '/colorScreen';

  static List<GetPage> pages = [
    GetPage(name: dashBoard, page: () => DashboardScreen(), binding: DashboardBindings()),
    GetPage(name: colorScreen, page: () => ColorScreen(), binding: ColorBindings()),
    GetPage(name: splash, page: () => SplashScreen()),
  ];
}
