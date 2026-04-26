import 'package:get/get.dart';

import 'package:local_market/controller/controller_getx.dart';

class GetxBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ControllerGetx());
  }
}
