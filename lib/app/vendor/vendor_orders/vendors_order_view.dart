// vendor_orders_view.dart
import 'package:dri0_app/app/theme/app_theme.dart';
import 'package:dri0_app/app/vendor/order_details/vendor_order_details_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';

class VendorOrdersView extends StatefulWidget {
  const VendorOrdersView({super.key});

  @override
  State<VendorOrdersView> createState() => _VendorOrdersViewState();
}

class _VendorOrdersViewState extends State<VendorOrdersView> {
  int _selectedFilter = 0; // 0: All, 1: Pending, 2: Preparing, 3: Ready
  final List<String> _filters = ["All", "Pending", "Preparing", "Ready", "Completed"];
  
  final List<Map<String, dynamic>> _orders = [
    {
      'id': 'ORD784512',
      'customer': 'Rahul Sharma',
      'customerPhone': '+91 98765 43210',
      'address': 'Sector 18, Noida, Uttar Pradesh 201301',
      'pickupTime': DateTime.now().add(const Duration(hours: 2)),
      'status': 'ready',
      'items': [
        {'name': 'Butter Chicken', 'qty': 2, 'price': 499},
        {'name': 'Garlic Naan', 'qty': 4, 'price': 120},
        {'name': 'Coke', 'qty': 2, 'price': 90},
      ],
      'total': 1249,
      'paymentMethod': 'UPI',
      'orderTime': DateTime.now().subtract(const Duration(minutes: 45)),
      'specialInstructions': 'Extra spicy please',
      'assignedTo': 'Chef Rajesh',
    },
    {
      'id': 'ORD784513',
      'customer': 'Priya Singh',
      'customerPhone': '+91 98765 43211',
      'address': 'Sector 62, Noida, Uttar Pradesh 201309',
      'pickupTime': DateTime.now().add(const Duration(hours: 1)),
      'status': 'preparing',
      'items': [
        {'name': 'Paneer Tikka', 'qty': 1, 'price': 399},
        {'name': 'Veg Biryani', 'qty': 2, 'price': 250},
      ],
      'total': 899,
      'paymentMethod': 'Cash',
      'orderTime': DateTime.now().subtract(const Duration(minutes: 30)),
      'specialInstructions': 'No onions in biryani',
      'assignedTo': 'Chef Amit',
    },
    {
      'id': 'ORD784514',
      'customer': 'Amit Patel',
      'customerPhone': '+91 98765 43212',
      'address': 'Sector 128, Noida, Uttar Pradesh 201304',
      'pickupTime': DateTime.now().add(const Duration(hours: 3)),
      'status': 'pending',
      'items': [
        {'name': 'Chicken Biryani', 'qty': 1, 'price': 349},
        {'name': 'Raita', 'qty': 2, 'price': 80},
        {'name': 'Salad', 'qty': 1, 'price': 60},
      ],
      'total': 649,
      'paymentMethod': 'Card',
      'orderTime': DateTime.now().subtract(const Duration(minutes: 15)),
      'specialInstructions': '',
      'assignedTo': 'Chef Neha',
    },
    {
      'id': 'ORD784515',
      'customer': 'Neha Gupta',
      'customerPhone': '+91 98765 43213',
      'address': 'Sector 104, Noida, Uttar Pradesh 201301',
      'pickupTime': DateTime.now().add(const Duration(minutes: 30)),
      'status': 'completed',
      'items': [
        {'name': 'Fish Curry', 'qty': 2, 'price': 380},
        {'name': 'Steamed Rice', 'qty': 2, 'price': 120},
        {'name': 'Papad', 'qty': 4, 'price': 40},
        {'name': 'Buttermilk', 'qty': 2, 'price': 80},
      ],
      'total': 1120,
      'paymentMethod': 'UPI',
      'orderTime': DateTime.now().subtract(const Duration(hours: 2)),
      'specialInstructions': 'Less oil in curry',
      'assignedTo': 'Chef Rajesh',
    },
    {
      'id': 'ORD784516',
      'customer': 'Suresh Kumar',
      'customerPhone': '+91 98765 43214',
      'address': 'Sector 76, Noida, Uttar Pradesh 201301',
      'pickupTime': DateTime.now().add(const Duration(hours: 4)),
      'status': 'ready',
      'items': [
        {'name': 'Mutton Rogan Josh', 'qty': 1, 'price': 599},
        {'name': 'Butter Naan', 'qty': 4, 'price': 140},
        {'name': 'Lassi', 'qty': 2, 'price': 120},
      ],
      'total': 1399,
      'paymentMethod': 'Cash',
      'orderTime': DateTime.now().subtract(const Duration(minutes: 60)),
      'specialInstructions': 'Extra gravy',
      'assignedTo': 'Chef Priya',
    },
  ];

  List<Map<String, dynamic>> get _filteredOrders {
    if (_selectedFilter == 0) return _orders;
    final status = _filters[_selectedFilter].toLowerCase();
    return _orders.where((order) => order['status'] == status).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        elevation: 0,
        title: const Text(
          "All Orders",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_rounded),
            onPressed: _showAdvancedFilter,
          ),
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: _searchOrders,
          ),
        ],
      ),
      body: Column(
        children: [
          /// Filter Chips
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(_filters[index]),
                    selected: _selectedFilter == index,
                    selectedColor: AppColors.gold,
                    labelStyle: TextStyle(
                      color: _selectedFilter == index
                          ? AppColors.black
                          : AppColors.white,
                    ),
                    onSelected: (selected) {
                      setState(() => _selectedFilter = index);
                    },
                  ).animate().fadeIn(delay: (index * 100).ms),
                );
              },
            ),
          ),

          /// Orders Count
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Text(
                  "${_filteredOrders.length} Orders",
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.grey,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: _exportOrders,
                  icon: const Icon(Icons.download_rounded, size: 18),
                  label: const Text("Export"),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.gold,
                  ),
                ),
              ],
            ),
          ),

          /// Orders List
          Expanded(
            child: RefreshIndicator(
              onRefresh: _refreshOrders,
              backgroundColor: AppColors.black,
              color: AppColors.gold,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _filteredOrders.length,
                itemBuilder: (context, index) {
                  final order = _filteredOrders[index];
                  return _OrderCard(
                    order: order,
                    onTap: () => Get.to(() => VendorOrderDetailView(order: order)),
                    onStatusChange: (newStatus) {
                      setState(() {
                        order['status'] = newStatus;
                      });
                    },
                  ).animate().fadeIn(delay: (index * 100).ms);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _refreshOrders() async {
    await Future.delayed(Duration(seconds: 1));
    setState(() {});
  }

  void _showAdvancedFilter() {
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
              "Advanced Filters",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _FilterOption(
              title: "Date Range",
              subtitle: "Select start and end date",
              icon: Icons.calendar_today_rounded,
              onTap: () {},
            ),
            _FilterOption(
              title: "Order Amount",
              subtitle: "Filter by order value",
              icon: Icons.currency_rupee_rounded,
              onTap: () {},
            ),
            _FilterOption(
              title: "Payment Method",
              subtitle: "UPI, Cash, Card, etc.",
              icon: Icons.payment_rounded,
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
                    child: const Text("Clear All"),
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
                    child: const Text("Apply Filters"),
                  ),
                ),
              ],
            ),
          ],
        ),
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
            const Text(
              "Search Orders",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                hintText: "Search by Order ID, Customer Name...",
                prefixIcon: const Icon(Icons.search_rounded),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: AppColors.gold),
                ),
              ),
            ),
            const SizedBox(height: 16),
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

  void _exportOrders() {
    Get.snackbar(
      "Export Started",
      "Orders data is being exported to CSV",
      backgroundColor: AppColors.gold,
      colorText: AppColors.black,
    );
  }
}

class _OrderCard extends StatelessWidget {
  final Map<String, dynamic> order;
  final VoidCallback onTap;
  final Function(String) onStatusChange;

  const _OrderCard({
    required this.order,
    required this.onTap,
    required this.onStatusChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Card(
        color: AppColors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: _getStatusColor(order['status']).withOpacity(0.3)),
        ),
        elevation: 4,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      order['id'],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.gold,
                      ),
                    ),
                    _StatusBadge(
                      status: order['status'],
                      onStatusChange: onStatusChange,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                /// Customer Info
                Row(
                  children: [
                    Icon(Icons.person_rounded, size: 16, color: AppColors.grey),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        order['customer'],
                        style: const TextStyle(fontSize: 16),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(Icons.phone_rounded, size: 16, color: AppColors.grey),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        order['customerPhone'],
                        style: TextStyle(fontSize: 14, color: AppColors.grey),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                /// Time Info
                Row(
                  children: [
                    Icon(Icons.access_time_rounded, size: 16, color: AppColors.grey),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        "Ordered: ${DateFormat('hh:mm a').format(order['orderTime'])}",
                        style: TextStyle(fontSize: 14, color: AppColors.grey),
                      ),
                    ),
                    const Spacer(),
                    Icon(Icons.schedule_rounded, size: 16, color: AppColors.grey),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        "Pickup: ${DateFormat('hh:mm a').format(order['pickupTime'])}",
                        style: TextStyle(fontSize: 14, color: AppColors.grey),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                /// Items Summary
                Row(
                  children: [
                    Icon(Icons.restaurant_rounded, size: 16, color: AppColors.grey),
                    const SizedBox(width: 8),
                    Text(
                      "${order['items'].length} items • ${order['items'].map((item) => "${item['qty']}x ${item['name']}").join(', ')}",
                      style: TextStyle(fontSize: 14, color: AppColors.grey),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                /// Footer
                const Divider(color: AppColors.grey),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Assigned to: ${order['assignedTo']}",
                            style: TextStyle(fontSize: 14, color: AppColors.grey),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Payment: ${order['paymentMethod']}",
                            style: TextStyle(fontSize: 14, color: AppColors.grey),
                          ),
                        ],
                      ),
                    ),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "Total",
                            style: TextStyle(fontSize: 14, color: AppColors.grey),
                          ),
                          Text(
                            "₹${order['total']}",
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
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
      case 'pending':
        return Colors.blue;
      case 'completed':
        return AppColors.gold;
      default:
        return AppColors.grey;
    }
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  final Function(String) onStatusChange;

  const _StatusBadge({
    required this.status,
    required this.onStatusChange,
  });

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> statusData = _getStatusData(status);
    
    return PopupMenuButton<String>(
      onSelected: onStatusChange,
      itemBuilder: (context) {
        return ['pending', 'preparing', 'ready', 'completed'].map((status) {
          final data = _getStatusData(status);
          return PopupMenuItem<String>(
            value: status,
            child: Row(
              children: [
                Icon(data['icon'], color: data['color'], size: 20),
                const SizedBox(width: 8),
                Text(
                  data['label'],
                  style: TextStyle(color: data['color']),
                ),
              ],
            ),
          );
        }).toList();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: statusData['color'].withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: statusData['color'].withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(statusData['icon'], size: 14, color: statusData['color']),
            const SizedBox(width: 6),
            Text(
              statusData['label'],
              style: TextStyle(
                color: statusData['color'],
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            const Icon(Icons.arrow_drop_down_rounded, size: 16, color: AppColors.grey),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _getStatusData(String status) {
    switch (status) {
      case 'ready':
        return {
          'label': 'Ready',
          'color': Colors.green,
          'icon': Icons.check_circle_rounded,
        };
      case 'preparing':
        return {
          'label': 'Preparing',
          'color': Colors.orange,
          'icon': Icons.restaurant_rounded,
        };
      case 'pending':
        return {
          'label': 'Pending',
          'color': Colors.blue,
          'icon': Icons.access_time_rounded,
        };
      case 'completed':
        return {
          'label': 'Completed',
          'color': AppColors.gold,
          'icon': Icons.verified_rounded,
        };
      default:
        return {
          'label': 'Unknown',
          'color': AppColors.grey,
          'icon': Icons.help_rounded,
        };
    }
  }
}

class _FilterOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _FilterOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.grey.withOpacity(0.3)),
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
                    title,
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
    );
  }
}