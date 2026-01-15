import 'package:dri0_app/app/modules/payment_confirmation/payment_confirmation_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import '../../../theme/app_theme.dart';
import '../../cart/controller/cart_controller.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  final cart = Get.find<CartController>();

  int selectedAddress = 0;
  int selectedPayment = 0;
  bool _isProcessing = false;

  final List<Map<String, dynamic>> addresses = [
    {
      "title": "Home",
      "address": "Sector 18, Noida, Uttar Pradesh 201301",
      "phone": "+91 98765 43210",
      "type": "Home"
    },
    {
      "title": "Office",
      "address": "Sector 62, Noida, Uttar Pradesh 201309",
      "phone": "+91 98765 43211",
      "type": "Office"
    },
  ];

  final List<Map<String, dynamic>> paymentMethods = [
    {
      "title": "Cash on Pickup",
      "icon": Icons.money,
      "description": "Pay when you pick up your order"
    },
    {
      "title": "UPI / Card",
      "icon": Icons.credit_card,
      "description": "Pay using UPI, Credit or Debit Card"
    },
    {
      "title": "Wallet",
      "icon": Icons.wallet,
      "description": "Use your app wallet balance"
    },
  ];

  int discount = 50;
  int serviceFee = 20;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subtotal = cart.totalAmount;
    final total = subtotal + serviceFee - discount;

    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        title: const Text("Checkout").animate().fadeIn(delay: 100.ms),
        centerTitle: true,
        backgroundColor: AppColors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Get.back(),
        ),
      ),

      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 140),
            children: [
              const SizedBox(height: 8),

              /// 📍 ADDRESS SECTION
              _SectionTitle("Pickup Address")
                .animate()
                .fadeIn(delay: 200.ms)
                .slideX(begin: -0.1),
              
              ...List.generate(addresses.length, (i) {
                return _AddressTile(
                  title: addresses[i]["title"],
                  address: addresses[i]["address"],
                  phone: addresses[i]["phone"],
                  type: addresses[i]["type"],
                  selected: selectedAddress == i,
                  onTap: () => setState(() => selectedAddress = i),
                  onEdit: () => _openAddressForm(context, i),
                ).animate().fadeIn(delay: (300 + i * 100).ms);
              }),

              _AddNewButton(
                label: "Add New Address",
                icon: Icons.add_location_alt_rounded,
                onTap: () => _openAddressForm(context, null),
              ).animate().fadeIn(delay: 500.ms),

              const SizedBox(height: 32),

              /// 💳 PAYMENT METHODS
              _SectionTitle("Payment Method")
                .animate()
                .fadeIn(delay: 600.ms)
                .slideX(begin: -0.1),
              
              ...List.generate(paymentMethods.length, (i) {
                return _PaymentTile(
                  title: paymentMethods[i]["title"],
                  icon: paymentMethods[i]["icon"],
                  description: paymentMethods[i]["description"],
                  selected: selectedPayment == i,
                  onTap: () => setState(() => selectedPayment = i),
                ).animate().fadeIn(delay: (700 + i * 100).ms);
              }),

              const SizedBox(height: 32),

              /// 🎟 COUPON SECTION
              _SectionTitle("Apply Coupon")
                .animate()
                .fadeIn(delay: 900.ms)
                .slideX(begin: -0.1),
              
              GestureDetector(
                onTap: _showCouponDialog,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.gold.withOpacity(0.3),
                      width: 1.5,
                    ),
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
                      Icon(
                        Icons.discount_rounded,
                        color: AppColors.gold,
                        size: 28,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "FIRST50 Applied",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "₹$discount OFF on your first order",
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.green.withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          "-₹$discount",
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 1000.ms),

              const SizedBox(height: 32),

              /// 💰 BILL SUMMARY
              _SectionTitle("Bill Summary")
                .animate()
                .fadeIn(delay: 1100.ms)
                .slideX(begin: -0.1),
              
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.grey.withOpacity(0.2),
                  ),
                  color: AppColors.black.withOpacity(0.5),
                ),
                child: Column(
                  children: [
                    _BillRow(
                      "Subtotal",
                      "₹$subtotal",
                    ),
                    const SizedBox(height: 12),
                    _BillRow(
                      "Service Fee",
                      "₹$serviceFee",
                    ),
                    const SizedBox(height: 12),
                    _BillRow(
                      "Discount",
                      "-₹$discount",
                      valueColor: Colors.green,
                    ),
                    const SizedBox(height: 16),
                    const Divider(
                      color: AppColors.grey,
                      height: 1,
                    ),
                    const SizedBox(height: 16),
                    _BillRow(
                      "Total Amount",
                      "₹$total",
                      isBold: true,
                      valueColor: AppColors.gold,
                      fontSize: 20,
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 1200.ms),

              const SizedBox(height: 32),
            ],
          ),

          /// ⬇️ STICKY BOTTOM BAR
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.black,
                border: Border(
                  top: BorderSide(
                    color: AppColors.gold.withOpacity(0.2),
                  ),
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
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Payable Amount",
                        style: TextStyle(
                          color: AppColors.grey,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "₹$total",
                        style: TextStyle(
                          color: AppColors.gold,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: _isProcessing ? null : () => _placeOrder(total),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      foregroundColor: AppColors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                      shadowColor: AppColors.gold.withOpacity(0.3),
                    ),
                    child: _isProcessing
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.black,
                            ),
                          )
                        : const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Place Order",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward_rounded, size: 20),
                            ],
                          ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 1300.ms),
          ),
        ],
      ),
    );
  }

  void _openAddressForm(BuildContext context, int? index) async {
    final result = await Get.bottomSheet(
      AddressFormSheet(
        initialData: index != null ? addresses[index] : null,
      ),
      isScrollControlled: true,
      backgroundColor: AppColors.black,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
    );

    if (result != null) {
      setState(() {
        if (index != null) {
          addresses[index] = result;
        } else {
          addresses.add(result);
        }
      });
      Get.snackbar(
        index != null ? "Address Updated" : "Address Added",
        "Your address has been saved successfully",
        backgroundColor: AppColors.gold,
        colorText: AppColors.black,
      );
    }
  }

  void _showCouponDialog() {
    Get.dialog(
      Dialog(
        backgroundColor: AppColors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppColors.gold),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.discount_rounded,
                color: AppColors.gold,
                size: 48,
              ),
              const SizedBox(height: 16),
              const Text(
                "Available Coupons",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _CouponTile(
                code: "FIRST50",
                discount: "₹50 OFF",
                description: "On first order",
                isApplied: true,
              ),
              _CouponTile(
                code: "SAVE30",
                discount: "₹30 OFF",
                description: "On orders above ₹200",
                isApplied: false,
              ),
              _CouponTile(
                code: "WELCOME20",
                discount: "₹20 OFF",
                description: "For new users",
                isApplied: false,
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: Get.back,
                child: const Text("Close"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _placeOrder(int total) async {
    setState(() => _isProcessing = true);
    
    await Future.delayed(Duration(seconds: 2));
    
    setState(() => _isProcessing = false);
    
    Get.to(
      () => PaymentConfirmationPage(
        orderId: "ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(6)}",
        totalAmount: total,
        address: addresses[selectedAddress],
        paymentMethod: paymentMethods[selectedPayment]["title"],
      ),
      transition: Transition.rightToLeft,
      duration: Duration(milliseconds: 500),
    );
    
    cart.clearCart();
  }
}

class _CouponTile extends StatelessWidget {
  final String code;
  final String discount;
  final String description;
  final bool isApplied;

  const _CouponTile({
    required this.code,
    required this.discount,
    required this.description,
    required this.isApplied,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isApplied ? AppColors.gold : AppColors.grey.withOpacity(0.3),
        ),
        color: AppColors.black.withOpacity(0.5),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.gold.withOpacity(isApplied ? 0.2 : 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.gold.withOpacity(0.3)),
            ),
            child: Text(
              code,
              style: TextStyle(
                color: AppColors.gold,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  discount,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          if (isApplied)
            Icon(
              Icons.check_circle_rounded,
              color: Colors.green,
            )
          else
            TextButton(
              onPressed: () {},
              child: const Text("Apply"),
            ),
        ],
      ),
    );
  }
}

class AddressFormSheet extends StatefulWidget {
  final Map<String, dynamic>? initialData;

  const AddressFormSheet({super.key, this.initialData});

  @override
  State<AddressFormSheet> createState() => _AddressFormSheetState();
}

class _AddressFormSheetState extends State<AddressFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _addressController;
  late TextEditingController _phoneController;
  late String _selectedType;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.initialData?["title"] ?? "",
    );
    _addressController = TextEditingController(
      text: widget.initialData?["address"] ?? "",
    );
    _phoneController = TextEditingController(
      text: widget.initialData?["phone"] ?? "",
    );
    _selectedType = widget.initialData?["type"] ?? "Home";
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.initialData != null ? "Edit Address" : "Add New Address",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close_rounded),
                onPressed: Get.back,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: "Address Title",
                    prefixIcon: const Icon(Icons.title_rounded),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _addressController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: "Full Address",
                    prefixIcon: const Icon(Icons.location_on_rounded),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: "Phone Number",
                    prefixIcon: const Icon(Icons.phone_rounded),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter phone number';
                    }
                    if (value.length < 10) {
                      return 'Enter valid phone number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Address Type",
                      style: TextStyle(
                        color: AppColors.grey,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: ["Home", "Office", "Other"].map((type) {
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: ChoiceChip(
                              label: Text(type),
                              selected: _selectedType == type,
                              selectedColor: AppColors.gold,
                              labelStyle: TextStyle(
                                color: _selectedType == type
                                    ? AppColors.black
                                    : AppColors.white,
                              ),
                              onSelected: (selected) {
                                setState(() => _selectedType = type);
                              },
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: _saveAddress,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.gold,
                    foregroundColor: AppColors.black,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Save Address",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _saveAddress() {
    if (_formKey.currentState!.validate()) {
      final addressData = {
        "title": _titleController.text,
        "address": _addressController.text,
        "phone": _phoneController.text,
        "type": _selectedType,
      };
      Get.back(result: addressData);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}





class _AddressTile extends StatelessWidget {
  final String title;
  final String address;
  final String phone;
  final String type;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onEdit;

  const _AddressTile({
    required this.title,
    required this.address,
    required this.phone,
    required this.type,
    required this.selected,
    required this.onTap,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? AppColors.gold
                : AppColors.grey.withOpacity(0.2),
            width: selected ? 2 : 1,
          ),
          color: selected
              ? AppColors.gold.withOpacity(0.1)
              : AppColors.black.withOpacity(0.5),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected
                    ? AppColors.gold
                    : AppColors.grey.withOpacity(0.3),
              ),
              child: Icon(
                selected
                    ? Icons.check_rounded
                    : Icons.location_on_rounded,
                color: selected ? AppColors.black : AppColors.white,
                size: 20,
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
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.gold.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: AppColors.gold.withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          type,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.gold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    address,
                    style: TextStyle(
                      color: AppColors.grey,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    phone,
                    style: TextStyle(
                      color: AppColors.grey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.edit_rounded,
                color: AppColors.gold,
                size: 20,
              ),
              onPressed: onEdit,
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final String description;
  final bool selected;
  final VoidCallback onTap;

  const _PaymentTile({
    required this.title,
    required this.icon,
    required this.description,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? AppColors.gold
                : AppColors.grey.withOpacity(0.2),
            width: selected ? 2 : 1,
          ),
          color: selected
              ? AppColors.gold.withOpacity(0.1)
              : AppColors.black.withOpacity(0.5),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected
                    ? AppColors.gold
                    : AppColors.grey.withOpacity(0.3),
              ),
              child: Icon(
                icon,
                color: selected ? AppColors.black : AppColors.white,
                size: 20,
              ),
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
                    description,
                    style: TextStyle(
                      color: AppColors.grey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              color: selected ? AppColors.gold : AppColors.grey,
            ),
          ],
        ),
      ),
    );
  }
}

class _BillRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final Color? valueColor;
  final double fontSize;

  const _BillRow(
    this.label,
    this.value, {
    this.isBold = false,
    this.valueColor,
    this.fontSize = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.grey,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: fontSize - 2,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? AppColors.white,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: fontSize,
          ),
        ),
      ],
    );
  }
}

class _AddNewButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _AddNewButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      icon: Icon(
        icon,
        color: AppColors.gold,
      ),
      label: Text(
        label,
        style: TextStyle(color: AppColors.gold),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}