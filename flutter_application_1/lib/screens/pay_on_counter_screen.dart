import 'package:flutter/material.dart';
import 'dart:math';
import 'make_payment_screen.dart';
import 'cart_manager.dart';

class PayOnCounterScreen extends StatefulWidget {
  const PayOnCounterScreen({
    super.key,
    required List<Map<String, dynamic>> cartItems,
    required double itemTotal,
    required double gstAmount,
    required double grandTotal,
  });

  @override
  State<PayOnCounterScreen> createState() => _PayOnCounterScreenState();
}

class _PayOnCounterScreenState extends State<PayOnCounterScreen> {
  final CartManager _cartManager = CartManager();
  int? tokenNumber;
  String? orderId;
  bool showProceedButton = false;
  bool isTokenGenerated = false;

  void generateToken() {
    if (isTokenGenerated) return; // Prevent multiple generations

    setState(() {
      tokenNumber = Random().nextInt(900) + 100;
      orderId = 'A${Random().nextInt(90) + 10}${Random().nextInt(10)}';
      showProceedButton = true;
      isTokenGenerated = true;
    });
  }

  void proceedToPayment() {
    if (tokenNumber == null || orderId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please generate a token first'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Calculate totals from cart
    int itemTotal = 0;
    for (var item in _cartManager.cartItems) {
      itemTotal += (item['price'] as int) * (item['quantity'] as int);
    }
    int gstAmount = (itemTotal * 0.05).round();
    int grandTotal = itemTotal + gstAmount;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MakePaymentScreen(
          tokenNumber: tokenNumber.toString(),
          orderId: orderId!,
          itemCount: _cartManager.cartItems.length,
          totalPaid: grandTotal,
          orderItems: _cartManager.cartItems,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartItems = _cartManager.cartItems;

    // Calculate totals
    int itemTotal = 0;
    for (var item in cartItems) {
      itemTotal += (item['price'] as int) * (item['quantity'] as int);
    }
    int gstAmount = (itemTotal * 0.05).round();
    int grandTotal = itemTotal + gstAmount;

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
          'Pay On Counter',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Items Ordered Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Items Ordered',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),

                  // Display cart items dynamically
                  ...cartItems.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildOrderItem(
                        '${item['name']} x ${item['quantity']}',
                        '₹${(item['price'] * item['quantity'])}',
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),
                  const Divider(color: Colors.grey, thickness: 0.5),
                  const SizedBox(height: 12),

                  _buildOrderItem('Item Total', '₹$itemTotal'),
                  const SizedBox(height: 8),
                  _buildOrderItem('GST (5%):', '₹$gstAmount'),

                  const SizedBox(height: 12),
                  const Divider(color: Colors.grey, thickness: 0.5),
                  const SizedBox(height: 12),

                  _buildOrderItem('Grand Total:', '₹$grandTotal', isBold: true),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Token Generation Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  // Generate Token Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isTokenGenerated ? null : generateToken,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA5D6A7),
                        foregroundColor: Colors.black,
                        disabledBackgroundColor: Colors.grey[300],
                        disabledForegroundColor: Colors.grey[600],
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        isTokenGenerated ? 'Token Generated' : 'Generate Token',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  // Token Number Display
                  if (tokenNumber != null) ...[
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD5EDD6),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'Your Token Number',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            tokenNumber.toString(),
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const Spacer(),

            // Proceed Button
            if (showProceedButton)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: proceedToPayment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFA5D6A7),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Proceed',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ),
              ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderItem(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
            color: Colors.black87,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
