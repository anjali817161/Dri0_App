import 'package:dri0_app/app/modules/orders/view/orders_view.dart';
import 'package:dri0_app/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class PaymentConfirmationPage extends StatelessWidget {
  final String orderId;
  final int totalAmount;
  final Map<String, dynamic> address;
  final String paymentMethod;

  const PaymentConfirmationPage({
    super.key,
    required this.orderId,
    required this.totalAmount,
    required this.address,
    required this.paymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              /// Success Animation
              Lottie.asset(
                'assets/lotties/done.json',
                height: 180,
              ),
              
              const SizedBox(height: 32),

              /// Success Message
              Text(
                "Order Confirmed!",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColors.gold,
                ),
              ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),

              const SizedBox(height: 8),

              Text(
                "Your order has been placed successfully",
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.grey,
                ),
              ).animate().fadeIn(delay: 500.ms),

              const SizedBox(height: 40),

              /// Order Details Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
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
                  children: [
                    _DetailRow(
                      icon: Icons.receipt_long_rounded,
                      label: "Order ID",
                      value: orderId,
                    ).animate().fadeIn(delay: 600.ms).slideX(begin: -0.1),
                    
                    const SizedBox(height: 16),
                    
                    _DetailRow(
                      icon: Icons.location_on_rounded,
                      label: "Pickup Address",
                      value: "${address['title'] ?? 'Unknown'} - ${address['address'] ?? 'Unknown'}",
                    ).animate().fadeIn(delay: 700.ms).slideX(begin: -0.1),
                    
                    const SizedBox(height: 16),
                    
                    _DetailRow(
                      icon: Icons.payment_rounded,
                      label: "Payment Method",
                      value: paymentMethod,
                    ).animate().fadeIn(delay: 800.ms).slideX(begin: -0.1),
                    
                    const SizedBox(height: 16),
                    
                    const Divider(color: AppColors.grey),
                    const SizedBox(height: 16),
                    
                    _DetailRow(
                      icon: Icons.currency_rupee_rounded,
                      label: "Total Amount",
                      value: "₹$totalAmount",
                      isAmount: true,
                    ).animate().fadeIn(delay: 900.ms).slideX(begin: -0.1),
                  ],
                ),
              ).animate().fadeIn(delay: 400.ms).scale(
                begin: const Offset(0.9, 0.9),
                duration: 600.ms,
              ),

              const SizedBox(height: 40),

              /// Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Get.offAll(() => OrderTrackingPage());
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: AppColors.gold),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Track Order"),
                    ).animate().fadeIn(delay: 1000.ms).slideY(begin: 0.2),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.until((route) => route.isFirst);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        foregroundColor: AppColors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Continue Shopping"),
                    ).animate().fadeIn(delay: 1100.ms).slideY(begin: 0.2),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () {
                  // Share order details
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.share_rounded, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      "Share Order Details",
                      style: TextStyle(color: AppColors.gold),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 1200.ms),
            ],
          ),
        ),
      ),
    )
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isAmount;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isAmount = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: AppColors.gold,
          size: 24,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: AppColors.grey,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: isAmount ? 20 : 16,
                  fontWeight: isAmount ? FontWeight.bold : FontWeight.normal,
                  color: isAmount ? AppColors.gold : AppColors.white,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}