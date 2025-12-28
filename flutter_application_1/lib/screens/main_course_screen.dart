import 'package:flutter/material.dart';
import 'cart_screen.dart';
import 'notification.dart';
import 'favorite_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';
import 'beverages_screen.dart';
import 'dessert_screen.dart';
import 'breakfast_screen.dart';
import 'track_order_screen.dart';
import 'cart_manager.dart';
import 'favorite_manager.dart';

class MainCourseScreen extends StatefulWidget {
  const MainCourseScreen({super.key});

  @override
  State<MainCourseScreen> createState() => _MainCourseScreenState();
}

class _MainCourseScreenState extends State<MainCourseScreen> {
  String _selectedCategory = "Main Course";
  final bool _hasActiveOrder = false; // Track if user has an active order
  final CartManager _cartManager = CartManager();
  final FavoriteManager _favoriteManager = FavoriteManager();

  // Track quantities for each item by title
  final Map<String, int> _itemQuantities = {};

  void _incrementQuantity(
    String title,
    String subtitle,
    String price,
    String imagePath,
  ) {
    setState(() {
      _itemQuantities[title] = (_itemQuantities[title] ?? 0) + 1;
    });
    _cartManager.addItem(title, subtitle, price, imagePath);
  }

  void _decrementQuantity(String title) {
    setState(() {
      if (_itemQuantities[title] != null && _itemQuantities[title]! > 0) {
        _itemQuantities[title] = _itemQuantities[title]! - 1;
        if (_itemQuantities[title] == 0) {
          _itemQuantities.remove(title);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 90),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    // ---------------- HEADER ----------------
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ProfileScreen(),
                                ),
                              );
                            },
                            child: Container(
                              height: 50,
                              width: 50,
                              decoration: const BoxDecoration(
                                color: Color(0xFFA5D6A7),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.person,
                                  color: Colors.green[800],
                                  size: 28,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ---------------- SEARCH BAR ----------------
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const SearchPage(),
                                  ),
                                );
                              },
                              child: Container(
                                height: 50,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFC8E6C9).withAlpha(140),
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.search, color: Colors.grey),
                                    SizedBox(width: 10),
                                    Text(
                                      "Search",
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          // Favorite Icon with Badge
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const FavoriteScreen(),
                                ),
                              ).then((_) => setState(() {}));
                            },
                            child: Stack(
                              children: [
                                const Icon(
                                  Icons.favorite_border,
                                  color: Colors.black54,
                                  size: 30,
                                ),
                                if (_favoriteManager.favoriteItems.isNotEmpty)
                                  Positioned(
                                    right: 0,
                                    top: 0,
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: const BoxDecoration(
                                        color: Colors.green,
                                        shape: BoxShape.circle,
                                      ),
                                      constraints: const BoxConstraints(
                                        minWidth: 18,
                                        minHeight: 18,
                                      ),
                                      child: Text(
                                        '${_favoriteManager.favoriteItems.length}',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // ---------------- CATEGORY SECTION ----------------
                    SizedBox(
                      height: 90,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.only(left: 24),
                        children: [
                          _buildCategoryItem("Snacks", "assets/snacks.png"),
                          const SizedBox(width: 10),
                          _buildCategoryItem(
                            "Beverages",
                            "assets/beverages.png",
                          ),
                          const SizedBox(width: 10),
                          _buildCategoryItem(
                            "Main Course",
                            "assets/main_course.png",
                          ),
                          const SizedBox(width: 10),
                          _buildCategoryItem("Desserts", "assets/deserts.png"),
                          const SizedBox(width: 10),
                          _buildCategoryItem(
                            "Breakfast",
                            "assets/breakfast.png",
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // ---------------- INDIAN MAIN COURSE TITLE ----------------
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text(
                        "Indian Main Course",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // ---------------- INDIAN MAIN COURSE ITEMS ----------------
                    SizedBox(
                      height: 240,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(left: 24),
                        children: [
                          _buildItemCard(
                            "Paneer Butter Masala",
                            "Rich & creamy",
                            "₹180",
                            "assets/paneer_butter_masala.png",
                          ),
                          _buildItemCard(
                            "Dal Makhani",
                            "Creamy lentils",
                            "₹150",
                            "assets/dal_makhani.png",
                          ),
                          _buildItemCard(
                            "Chole Bhature",
                            "Spicy chickpeas",
                            "₹120",
                            "assets/chole_bhature.png",
                          ),
                          _buildItemCard(
                            "Palak Paneer",
                            "Spinach & cheese",
                            "₹160",
                            "assets/palak_paneer.png",
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // ---------------- RICE & BIRYANI TITLE ----------------
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text(
                        "Rice & Biryani",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // ---------------- RICE & BIRYANI ITEMS ----------------
                    SizedBox(
                      height: 240,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(left: 24),
                        children: [
                          _buildItemCard(
                            "Veg Biryani",
                            "Aromatic rice",
                            "₹200",
                            "assets/veg_biryani.png",
                          ),
                          _buildItemCard(
                            "Jeera Rice",
                            "Cumin flavored",
                            "₹100",
                            "assets/jeera_rice.png",
                          ),
                          _buildItemCard(
                            "Fried Rice",
                            "Chinese style",
                            "₹130",
                            "assets/fried_rice.png",
                          ),
                          _buildItemCard(
                            "Pulao",
                            "Mixed veg rice",
                            "₹140",
                            "assets/pulao.png",
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // ---------------- INDIAN BREADS TITLE ----------------
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text(
                        "Indian Breads",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // ---------------- INDIAN BREADS ITEMS ----------------
                    SizedBox(
                      height: 240,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(left: 24),
                        children: [
                          _buildItemCard(
                            "Butter Naan",
                            "Soft & fluffy",
                            "₹40",
                            "assets/butter_naan.png",
                          ),
                          _buildItemCard(
                            "Garlic Naan",
                            "Garlic topped",
                            "₹50",
                            "assets/garlic_naan.png",
                          ),
                          _buildItemCard(
                            "Roti",
                            "Whole wheat",
                            "₹20",
                            "assets/roti.png",
                          ),
                          _buildItemCard(
                            "Paratha",
                            "Layered bread",
                            "₹35",
                            "assets/paratha.png",
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ),

            // ---------------- TRACK ORDER BUTTON (CONDITIONAL) ----------------
            if (_hasActiveOrder)
              Positioned(
                bottom: 100,
                left: 24,
                right: 24,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TrackOrderScreen(
                          tokenNumber: 'T-45',
                          orderId: '#12345',
                          totalAmount: 680,
                          paymentType: 'Cash on Delivery',
                          orderItems: [
                            {'name': 'Paneer Butter Masala', 'quantity': '1x'},
                            {'name': 'Veg Biryani', 'quantity': '1x'},
                            {'name': 'Butter Naan', 'quantity': '2x'},
                          ],
                        ),
                      ),
                    );
                  },
                  child: Container(
                    height: 55,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFC107), Color(0xFFFFD54F)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          // ignore: deprecated_member_use
                          color: Colors.orange.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Track Order",
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "T-45",
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.arrow_forward,
                          color: Colors.black87,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // ---------------- BOTTOM NAVIGATION ----------------
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 80,
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, -5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(Icons.home_rounded, 0),
                    _buildNavItem(Icons.shopping_cart_outlined, 1),
                    _buildNavItem(Icons.notifications_outlined, 2),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- CATEGORY BOX ----------------
  Widget _buildCategoryItem(String name, String imagePath) {
    final bool isSelected = _selectedCategory == name;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedCategory = name);

        if (name == "Snacks") {
          Navigator.pop(context);
        } else if (name == "Beverages") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const BeveragesScreen()),
          );
        } else if (name == "Desserts") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const DessertsScreen()),
          );
        } else if (name == "Breakfast") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const BreakfastScreen()),
          );
        }
      },
      child: Container(
        width: 90,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFDFF5E1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade300, width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 50,
              width: 50,
              child: Image.asset(imagePath, fit: BoxFit.contain),
            ),
            const SizedBox(height: 6),
            Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- ITEM CARD WITH QUANTITY SELECTOR ----------------
  Widget _buildItemCard(
    String title,
    String subtitle,
    String price,
    String imagePath,
  ) {
    final int quantity = _itemQuantities[title] ?? 0;

    return Container(
      width: 155,
      margin: const EdgeInsets.only(right: 15, bottom: 5, top: 5),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: const Color(0xFFC8E6C9).withOpacity(0.36),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                imagePath,
                height: 100,
                width: 130,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                price,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              // Show either the add button or quantity selector
              quantity == 0
                  ? GestureDetector(
                      onTap: () {
                        _incrementQuantity(title, subtitle, price, imagePath);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.green),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(
                          Icons.add,
                          size: 14,
                          color: Colors.green,
                        ),
                      ),
                    )
                  : Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.green),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () => _decrementQuantity(title),
                            child: const Icon(
                              Icons.remove,
                              size: 14,
                              color: Colors.green,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '$quantity',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () => _incrementQuantity(
                              title,
                              subtitle,
                              price,
                              imagePath,
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 14,
                              color: Colors.green,
                            ),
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

  // ---------------- NAV ITEMS ----------------
  Widget _buildNavItem(IconData icon, int index) {
    return GestureDetector(
      onTap: () {
        if (index == 0) {
          Navigator.pop(context);
        } else if (index == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CartScreen(newItem: {})),
          ).then((_) => setState(() {}));
        } else if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NotificationScreen()),
          );
        }
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(icon, size: 30, color: Colors.black),
          // Cart Badge
          if (index == 1 && _cartManager.itemCount > 0)
            Positioned(
              right: -6,
              top: -6,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                child: Text(
                  '${_cartManager.itemCount}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
