import 'package:flutter/material.dart';
import 'package:projet/projet_e_commerce1/projet_e_commerce/myWidgets/image_carousel.dart';
import 'package:projet/projet_e_commerce1/projet_e_commerce/myWidgets/image_categorie.dart';
import 'package:projet/projet_e_commerce1/projet_e_commerce/myWidgets/image_marque.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Page d'accueil"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ImageCarousel(),
          Container(
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.all(10),
            child: Text(
              "Catégories",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          ImageCategorie(),
          Container(
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.all(10),
            child: Text(
              "Marques",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          ImageMarque(),

          
        ],

      ),
    );

  }
}
