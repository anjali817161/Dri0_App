// vendor_dashboard_view.dart
import 'package:dri0_app/app/modules/cart/controller/cart_controller.dart';
import 'package:dri0_app/app/vendor/order_details/vendor_order_details_view.dart';
import 'package:dri0_app/app/vendor/vendor_orders/vendors_order_view.dart';
import 'package:dri0_app/app/vendor/vendor_profile/view/vendor_profile_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../../theme/app_theme.dart';
import 'package:get/get.dart';

class VendorDashboardView extends StatefulWidget {
  const VendorDashboardView({super.key});

  @override
  State<VendorDashboardView> createState() => _VendorDashboardViewState();
}

class _VendorDashboardViewState extends State<VendorDashboardView> {
  final cart = Get.put(CartController());
  int _selectedTimeFilter = 0; // 0: Today, 1: Week, 2: Month
  final List<String> _timeFilters = ["Today", "This Week", "This Month"];
  
  // Mock data
  final Map<String, dynamic> _dashboardStats = {
    'totalOrders': 156,
    'completedOrders': 124,
    'pendingPickups': 8,
    'cancelledOrders': 5,
    'totalRevenue': 89450,
    'averageRating': 4.7,
    'newCustomers': 12,
  };
  
  final List<Map<String, dynamic>> _recentOrders = [
    {
      'id': 'ORD784512',
      'customer': 'Rahul Sharma',
      'time': DateTime.now().subtract(const Duration(minutes: 15)),
      'amount': 1249,
      'status': 'ready',
      'items': 3,
    },
    {
      'id': 'ORD784513',
      'customer': 'Priya Singh',
      'time': DateTime.now().subtract(const Duration(minutes: 30)),
      'amount': 899,
      'status': 'preparing',
      'items': 2,
    },
    {
      'id': 'ORD784514',
      'customer': 'Amit Patel',
      'time': DateTime.now().subtract(const Duration(minutes: 45)),
      'amount': 649,
      'status': 'confirmed',
      'items': 2,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good ${_getGreeting()},",
              style: TextStyle(
                fontSize: 14,
                color: AppColors.grey,
              ),
            ).animate().fadeIn(delay: 200.ms),
            const Text(
              "Rajesh Kumar",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(delay: 300.ms),
          ],
        ),
        actions: [
         
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.notifications_outlined),
                Positioned(
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                    child: const Text(
                      "3",
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            onPressed: _showNotifications,
          ).animate().fadeIn(delay: 400.ms),
          IconButton(
            icon: const CircleAvatar(
              backgroundColor: AppColors.gold,
              child: Icon(Icons.person, color: AppColors.black),
            ),
            onPressed: _showProfile,
          ).animate().fadeIn(delay: 500.ms),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshDashboard,
        backgroundColor: AppColors.black,
        color: AppColors.gold,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  /// Time Filter
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: List.generate(_timeFilters.length, (index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(_timeFilters[index]),
                            selected: _selectedTimeFilter == index,
                            selectedColor: AppColors.gold,
                            labelStyle: TextStyle(
                              color: _selectedTimeFilter == index
                                  ? AppColors.black
                                  : AppColors.white,
                            ),
                            onSelected: (selected) {
                              setState(() => _selectedTimeFilter = index);
                            },
                          ),
                        );
                      }),
                    ),
                  ),

                  /// Stats Cards
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      childAspectRatio: 1.2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      children: [
                        _DashboardStatCard(
                          title: "Total Orders",
                          value: _dashboardStats['totalOrders'].toString(),
                          icon: Icons.shopping_bag_rounded,
                          color: Colors.blue,
                          trend: "+12%",
                          onTap: () {},
                        ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.1),
                        _DashboardStatCard(
                          title: "Completed",
                          value: _dashboardStats['completedOrders'].toString(),
                          icon: Icons.check_circle_rounded,
                          color: Colors.green,
                          trend: "+8%",
                          onTap: () {},
                        ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.1),
                        _DashboardStatCard(
                          title: "Pending Pickups",
                          value: _dashboardStats['pendingPickups'].toString(),
                          icon: Icons.access_time_rounded,
                          color: Colors.orange,
                          trend: "-2%",
                          onTap: () {},
                        ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.1),
                        _DashboardStatCard(
                          title: "Total Revenue",
                          value: "₹${_dashboardStats['totalRevenue']}",
                          icon: Icons.currency_rupee_rounded,
                          color: AppColors.gold,
                          trend: "+15%",
                          onTap: () {},
                        ).animate().fadeIn(delay: 900.ms).slideY(begin: 0.1),
                      ],
                    ),
                  ),

                  /// Performance Overview
                  _PerformanceOverview(stats: _dashboardStats)
                    .animate().fadeIn(delay: 1000.ms),

                  /// Recent Orders Header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Recent Orders",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Get.to(() =>  VendorOrdersView()),
                          child: Row(
                            children: [
                              Text(
                                "View All",
                                style: TextStyle(color: AppColors.gold),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.arrow_forward_rounded, size: 16),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 1100.ms),
                ],
              ),
            ),

            /// Recent Orders List
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final order = _recentOrders[index];
                  return _RecentOrderCard(order: order)
                    .animate()
                    .fadeIn(delay: (1200 + index * 100).ms)
                    .slideX(begin: 0.1);
                },
                childCount: _recentOrders.length,
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),

      /// Bottom Navigation Bar
      bottomNavigationBar: _BottomNavBar(),

      /// Floating Action Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createNewOrder,
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.black,
        icon: const Icon(Icons.add_rounded),
        label: const Text("New Order"),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Morning';
    if (hour < 17) return 'Afternoon';
    return 'Evening';
  }

  Future<void> _refreshDashboard() async {
    await Future.delayed(Duration(seconds: 1));
    setState(() {});
  }

  void _showNotifications() {
    Get.bottomSheet(
      Container(
        height: 400,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.black,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          border: Border.all(color: AppColors.gold.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            const Text(
              "Notifications",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  _NotificationItem(
                    title: "New Order Received",
                    subtitle: "Order #ORD784515",
                    time: "5 min ago",
                    isUnread: true,
                  ),
                  _NotificationItem(
                    title: "Pickup Completed",
                    subtitle: "Order #ORD784512 picked up",
                    time: "30 min ago",
                    isUnread: true,
                  ),
                  _NotificationItem(
                    title: "Customer Review",
                    subtitle: "Rahul Sharma rated 5 stars",
                    time: "2 hours ago",
                    isUnread: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showProfile() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.black,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          border: Border.all(color: AppColors.gold.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundColor: AppColors.gold,
              child: Icon(Icons.person, size: 40, color: AppColors.black),
            ),
            const SizedBox(height: 16),
            const Text(
              "Rajesh Kumar",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Restaurant Owner",
              style: TextStyle(color: AppColors.gold),
            ),
            const SizedBox(height: 20),
            _ProfileMenuItem(
              icon: Icons.settings,
              label: "Settings",
              onTap: () {},
            ),
            _ProfileMenuItem(
              icon: Icons.business,
              label: "My Restaurant",
              onTap: () {},
            ),
            _ProfileMenuItem(
              icon: Icons.help,
              label: "Help & Support",
              onTap: () {},
            ),
            _ProfileMenuItem(
              icon: Icons.logout,
              label: "Logout",
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  void _createNewOrder() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.black,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          border: Border.all(color: AppColors.gold.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Create New Order",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                labelText: "Customer Name",
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: "Phone Number",
                prefixIcon: const Icon(Icons.phone),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                labelText: "Order Details",
                prefixIcon: const Icon(Icons.description),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.gold,
                foregroundColor: AppColors.black,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("Create Order"),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String trend;
  final VoidCallback onTap;

  const _DashboardStatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.trend,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withOpacity(0.2),
              AppColors.black,
            ],
          ),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withOpacity(0.2),
                  ),
                  child: Icon(icon, size: 20, color: color),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: trend.startsWith('+') ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: trend.startsWith('+') ? Colors.green.withOpacity(0.3) : Colors.red.withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    trend,
                    style: TextStyle(
                      color: trend.startsWith('+') ? Colors.green : Colors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                color: AppColors.grey,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PerformanceOverview extends StatelessWidget {
  final Map<String, dynamic> stats;

  const _PerformanceOverview({required this.stats});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gold.withOpacity(0.3)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.gold.withOpacity(0.1),
            AppColors.black,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Performance Overview",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    CircularPercentIndicator(
                      radius: 40,
                      lineWidth: 8,
                      percent: stats['averageRating'] / 5,
                      center: Text(
                        stats['averageRating'].toString(),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      progressColor: AppColors.gold,
                      backgroundColor: AppColors.grey.withOpacity(0.3),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Avg Rating",
                      style: TextStyle(fontSize: 14, color: AppColors.grey),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      stats['newCustomers'].toString(),
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "New Customers",
                      style: TextStyle(fontSize: 14, color: AppColors.grey),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      "${(stats['completedOrders'] / stats['totalOrders'] * 100).toStringAsFixed(1)}%",
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Completion Rate",
                      style: TextStyle(fontSize: 14, color: AppColors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecentOrderCard extends StatelessWidget {
  final Map<String, dynamic> order;

  const _RecentOrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        color: AppColors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppColors.gold.withOpacity(0.3)),
        ),
        elevation: 4,
        child: InkWell(
          onTap: () => Get.to(() => VendorOrderDetailView(order: order)),
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _getStatusColor(order['status']).withOpacity(0.2),
                    border: Border.all(
                      color: _getStatusColor(order['status']).withOpacity(0.3),
                    ),
                  ),
                  child: Icon(
                    _getStatusIcon(order['status']),
                    color: _getStatusColor(order['status']),
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            order['id'],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.gold,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            "₹${order['amount']}",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        order['customer'],
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            size: 14,
                            color: AppColors.grey,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            DateFormat('hh:mm a').format(order['time']),
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.grey,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Icon(
                            Icons.fastfood_rounded,
                            size: 14,
                            color: AppColors.grey,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "${order['items']} items",
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: AppColors.grey,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'ready':
        return Colors.green;
      case 'preparing':
        return Colors.orange;
      case 'confirmed':
        return Colors.blue;
      default:
        return AppColors.gold;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'ready':
        return Icons.check_circle_rounded;
      case 'preparing':
        return Icons.restaurant_rounded;
      case 'confirmed':
        return Icons.verified_rounded;
      default:
        return Icons.access_time_rounded;
    }
  }
}

class _NotificationItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final bool isUnread;

  const _NotificationItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isUnread,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grey.withOpacity(0.3)),
        color: isUnread ? AppColors.gold.withOpacity(0.1) : AppColors.black,
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isUnread ? AppColors.gold : Colors.transparent,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: TextStyle(
              color: AppColors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ProfileMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.gold),
      title: Text(label),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      onTap: onTap,
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.black,
        border: Border(
          top: BorderSide(color: AppColors.gold.withOpacity(0.2)),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.8),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            icon: Icons.dashboard_rounded,
            label: "Dashboard",
            isActive: true,
            onTap: () {},
          ),
          _NavItem(
            icon: Icons.shopping_bag_rounded,
            label: "Orders",
            onTap: () => Get.to(() =>  VendorOrdersView()),
          ),
          const SizedBox(width: 40), // Space for FAB
          _NavItem(
            icon: Icons.inventory_2_rounded,
            label: "Inventory",
            onTap: () {},
          ),
          _NavItem(
            icon: Icons.analytics_rounded,
            label: "Analytics",
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    this.isActive = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: isActive
                ? BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.gold.withOpacity(0.2),
                  )
                : null,
            child: Icon(
              icon,
              color: isActive ? AppColors.gold : AppColors.grey,
              size: 24,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isActive ? AppColors.gold : AppColors.grey,
            ),
          ),
        ],
      ),
    );
  }
}