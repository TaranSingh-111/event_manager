import 'package:event_manager/app/app_routes.dart';
import 'package:event_manager/app/storage_service.dart';
import 'package:get/get.dart';

enum AuthStatus{initial, loading, success, error}
enum UserRole{admin, organiser, attender}

class AuthController extends GetxController{
  final status = AuthStatus.initial.obs;
  final username = ''.obs;
  final errorMessage = ''.obs;
  final selectedRole = UserRole.admin.obs;

  @override
  void onInit(){
    super.onInit();
    checkLogin();
  }

  void checkLogin() async {
    status.value = AuthStatus.loading;
    final loggedIn = await StorageService.isLoggedIn();
    if (loggedIn) {
      final savedUsername = await StorageService.getUsername();
      final savedRole = await StorageService.getRole();

      username.value = savedUsername ?? '';
      status.value = AuthStatus.success;
      _navigateByRole(savedRole ?? 'admin');
    }
    else {
      status.value = AuthStatus.initial;
    }
  }

  void login(String user, String password) async{
    status.value = AuthStatus.loading;
    await Future.delayed(const Duration(seconds: 2));
    username.value = user;
    status.value = AuthStatus.success;

    await StorageService.saveLogin(user, selectedRole.value.name);

    switch(selectedRole.value){
      case UserRole.admin:
        Get.offAllNamed(AppRoutes.admin);
        break;
      case UserRole.organiser:
        Get.offAllNamed(AppRoutes.organiser);
        break;
      case UserRole.attender:
        Get.offAllNamed(AppRoutes.attender);
        break;
    }
  }

  void logout() async{
    await StorageService.clearLogin();
    status.value = AuthStatus.initial;
    username.value = '';
    Get.offAllNamed(AppRoutes.login);
  }

  void setRole(UserRole role){
    selectedRole.value = role;
  }

  void _navigateByRole(String role) {
    switch (role) {
      case 'admin':
        Get.offAllNamed(AppRoutes.admin);
        break;
      case 'organiser':
        Get.offAllNamed(AppRoutes.organiser);
        break;
      case 'attender':
        Get.offAllNamed(AppRoutes.attender);
        break;
    }
  }
}