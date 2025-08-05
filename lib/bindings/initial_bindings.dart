import 'package:get/get.dart';
import 'package:kishan_practicle/services/api_service.dart';

class InitailBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ApiService());
  }
}
