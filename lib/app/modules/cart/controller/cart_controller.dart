import 'package:get/get.dart';

class CartItem {
  final String vendor;
  final String service;
  final int price;
  int quantity;

  CartItem({
    required this.vendor,
    required this.service,
    required this.price,
    this.quantity = 1,
  });

  int get total => price * quantity;
}

class CartController extends GetxController {
  var items = <CartItem>[].obs;

  void addItem(CartItem item) {
    final index = items.indexWhere(
      (e) => e.service == item.service && e.vendor == item.vendor,
    );

    if (index >= 0) {
      items[index].quantity++;
      items.refresh();
    } else {
      items.add(item);
    }
  }

  void increment(CartItem item) {
    item.quantity++;
    items.refresh();
  }

  void decrement(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
      items.refresh();
    }
  }

  void remove(CartItem item) {
    items.remove(item);
  }

  int get totalAmount =>
      items.fold(0, (sum, item) => sum + item.total);

  void clearCart() {
    items.clear();
  }
}
