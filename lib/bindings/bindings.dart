
import 'package:get/get.dart';
import 'package:gotogether/utils/NetworkManager.dart';

class bindings extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put(NetworkManager());
  }

}
