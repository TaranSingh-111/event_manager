import 'package:event_manager/features/auth/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'dart:ui';
class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final AuthController auth = Get.find();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Obx((){
      if (auth.status.value == AuthStatus.loading) {
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      }
      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.purple,
                    Colors.blue
                  ]
              )
          ),
          child: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    flex: 3,
                    child: Lottie.asset(
                      'assets/Dots dancing.json',
                      fit: BoxFit.contain,
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(32),
                        topRight: Radius.circular(32),
                        bottomLeft: Radius.circular(32),
                        bottomRight: Radius.circular(32),
                      ),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                      child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Login',
                                    style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green,
                                    ),
                                  ),

                                  const SizedBox(height: 24,),

                                  Obx(() => Row(
                                    children: UserRole.values.map((role){
                                      final isSelected = auth.selectedRole.value == role;
                                      return Expanded(
                                        child: GestureDetector(
                                            onTap: () => auth.setRole(role),
                                            child: AnimatedContainer(
                                                duration: const Duration(milliseconds: 300),
                                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                                padding: const EdgeInsets.symmetric(vertical: 10),
                                                decoration: BoxDecoration(


                                                  borderRadius: BorderRadius.circular(12),
                                                  boxShadow: isSelected
                                                      ? [
                                                    BoxShadow(
                                                      color: Colors.white.withOpacity(0.5),
                                                      blurRadius: 4,
                                                      offset:  const Offset(0, 4),
                                                    )
                                                  ]
                                                      : [],
                                                ),
                                                child: Text(
                                                  role.name.capitalizeFirst!,
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color: isSelected ? Colors.black : Colors.grey,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 13,
                                                  ),
                                                )
                                            )
                                        ),
                                      );
                                    }).toList(),
                                  )),

                                  const SizedBox(height: 24,),

                                  TextField(
                                    controller: usernameController,
                                    decoration: InputDecoration(
                                      labelText: 'Username',
                                      prefixIcon: const Icon(Icons.person_outline,
                                          color: Color(0xFF6A11CB)),
                                      filled: true,
                                      fillColor: Colors.grey.shade50,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(14),
                                        borderSide: BorderSide.none,
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(14),
                                        borderSide: const BorderSide(
                                            color: Color(0xFF6A11CB), width: 1.5),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 16),

                                  TextField(
                                    controller: passwordController,
                                    obscureText: true,
                                    decoration: InputDecoration(
                                      labelText: 'Password',
                                      prefixIcon: const Icon(Icons.lock_outline,
                                          color: Color(0xFF6A11CB)),
                                      filled: true,
                                      fillColor: Colors.grey.shade50,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(14),
                                        borderSide: BorderSide.none,
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(14),
                                        borderSide: const BorderSide(
                                            color: Color(0xFF6A11CB), width: 1.5),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 28,),

                                  Obx(() => SizedBox(
                                    width: double.infinity,
                                    height: 54,
                                    child: ElevatedButton(
                                      onPressed: auth.status.value == AuthStatus.loading
                                          ? null
                                          : () => auth.login(
                                        usernameController.text,
                                        passwordController.text,
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.greenAccent,
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(16)
                                        ),
                                        elevation: 4,
                                      ),
                                      child: auth.status.value == AuthStatus.loading
                                          ? const CircularProgressIndicator(
                                          color: Colors.white)
                                          : const Text(
                                          'Login',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          )
                                      ),
                                    ),
                                  ))
                                ],
                              )
                          )
                      ),
                    ),
                  ),
                  SizedBox(height: 120,)
                ],
              )
          ),
        ),
      );
    });
  }
}
