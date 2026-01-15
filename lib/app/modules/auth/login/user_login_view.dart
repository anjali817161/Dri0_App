import 'package:dri0_app/app/navigation/main_navigation.dart';
import 'package:dri0_app/app/theme/app_theme.dart';
import 'package:dri0_app/app/vendor/vendor_home/view/vendor_home_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserLoginView extends StatelessWidget {
  const UserLoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
  body: Center(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
           Text("User Login", style: TextStyle(color: AppColors.darkGold, fontWeight: FontWeight.w900, fontSize: 40),),
           const SizedBox(height: 20),

          TextField(
            decoration: const InputDecoration(
              hintText: "User Email / Phone",
              prefixIcon: Icon(Icons.store),
            ),
          ),

          const SizedBox(height: 14),

          TextField(
            obscureText: true,
            decoration: const InputDecoration(
              hintText: "Password",
              prefixIcon: Icon(Icons.lock),
            ),
          ),

          const SizedBox(height: 24),

          ElevatedButton(
            onPressed: () {
              Get.offAll(() => const MainNavigation());
            },
            child: const Text("Login"),
          ),
        ],
      ),
    ),
  ),
    );
  }
}
