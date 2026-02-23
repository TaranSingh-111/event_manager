import 'package:event_manager/app/app_bindings.dart';
import 'package:event_manager/app/app_routes.dart';
import 'package:event_manager/screens/admin_screen.dart';
import 'package:event_manager/screens/attender_screen.dart';
import 'package:event_manager/screens/organiser_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:event_manager/screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Event App',
      initialBinding: AppBindings(),
      initialRoute: AppRoutes.login,
      builder: (context, child) {
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: child!,
          ),
        );
      },
      getPages: [
        GetPage(name: AppRoutes.login, page: () => LoginScreen()),
        GetPage(name: AppRoutes.admin, page: () => AdminScreen()),
        GetPage(name: AppRoutes.organiser, page: () => OrganiserScreen()),
        GetPage(name: AppRoutes.attender, page: () => AttenderScreen())
      ],
    );
  }
}
