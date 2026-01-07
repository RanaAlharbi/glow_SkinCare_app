import 'package:flutter/material.dart';
import 'package:glow_app/feature_navigation/controller/nav_controller.dart';
import 'package:easy_localization/easy_localization.dart';

class NavigationScreen extends StatefulWidget {
  final String userName;
  const NavigationScreen({super.key, required this.userName});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  late NavigationController controller;

  @override
  void initState() {
    super.initState();
    controller = NavigationController(widget.userName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: controller.currentIndex,
        onTap: (index) {
          setState(() {
            controller.currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            label: tr("home"),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.shopping_cart_outlined),
            label: tr("cart"),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.favorite_border),
            label: tr("favorites"),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            label: tr("profile"),
          ),
        ],
      ),
      body: controller.screens[controller.currentIndex],
    );
  }
}
