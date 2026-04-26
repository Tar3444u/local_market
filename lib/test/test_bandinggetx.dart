import 'package:get/get.dart';
import 'package:local_market/test/test_controllergetx.dart';
class TestBandingGetX extends Bindings {
  @override
  void dependencies(){
    Get.lazyPut(()=>TestControllergetx());
  }
  
}