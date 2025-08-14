import 'package:favorite_app/Controllers/favcontoler.dart';
import 'package:get/get.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
   
    Get.lazyPut<UserController>(() => UserController());
  }
}
