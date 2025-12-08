
import 'package:flutter/material.dart';

class ProductTitle extends StatelessWidget {
  final String name;
  final String price;
  final String imagePath;
  final VoidCallback? onTap; // callback ajouté

  const ProductTitle({
    required this.name,
    required this.price,
    required this.imagePath,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell( // <- ajoute InkWell pour détecter le clic
      onTap: onTap, 
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(imagePath),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        price,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.teal,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Icon(Icons.favorite_border, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
