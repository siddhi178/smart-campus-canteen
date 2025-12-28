import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // 1. Import Firestore
import 'cart_screen.dart';
import 'notification.dart';
import 'favorite_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';
import 'food_detail_screen.dart';
import 'cart_manager.dart';
import 'favorite_manager.dart';

// Note: You can remove specific screen imports (like beverages_screen.dart)
// if you switch to a dynamic category system later.

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = "All"; // Default to All
  final CartManager _cartManager = CartManager();
  final FavoriteManager _favoriteManager = FavoriteManager();
  final Map<String, int> _itemQuantities = {};

  // --- CART FUNCTIONS ---
  void _incrementQuantity(
      String title, String subtitle, num price, String imagePath) {
    setState(() {
      _itemQuantities[title] = (_itemQuantities[title] ?? 0) + 1;
    });
    // Converting num to String for your CartManager if it expects Strings
    _cartManager.addItem(title, subtitle, "₹$price", imagePath);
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
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 90),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    // --- HEADER ---
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const ProfileScreen())),
                            child: Container(
                              height: 50,
                              width: 50,
                              decoration: const BoxDecoration(
                                  color: Color(0xFFC8E6C9),
                                  shape: BoxShape.circle),
                              child: const Icon(Icons.person,
                                  color: Colors.black54, size: 28),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // --- SEARCH BAR ---
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const SearchPage())),
                              child: Container(
                                height: 50,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFC8E6C9).withAlpha(140),
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.search, color: Colors.grey),
                                    SizedBox(width: 10),
                                    Text("Search",
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 16)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) =>
                                              const FavoriteScreen()))
                                  .then((_) => setState(() {}));
                            },
                            child: Stack(
                              children: [
                                const Icon(Icons.favorite_border,
                                    color: Colors.black54, size: 30),
                                if (_favoriteManager.favoriteItems.isNotEmpty)
                                  Positioned(
                                    right: 0,
                                    top: 0,
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: const BoxDecoration(
                                          color: Colors.green,
                                          shape: BoxShape.circle),
                                      constraints: const BoxConstraints(
                                          minWidth: 18, minHeight: 18),
                                      child: Text(
                                          '${_favoriteManager.favoriteItems.length}',
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold),
                                          textAlign: TextAlign.center),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // --- DYNAMIC CATEGORIES (FROM FIREBASE) ---
                    SizedBox(
                      height: 90,
                      child: StreamBuilder<QuerySnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection('categories')
                            .orderBy('order', descending: false)
                            .snapshots(),
                        builder: (context, snapshot) {
                          if (!snapshot.hasData)
                            return const Center(
                                child: CircularProgressIndicator());

                          var categories = snapshot.data!.docs;

                          // Add "All" option manually at the start if you want
                          return ListView.builder(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            itemCount: categories.length,
                            itemBuilder: (context, index) {
                              var catData = categories[index].data()
                                  as Map<String, dynamic>;
                              return Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: _categoryBox(
                                    catData['name'] ?? 'Unknown',
                                    catData['image'] ?? 'assets/snacks.png'),
                              );
                            },
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 25),

                    // --- POPULAR MENU (Showing All Items for now) ---
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text("Popular Menu",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 15),
                    _buildDynamicHorizontalList(
                        filterCategory: null), // null means show all

                    const SizedBox(height: 30),

                    // --- SNACKS (Filtered) ---
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text("Snacks",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 15),
                    _buildDynamicHorizontalList(filterCategory: 'Snacks'),

                    const SizedBox(height: 30),

                    // --- BEVERAGES (Filtered) ---
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text("Beverages",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 15),
                    _buildDynamicHorizontalList(filterCategory: 'Beverages'),
                  ],
                ),
              ),
            ),

            // --- BOTTOM NAV ---
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 70,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25)),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black26,
                        blurRadius: 12,
                        offset: const Offset(0, -4))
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

  // --- WIDGET: Category Box ---
  Widget _categoryBox(String name, String path) {
    final bool selected = _selectedCategory == name;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedCategory = name);
        // You can add navigation logic here if you want specific screens
      },
      child: Container(
        width: 90,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFDFF5E1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade300, width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 50,
              width: 50,
              child: path.startsWith('http')
                  ? Image.network(path,
                      fit: BoxFit.contain,
                      errorBuilder: (c, o, s) => const Icon(Icons.fastfood))
                  : Image.asset(path,
                      fit: BoxFit.contain,
                      errorBuilder: (c, o, s) => const Icon(Icons.fastfood)),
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
                  color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET: Fetch Menu from Firebase ---
  Widget _buildDynamicHorizontalList({String? filterCategory}) {
    Query query = FirebaseFirestore.instance.collection('menu');

    // Apply filter if provided
    if (filterCategory != null) {
      query = query.where('category', isEqualTo: filterCategory);
    }

    return SizedBox(
      height: 200,
      child: StreamBuilder<QuerySnapshot>(
        stream: query.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Container(
              alignment: Alignment.center,
              width: MediaQuery.of(context).size.width,
              child: const Text("No items available",
                  style: TextStyle(color: Colors.grey)),
            );
          }

          var items = snapshot.data!.docs;

          return ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: items.length,
            itemBuilder: (_, i) {
              var data = items[i].data() as Map<String, dynamic>;

              // Map Firebase Fields to UI
              String title = data['name'] ?? 'Unknown';
              String subtitle = data['description'] ?? 'Delicious food';
              num price = data['price'] ?? 0;
              String image = data['image_url'] ?? '';

              return Padding(
                padding: EdgeInsets.only(right: i == items.length - 1 ? 0 : 15),
                child: _buildMenuCard(title, subtitle, price, image),
              );
            },
          );
        },
      ),
    );
  }

  // --- WIDGET: Menu Card ---
  Widget _buildMenuCard(
      String title, String subtitle, num price, String imagePath) {
    final int quantity = _itemQuantities[title] ?? 0;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FoodDetailScreen(
              title: title,
              subtitle: subtitle,
              price: "₹$price",
              imagePath: imagePath,
            ),
          ),
        );
      },
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFC8E6C9).withAlpha(100),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: SizedBox(
                  height: 80,
                  width: 100,
                  child: imagePath.startsWith('http')
                      ? Image.network(imagePath,
                          fit: BoxFit.cover,
                          errorBuilder: (c, o, s) =>
                              const Icon(Icons.image, color: Colors.grey))
                      : Image.asset(imagePath,
                          fit: BoxFit.cover,
                          errorBuilder: (c, o, s) =>
                              const Icon(Icons.image, color: Colors.grey)),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            Text(subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, color: Colors.grey)),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("₹$price",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                quantity == 0
                    ? GestureDetector(
                        onTap: () => _incrementQuantity(
                            title, subtitle, price, imagePath),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.green)),
                          child: const Icon(Icons.add,
                              size: 14, color: Colors.green),
                        ),
                      )
                    : Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 2),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: Colors.green)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GestureDetector(
                              onTap: () => _decrementQuantity(title),
                              child: const Icon(Icons.remove,
                                  size: 14, color: Colors.green),
                            ),
                            const SizedBox(width: 6),
                            Text('$quantity',
                                style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black)),
                            const SizedBox(width: 6),
                            GestureDetector(
                              onTap: () => _incrementQuantity(
                                  title, subtitle, price, imagePath),
                              child: const Icon(Icons.add,
                                  size: 14, color: Colors.green),
                            ),
                          ],
                        ),
                      ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    return GestureDetector(
      onTap: () {
        if (index == 1) {
          Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CartScreen(newItem: {})))
              .then((_) => setState(() {}));
        } else if (index == 2) {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => const NotificationScreen()));
        }
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(icon, size: 28, color: Colors.black),
          if (index == 1 && _cartManager.itemCount > 0)
            Positioned(
              right: -6,
              top: -6,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                    color: Colors.green, shape: BoxShape.circle),
                constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                child: Text('${_cartManager.itemCount}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center),
              ),
            ),
        ],
      ),
    );
  }
}
