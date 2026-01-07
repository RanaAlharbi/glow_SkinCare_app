import 'package:flutter/material.dart';
import 'package:glow_app/app_colors.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  //  favorite products list
  final List<Map<String, dynamic>> favoriteProducts = [
    {"name": "Foam Cleanser", "image": "assets/images/cleanser_2.webp", "price": 12.5, "isFavorite": true},
    {"name": "Aloe Moisturizer", "image": "assets/images/cleanser_3.webp", "price": 20.0, "isFavorite": true},
    {"name": "Vitamin C Serum", "image": "assets/images/produts.webp", "price": 25.0, "isFavorite": true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Favorites"),
        centerTitle: true,
      ),
      body: favoriteProducts.isEmpty
          ? Center(
              child: Text(
                "No favorites yet!",
                style: TextStyle(fontSize: 16, color: AppColors.warmBrown),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: favoriteProducts.length,
              itemBuilder: (context, index) {
                final product = favoriteProducts[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(8),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        product['image'],
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(product['name']),
                    subtitle: Text("\$${product['price']}"),
                    trailing: IconButton(
                      icon: Icon(
                        product['isFavorite'] ? Icons.favorite : Icons.favorite_border,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        setState(() {
                          product['isFavorite'] = !product['isFavorite'];
                          if (!product['isFavorite']) {
                            favoriteProducts.removeAt(index); // remove from list if they want
                          }
                        });
                      },
                    ),
                    onTap: () {           
                    },
                  ),
                );
              },
            ),
    );
  }
}
