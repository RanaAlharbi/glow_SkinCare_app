import 'package:flutter/material.dart';
import 'package:glow_app/app_colors.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String imagePath;
  final double price;

  const ProductCard({
    super.key,
    required this.name,
    required this.imagePath,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Bottom Sheet for product details
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) => Container(
            width: double.infinity, 
            padding: EdgeInsets.all(16),
            height: 500,
            child: Column(
              children: [
                Text(name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 16),
                Image.asset(imagePath, height: 200, fit: BoxFit.cover),
                SizedBox(height: 16),
                Text("\$$price", style: TextStyle(color: AppColors.primary)),
                SizedBox(height: 10),
                ElevatedButton(onPressed: () {}, child: Text("Add to Cart", style: Theme.of(context).textTheme.titleSmall,)),
              ],
            ),
          ),
        );
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(imagePath, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("\$$price", style: TextStyle(color: AppColors.primary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}