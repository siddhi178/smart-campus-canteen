import 'package:flutter/material.dart';
import 'payment_method_screen.dart';
import 'cart_manager.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final CartManager _cartManager = CartManager();

  @override
  Widget build(BuildContext context) {
    final cartItems = _cartManager.cartItems;
    int itemTotal = 0;
    for (var item in cartItems) {
      itemTotal += (item['price'] as int) * (item['quantity'] as int);
    }
    int gst = (itemTotal * 0.05).round();
    int grandTotal = itemTotal + gst;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Checkout",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _orderSummaryBox(cartItems, itemTotal, gst, grandTotal),

            const SizedBox(height: 30),
            const Text(
              "Recommend",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 15),
            _recommendedList(),

            const SizedBox(height: 40),

            // ============================
            // NAVIGATE TO PAYMENT PAGE
            // ============================
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PaymentMethodScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFCFEED8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Add payment Method",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ORDER SUMMARY - Now Dynamic from Cart
  Widget _orderSummaryBox(
    List<Map<String, dynamic>> cartItems,
    int itemTotal,
    int gst,
    int grandTotal,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Order Summary",
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),
          const Divider(height: 25),

          // Display all cart items dynamically
          ...cartItems.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _orderRow(
                "${item['name']} x ${item['quantity']}",
                "₹${item['price'] * item['quantity']}",
              ),
            );
          }),

          const Divider(height: 30),

          _orderRow("Item Total", "₹$itemTotal"),
          const SizedBox(height: 10),
          _orderRow("GST (5%)", "₹$gst"),

          const Divider(height: 30),

          _orderRow("Grand Total:", "₹$grandTotal", isBold: true),
        ],
      ),
    );
  }

  Widget _orderRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }

  // RECOMMEND LIST
  Widget _recommendedList() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _recItem(
            image: const AssetImage("assets/coca_cola.png"),
            title: "Coca-Cola",
            subtitle: "Cold Drink",
            price: "₹20",
          ),
          const SizedBox(width: 15),
          _recItem(
            image: const AssetImage("assets/lime_soda.png"),
            title: "Lime Soda",
            subtitle: "Fresh Lime Soda",
            price: "₹30",
          ),
          const SizedBox(width: 15),
          _recItem(
            image: const AssetImage("assets/brownie.png"),
            title: "Brownie",
            subtitle: "Soft",
            price: "₹60",
          ),
        ],
      ),
    );
  }

  Widget _recItem({
    required ImageProvider image,
    required String title,
    required String subtitle,
    required String price,
  }) {
    return GestureDetector(
      onTap: () {
        // Add recommended item to cart
        _cartManager.addItem(title, subtitle, price, '');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$title added to cart!'),
            duration: const Duration(seconds: 1),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        setState(() {}); // Refresh to update order summary
      },
      child: Container(
        width: 120,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFE8F5E9),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 80,
              decoration: BoxDecoration(
                image: DecorationImage(image: image, fit: BoxFit.contain),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
            const SizedBox(height: 5),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.green),
                  ),
                  child: const Icon(Icons.add, size: 14, color: Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
