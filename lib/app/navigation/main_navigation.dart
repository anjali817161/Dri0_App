import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modules/home/view/home_view.dart';
import '../modules/services/view/services_view.dart';
import '../modules/cart/view/cart_view.dart';
import '../modules/orders/view/orders_view.dart';
import '../bottomNavbar/bottom_navbar.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeView(),
    const ServicesView(),
    const CartView(),
    const OrderTrackingPage(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}
