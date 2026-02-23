import 'package:event_manager/features/admin/admin_controller.dart';
import 'package:event_manager/features/attender/attender_controller.dart';
import 'package:event_manager/features/auth/auth_controller.dart';
import 'package:event_manager/features/organiser/organiser_controller.dart';
import 'package:get/get.dart';

class AppBindings extends Bindings{
  @override
  void dependencies(){
    Get.put(AuthController(), permanent: true);
    Get.put(AdminController(), permanent: true);
    Get.put(OrganiserController(), permanent: true);
    Get.put(AttenderController(), permanent: true);
  }
}