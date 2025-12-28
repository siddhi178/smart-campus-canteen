import 'dart:async';
import 'package:flutter/material.dart';
import 'order_placed_screen.dart';

class MakePaymentScreen extends StatefulWidget {
  final String tokenNumber;
  final String orderId;
  final int itemCount;
  final int totalPaid;
  final List<Map<String, dynamic>> orderItems;

  const MakePaymentScreen({
    super.key,
    required this.tokenNumber,
    required this.orderId,
    required this.itemCount,
    required this.totalPaid,
    required this.orderItems,
  });

  @override
  State<MakePaymentScreen> createState() => _MakePaymentScreenState();
}

class _MakePaymentScreenState extends State<MakePaymentScreen> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _startAutoNavigation();
  }

  void _startAutoNavigation() {
    // Navigate after 6 seconds
    _navigationTimer = Timer(const Duration(seconds: 6), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => OrderPlacedScreen(
              tokenNumber: widget.tokenNumber,
              orderId: widget.orderId,
              itemCount: widget.itemCount,
              totalPaid: widget.totalPaid,
              paymentType: 'Pay on Counter',
              orderItems: widget.orderItems,
            ),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),

            const Text(
              'Make The Payment',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 40),

            // Illustration circle
            Container(
              width: MediaQuery.of(context).size.width * 0.7,
              height: MediaQuery.of(context).size.width * 0.7,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFFFF7E6),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Image.asset(
                  'assets/pay_on_counter.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback icon if image not found
                    return const Icon(
                      Icons.payment,
                      size: 100,
                      color: Colors.orange,
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 40),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Your order will be confirmed only after you pay '
                'the amount at the counter. Show your token number '
                'to the staff and make the payment.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14.5, height: 1.6),
              ),
            ),

            const Spacer(),

            // Just loading spinner - NO countdown text
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
