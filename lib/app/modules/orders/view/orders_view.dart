import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import '../../../theme/app_theme.dart';
import '../../../bottomNavbar/bottom_navbar.dart';

class OrderTrackingPage extends StatefulWidget {
  const OrderTrackingPage({super.key});

  @override
  State<OrderTrackingPage> createState() => _OrderTrackingPageState();
}

class _OrderTrackingPageState extends State<OrderTrackingPage> {
  int _currentIndex = 3; // Orders tab
  String? _selectedOrderId;
  final List<Map<String, dynamic>> _orders = [
    {
      'id': 'ORD784512',
      'date': DateTime.now().subtract(const Duration(days: 2)),
      'total': 1249,
      'status': 'delivered',
      'items': 3,
      'pickupPerson': {
        'name': 'Rahul Sharma',
        'phone': '+91 98765 43210',
        'avatar': '👨‍🔧',
        'role': 'Laundry Manager'
      },
      'tracking': [
        {
          'title': 'Order Placed',
          'description': 'Your order has been received',
          'time': DateTime.now().subtract(const Duration(days: 2, hours: 4)),
          'completed': true,
        },
        {
          'title': 'Order Confirmed',
          'description': 'Laundry service accepted your order',
          'time': DateTime.now().subtract(const Duration(days: 2, hours: 3)),
          'completed': true,
        },
        {
          'title': 'Washing Clothes',
          'description': 'Laundry staff is washing your clothes',
          'time': DateTime.now().subtract(const Duration(days: 2, hours: 2)),
          'completed': true,
        },
        {
          'title': 'Ready for Pickup',
          'description': 'Your order is ready for pickup',
          'time': DateTime.now().subtract(const Duration(days: 2, hours: 1)),
          'completed': true,
        },
        {
          'title': 'Picked Up',
          'description': 'Order has been picked up',
          'time': DateTime.now().subtract(const Duration(days: 2)),
          'completed': true,
        },
      ],
      'itemsList': [
        {'name': 'Butter Chicken', 'qty': 2, 'price': 499},
        {'name': 'Garlic Naan', 'qty': 4, 'price': 120},
        {'name': 'Coke', 'qty': 2, 'price': 90},
      ]
    },
    {
      'id': 'ORD784513',
      'date': DateTime.now().subtract(const Duration(hours: 3)),
      'total': 899,
      'status': 'ready',
      'items': 2,
      'pickupPerson': {
        'name': 'Priya Singh',
        'phone': '+91 98765 43211',
        'avatar': '👩‍🔧',
        'role': 'Dry Cleaner'
      },
      'tracking': [
        {
          'title': 'Order Placed',
          'description': 'Your order has been received',
          'time': DateTime.now().subtract(const Duration(hours: 4)),
          'completed': true,
        },
        {
          'title': 'Order Confirmed',
          'description': 'Laundry service accepted your order',
          'time': DateTime.now().subtract(const Duration(hours: 3, minutes: 45)),
          'completed': true,
        },
        {
          'title': 'Washing Clothes',
          'description': 'Laundry staff is washing your clothes',
          'time': DateTime.now().subtract(const Duration(hours: 3, minutes: 30)),
          'completed': true,
        },
        {
          'title': 'Ready for Pickup',
          'description': 'Your order is ready for pickup',
          'time': DateTime.now().subtract(const Duration(minutes: 30)),
          'completed': true,
        },
        {
          'title': 'Picked Up',
          'description': 'Order has been picked up',
          'time': null,
          'completed': false,
        },
      ],
      'itemsList': [
        {'name': 'Dry Clean Shirts', 'qty': 3, 'price': 150},
        {'name': 'Iron Suits', 'qty': 2, 'price': 100},
      ]
    },
    {
      'id': 'ORD784514',
      'date': DateTime.now().subtract(const Duration(minutes: 45)),
      'total': 649,
      'status': 'preparing',
      'items': 2,
      'pickupPerson': {
        'name': 'Amit Patel',
        'phone': '+91 98765 43212',
        'avatar': '👨‍🔧',
        'role': 'Ironing Specialist'
      },
      'tracking': [
        {
          'title': 'Order Placed',
          'description': 'Your order has been received',
          'time': DateTime.now().subtract(const Duration(minutes: 60)),
          'completed': true,
        },
        {
          'title': 'Order Confirmed',
          'description': 'Laundry service accepted your order',
          'time': DateTime.now().subtract(const Duration(minutes: 55)),
          'completed': true,
        },
        {
          'title': 'Washing Clothes',
          'description': 'Laundry staff is washing your clothes',
          'time': DateTime.now().subtract(const Duration(minutes: 45)),
          'completed': true,
        },
        {
          'title': 'Ready for Pickup',
          'description': 'Your order is ready for pickup',
          'time': null,
          'completed': false,
        },
        {
          'title': 'Picked Up',
          'description': 'Order has been picked up',
          'time': null,
          'completed': false,
        },
      ],
      'itemsList': [
        {'name': 'Wash Shirts', 'qty': 5, 'price': 100},
        {'name': 'Dry Clean Pants', 'qty': 3, 'price': 150},
        {'name': 'Iron Clothes', 'qty': 2, 'price': 80},
      ]
    },
    {
      'id': 'ORD784515',
      'date': DateTime.now().subtract(const Duration(minutes: 15)),
      'total': 1120,
      'status': 'confirmed',
      'items': 4,
      'pickupPerson': {
        'name': 'Neha Gupta',
        'phone': '+91 98765 43213',
        'avatar': '👩‍🔧',
        'role': 'Laundry Assistant'
      },
      'tracking': [
        {
          'title': 'Order Placed',
          'description': 'Your order has been received',
          'time': DateTime.now().subtract(const Duration(minutes: 20)),
          'completed': true,
        },
        {
          'title': 'Order Confirmed',
          'description': 'Laundry service accepted your order',
          'time': DateTime.now().subtract(const Duration(minutes: 15)),
          'completed': true,
        },
        {
          'title': 'Washing Clothes',
          'description': 'Laundry staff is washing your clothes',
          'time': null,
          'completed': false,
        },
        {
          'title': 'Ready for Pickup',
          'description': 'Your order is ready for pickup',
          'time': null,
          'completed': false,
        },
        {
          'title': 'Picked Up',
          'description': 'Order has been picked up',
          'time': null,
          'completed': false,
        },
      ],
      'itemsList': [
        {'name': 'Wash Jeans', 'qty': 3, 'price': 120},
        {'name': 'Dry Clean Jackets', 'qty': 2, 'price': 200},
        {'name': 'Iron Shirts', 'qty': 4, 'price': 80},
        {'name': 'Wash Bed Sheets', 'qty': 2, 'price': 150},
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: CustomScrollView(
        slivers: [
          /// App Bar
          SliverAppBar(
            backgroundColor: AppColors.black,
            elevation: 0,
            pinned: true,
            floating: true,
            title: const Text(
              "My Orders",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(delay: 200.ms),
            centerTitle: false,
            actions: [
              IconButton(
                icon: const Icon(Icons.search_rounded),
                onPressed: _searchOrders,
              ).animate().fadeIn(delay: 300.ms),
              IconButton(
                icon: const Icon(Icons.filter_list_rounded),
                onPressed: _filterOrders,
              ).animate().fadeIn(delay: 400.ms),
            ],
          ),

          /// Order Stats Summary
          SliverToBoxAdapter(
            child: _buildStatsSummary().animate().fadeIn(delay: 500.ms),
          ),

          /// Orders List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final order = _orders[index];
                final isExpanded = _selectedOrderId == order['id'];
                return _OrderCard(
                  order: order,
                  isExpanded: isExpanded,
                  onTap: () {
                    setState(() {
                      _selectedOrderId = isExpanded ? null : order['id'];
                    });
                  },
                ).animate().fadeIn(
                  delay: (600 + (index * 100)).ms,
                  duration: 400.ms,
                );
              },
              childCount: _orders.length,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),

      /// Floating Action Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _contactSupport,
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.black,
        icon: const Icon(Icons.support_agent_rounded),
        label: const Text("Help"),
      ),


    );
  }

  Widget _buildStatsSummary() {
    final completedOrders = _orders
        .where((order) => order['status'] == 'delivered')
        .length;
    final pendingOrders = _orders
        .where((order) => order['status'] != 'delivered')
        .length;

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
      child: Row(
        children: [
          _StatItem(
            label: "Total Orders",
            value: _orders.length.toString(),
            icon: Icons.shopping_bag_rounded,
          ),
          const VerticalDivider(
            color: AppColors.grey,
            thickness: 1,
            indent: 8,
            endIndent: 8,
          ),
          _StatItem(
            label: "Completed",
            value: completedOrders.toString(),
            icon: Icons.check_circle_rounded,
            color: Colors.green,
          ),
          const VerticalDivider(
            color: AppColors.grey,
            thickness: 1,
            indent: 8,
            endIndent: 8,
          ),
          _StatItem(
            label: "Pending",
            value: pendingOrders.toString(),
            icon: Icons.access_time_rounded,
            color: AppColors.gold,
          ),
        ],
      ),
    );
  }

  void _searchOrders() {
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
            TextField(
              decoration: InputDecoration(
                hintText: "Search by Order ID or Item...",
                prefixIcon: const Icon(Icons.search_rounded),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: AppColors.gold),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: Get.back,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      foregroundColor: AppColors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text("Search"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _filterOrders() {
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Filter Orders",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            _FilterChip(
              label: "All Orders",
              selected: true,
              onTap: () {},
            ),
            _FilterChip(
              label: "Pending",
              selected: false,
              onTap: () {},
            ),
            _FilterChip(
              label: "Completed",
              selected: false,
              onTap: () {},
            ),
            _FilterChip(
              label: "This Month",
              selected: false,
              onTap: () {},
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: Get.back,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.gold),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text("Reset"),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: Get.back,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      foregroundColor: AppColors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text("Apply"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _contactSupport() {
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: AppColors.gold,
                child: Icon(
                  Icons.support_agent_rounded,
                  size: 40,
                  color: AppColors.black,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                "Need Help?",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                "Our support team is here to help you",
                style: TextStyle(color: AppColors.grey),
              ),
            ),
            const SizedBox(height: 30),
            _ContactOption(
              icon: Icons.phone_rounded,
              label: "Call Support",
              subtitle: "+91 1800 123 4567",
              onTap: () {},
            ),
            _ContactOption(
              icon: Icons.chat_rounded,
              label: "Live Chat",
              subtitle: "Chat with our support team",
              onTap: () {},
            ),
            _ContactOption(
              icon: Icons.email_rounded,
              label: "Email Support",
              subtitle: "support@foodapp.com",
              onTap: () {},
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: Get.back,
              child: const Center(child: Text("Close")),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final Map<String, dynamic> order;
  final bool isExpanded;
  final VoidCallback onTap;

  const _OrderCard({
    required this.order,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Material(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.black,
        elevation: 4,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.gold.withOpacity(isExpanded ? 0.5 : 0.2),
              ),
            ),
            child: Column(
              children: [
                /// Order Header
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          _OrderStatusBadge(status: order['status']),
                          const Spacer(),
                          Text(
                            order['id'],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.gold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_rounded,
                            size: 18,
                            color: AppColors.grey,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            DateFormat('dd MMM yyyy • hh:mm a')
                                .format(order['date']),
                            style: TextStyle(color: AppColors.grey),
                          ),
                          const Spacer(),
                          Text(
                            "₹${order['total']}",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.local_laundry_service,
                            size: 18,
                            color: AppColors.grey,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "${order['items']} items",
                            style: TextStyle(color: AppColors.grey),
                          ),
                          const Spacer(),
                          Icon(
                            isExpanded
                                ? Icons.expand_less_rounded
                                : Icons.expand_more_rounded,
                            color: AppColors.gold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                /// Expanded Content
                if (isExpanded) ...[
                  const Divider(height: 1, color: AppColors.grey),
                  
                  /// Order Items
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Order Items",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ...List.generate(
                            order['itemsList'].length,
                            (index) {
                              final item = order['itemsList'][index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: AppColors.gold.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: AppColors.gold.withOpacity(0.3),
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        "${item['qty']}",
                                        style: TextStyle(
                                          color: AppColors.gold,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item['name'],
                                            style: const TextStyle(
                                              fontSize: 16,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      "₹${item['price'] * item['qty']}",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                          const Divider(color: AppColors.grey),
                          const SizedBox(height: 20),

                          /// Pickup Person
                          const Text(
                            "Pickup Contact Person",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _PickupPersonCard(
                            person: order['pickupPerson'],
                            orderStatus: order['status'],
                          ),
                          const SizedBox(height: 20),

                          /// Order Tracking
                          const Text(
                            "Order Tracking",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _OrderTimeline(tracking: order['tracking']),
                          const SizedBox(height: 20),

                          /// Action Buttons
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () {
                                    _contactPickupPerson(order['pickupPerson']);
                                  },
                                  icon: const Icon(Icons.phone_rounded, size: 18),
                                  label: const Text("Call"),
                                  style: OutlinedButton.styleFrom(
                                    side: BorderSide(color: AppColors.gold),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () {
                                    _shareOrderDetails(order);
                                  },
                                  icon: const Icon(Icons.share_rounded, size: 18),
                                  label: const Text("Share"),
                                  style: OutlinedButton.styleFrom(
                                    side: BorderSide(color: AppColors.gold),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _contactPickupPerson(Map<String, dynamic> person) {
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
            CircleAvatar(
              radius: 40,
              backgroundColor: AppColors.gold,
              child: Text(
                person['avatar'],
                style: const TextStyle(fontSize: 32),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              person['name'],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              person['role'],
              style: TextStyle(
                color: AppColors.gold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 24),
            _ContactAction(
              icon: Icons.phone_rounded,
              label: "Call",
              value: person['phone'],
              onTap: () {},
            ),
            _ContactAction(
              icon: Icons.message_rounded,
              label: "Message",
              value: "Send WhatsApp message",
              onTap: () {},
            ),
            _ContactAction(
              icon: Icons.location_on_rounded,
              label: "Location",
              value: "Get directions to pickup",
              onTap: () {},
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: Get.back,
              child: const Center(child: Text("Close")),
            ),
          ],
        ),
      ),
    );
  }

  void _shareOrderDetails(Map<String, dynamic> order) {
    Get.snackbar(
      "Order Shared",
      "Order details shared successfully",
      backgroundColor: AppColors.gold,
      colorText: AppColors.black,
    );
  }
}

class _OrderStatusBadge extends StatelessWidget {
  final String status;

  const _OrderStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;
    String label;
    IconData icon;

    switch (status) {
      case 'delivered':
        bgColor = Colors.green.withOpacity(0.2);
        textColor = Colors.green;
        label = "Delivered";
        icon = Icons.check_circle_rounded;
        break;
      case 'ready':
        bgColor = Colors.orange.withOpacity(0.2);
        textColor = Colors.orange;
        label = "Ready for Pickup";
        icon = Icons.emoji_food_beverage_rounded;
        break;
      case 'preparing':
        bgColor = Colors.blue.withOpacity(0.2);
        textColor = Colors.blue;
        label = "Preparing";
        icon = Icons.dry_cleaning;
        break;
      case 'confirmed':
        bgColor = AppColors.gold.withOpacity(0.2);
        textColor = AppColors.gold;
        label = "Confirmed";
        icon = Icons.verified_rounded;
        break;
      default:
        bgColor = AppColors.grey.withOpacity(0.2);
        textColor = AppColors.grey;
        label = "Pending";
        icon = Icons.access_time_rounded;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: textColor.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: textColor),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _PickupPersonCard extends StatelessWidget {
  final Map<String, dynamic> person;
  final String orderStatus;

  const _PickupPersonCard({
    required this.person,
    required this.orderStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold.withOpacity(0.3)),
        color: AppColors.black.withOpacity(0.5),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.gold,
            child: Text(
              person['avatar'],
              style: const TextStyle(fontSize: 24),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  person['name'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  person['role'],
                  style: TextStyle(
                    color: AppColors.gold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  person['phone'],
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          if (orderStatus == 'ready' || orderStatus == 'preparing')
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.gold.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.gold.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.access_time_rounded,
                    size: 14,
                    color: AppColors.gold,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    orderStatus == 'ready' ? "Ready Now" : "Preparing",
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _OrderTimeline extends StatelessWidget {
  final List<Map<String, dynamic>> tracking;

  const _OrderTimeline({required this.tracking});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(tracking.length, (index) {
        final step = tracking[index];
        final isCompleted = step['completed'];
        final isLast = index == tracking.length - 1;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Timeline Line
            Column(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isCompleted ? AppColors.gold : AppColors.grey,
                  ),
                  child: Icon(
                    isCompleted ? Icons.check_rounded : Icons.access_time_rounded,
                    size: 12,
                    color: AppColors.black,
                  ),
                ),
                if (!isLast)
                  Container(
                    width: 2,
                    height: 50,
                    color: isCompleted ? AppColors.gold : AppColors.grey,
                  ),
              ],
            ),
            const SizedBox(width: 16),

            /// Step Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      step['title'],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isCompleted ? AppColors.white : AppColors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      step['description'],
                      style: TextStyle(
                        color: AppColors.grey,
                        fontSize: 14,
                      ),
                    ),
                    if (step['time'] != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        DateFormat('hh:mm a • dd MMM').format(step['time']),
                        style: TextStyle(
                          color: AppColors.grey.withOpacity(0.7),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatItem({
    required this.label,
    required this.value,
    required this.icon,
    this.color = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.1),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? AppColors.gold : AppColors.grey.withOpacity(0.3),
            ),
            color: selected ? AppColors.gold.withOpacity(0.1) : Colors.transparent,
          ),
          child: Row(
            children: [
              Icon(
                selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                color: selected ? AppColors.gold : AppColors.grey,
                size: 20,
              ),
              const SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(
                  color: selected ? AppColors.white : AppColors.grey,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  const _ContactOption({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.gold.withOpacity(0.3)),
            color: AppColors.black.withOpacity(0.5),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold.withOpacity(0.1),
                  border: Border.all(color: AppColors.gold.withOpacity(0.3)),
                ),
                child: Icon(icon, color: AppColors.gold),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(color: AppColors.grey),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: AppColors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  const _ContactAction({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.gold.withOpacity(0.3)),
            color: AppColors.black.withOpacity(0.5),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold.withOpacity(0.1),
                ),
                child: Icon(icon, color: AppColors.gold),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.gold,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      value,
                      style: TextStyle(color: AppColors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}