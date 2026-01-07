import 'package:flutter/material.dart';
import 'package:glow_app/app_colors.dart';
import 'package:glow_app/feature_home/controller/home_controller.dart';
import 'package:glow_app/feature_home/widget/search_widget.dart';
import 'package:glow_app/feature_home/widget/product_grid.dart';
import 'package:easy_localization/easy_localization.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  const HomeScreen({super.key, required this.userName});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late HomeController controller;
  late TabController _tabController;

  // list of categories with translation keys
  final List<Map<String, String>> categories = [
    {"key": "cleanser", "image": "assets/images/cleanser_1.jpg"},
    {"key": "moisturizer", "image": "assets/images/moistrizer_1.jpg"},
    {"key": "serum", "image": "assets/images/serum_1.webp"},
    {"key": "protect", "image": "assets/images/protections.jpg"},
  ];

  final Map<String, List<Map<String, dynamic>>> categoryProducts = {
    "cleanser": [
      {"key": "foam_cleanser", "imagePath": "assets/images/cleanser_1.jpg", "price": 45.0},
      {"key": "gel_cleanser", "imagePath": "assets/images/cleanser_2.webp", "price": 80.0},
      {"key": "cream_cleansers", "imagePath": "assets/images/cleanser_3.webp", "price": 66.99},
      {"key": "gel_cleanser", "imagePath": "assets/images/cleanser_4.jpg", "price": 150.0},
    ],
    "moisturizer": [
      {"key": "aloe_moisturizer", "imagePath": "assets/images/moistrizer_2.jpg", "price": 20.0},
      {"key": "cream_moisturizer", "imagePath": "assets/images/moistrizer_1.jpg", "price": 18.0},
    ],
    "serum": [
      {"key": "vitamin_c_serum", "imagePath": "assets/images/serum_1.webp", "price": 25.0},
      {"key": "hyaluronic_serum", "imagePath": "assets/images/serum_2.webp", "price": 30.0},
    ],
    "protect": [
      {"key": "sunscreen", "imagePath": "assets/images/protections.jpg", "price": 25.0},
    ],
  };

  @override
  void initState() {
    super.initState();
    controller = HomeController(userName: widget.userName);
    _tabController = TabController(length: categories.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
               tr("hello", namedArgs: {"name": controller.userName}),
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: [
               
                IconButton(
                  icon: const Icon(Icons.language, color: AppColors.primary),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(tr("change_lang")),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextButton(
                              onPressed: () {
                                context.setLocale(const Locale('en'));
                                Navigator.pop(context);
                              },
                              child: Text(tr("english")),
                            ),
                            TextButton(
                              onPressed: () {
                                context.setLocale(const Locale('ar'));
                                Navigator.pop(context);
                              },
                              child: Text(tr("arabic")),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                CircleAvatar(
                  radius: 30,
                  backgroundImage: const AssetImage('assets/images/profile_pic.jpg'),
                ),
              ],
            ),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: AppColors.primary),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage('assets/images/profile_pic.jpg'),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    controller.userName,
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, color: AppColors.primary),
              title: Text(tr("home")),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.settings, color: AppColors.primary),
              title: Text(tr("settings")),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.logout, color: AppColors.primary),
              title: Text(tr("logout")),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                SearchField(),
                const SizedBox(height: 16),
                SizedBox(
                  height: 90,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final selected = _tabController.index == index;
                      final category = categories[index];
                      return GestureDetector(
                        onTap: () => setState(() => _tabController.index = index),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 32,
                                backgroundImage: AssetImage(category['image']!),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                tr("categories.${category['key']}"),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: selected ? AppColors.primary : Colors.black,
                                  fontWeight: selected ? FontWeight.w900 : FontWeight.normal,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: categories.map((category) {
                return SingleChildScrollView(
                  child: ProductGrid(
                    products: categoryProducts[category['key']]!.map((p) {
                      return {
                        "name": tr("products.${p['key']}"),
                        "imagePath": p['imagePath'],
                        "price": p['price'],
                      };
                    }).toList(),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
