import 'package:dri0_app/app/initial_bindings/initial_bindings.dart';
import 'package:dri0_app/app/login_selector/login_selector_page.dart';
import 'package:dri0_app/app/navigation/main_navigation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialBinding: InitialBinding(),
      home: const LoginSelectionView(),
    );
  }
}
