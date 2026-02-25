// myWidgets/categories_grid.dart
import 'package:flutter/material.dart';
import 'package:projet/projet_e_commerce1/projet_e_commerce/const/images.dart';

class ImageMarque extends StatelessWidget {
  const ImageMarque({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: listImageMarques.length,
        itemBuilder: (context, index) {
          return Row(
            children: [
              SizedBox(width: 10),
              Image.asset(
                listImageMarques[index],
                width: 155,
                height: 155,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 155,
                    height: 155,
                    color: Colors.grey[300],
                    child: Icon(Icons.broken_image, size: 40),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}