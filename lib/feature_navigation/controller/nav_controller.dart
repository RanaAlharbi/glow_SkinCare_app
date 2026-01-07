import 'package:flutter/material.dart';
import 'package:glow_app/feature_cart/screen/cart_screen.dart';
import 'package:glow_app/feature_favorites/screen/favorites_screen.dart';
import 'package:glow_app/feature_home/screen/home_screen.dart';
import 'package:glow_app/feature_profile/screen/profile_screen.dart';

class NavigationController {
  int currentIndex = 0;
  final String userName;

  NavigationController(this.userName);

  late final List<Widget> screens = [
    HomeScreen(userName: userName),
    const CartScreen(),
    const FavoritesScreen(),
    ProfileScreen(userName: userName),
  ];
}
