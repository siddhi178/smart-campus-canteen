import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // TOP BAR ---------------------------------------------------
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Help & Support",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),

      // MAIN BODY ------------------------------------------------
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. CONTACT & SUPPORT --------------------------------
            _sectionCard(
              title: "1. Contact and Support",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.phone, size: 18, color: Colors.black),
                      SizedBox(width: 8),
                      Text(
                        "Call Us",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "For urgent issues or order problems",
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Phone Number: 123456789",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 2. EMAIL SUPPORT -------------------------------------
            _sectionCard(
              title: "2. Email and Support",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "For complaints, feedback, or queries",
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Email: campusserve@gmail.com",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 3. FAQ SECTION ---------------------------------------
            _sectionCard(
              title: "2. FAQs",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  faq(
                    "1. When will my order be ready?",
                    "Most orders take 5-10 minutes, depending on the crowd.",
                  ),
                  faq(
                    "2. Where do I pick up my order?",
                    'Collect your order from the canteen counter when the app shows "Ready for Pickup".',
                  ),
                  faq(
                    "3. Can I cancel my order?",
                    "Orders cannot be cancelled once they are prepared.",
                  ),
                  faq(
                    "4. What if my payment fails?",
                    "If UPI fails, no money is deducted. Try again after a few minutes.",
                  ),
                  faq(
                    "5. Do you accept offline payment?",
                    "Yes, you can choose Cash on Counter at checkout.",
                  ),
                  faq(
                    "6. How do I report a wrong item?",
                    "Go to Help & Support > Report a Problem and submit details.",
                  ),
                  faq(
                    "7. Is non-veg available?",
                    "No, the canteen serves veg-only items.",
                  ),
                  faq(
                    "8. Why is an item unavailable?",
                    "Sometimes items go out of stock due to high demand.",
                  ),
                  faq(
                    "9. Can I change my mobile number or email?",
                    "Currently, updates are not allowed for security. Contact support if needed.",
                  ),
                  faq(
                    "10. Do I need to show token number?",
                    "Yes, show your token number at the counter to collect your order.",
                    isLast: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // SECTION CARD UI
  Widget _sectionCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300, width: 1),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ignore: deprecated_member_use
          Center(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  // FAQ ROW UI
  Widget faq(String question, String answer, {bool isLast = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            answer,
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
