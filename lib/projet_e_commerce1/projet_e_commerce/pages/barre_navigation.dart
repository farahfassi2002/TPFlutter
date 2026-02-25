import 'package:flutter/material.dart';
import 'package:projet/projet_e_commerce1/projet_e_commerce/pages/home_page.dart';

class BarreNavigationScreen extends StatefulWidget {
  const BarreNavigationScreen({super.key});

  @override
  State<BarreNavigationScreen> createState() => _BarreNavigationScreenState();
}

class _BarreNavigationScreenState extends State<BarreNavigationScreen> {
  int clickedIndex = 0;

  final List<Widget> pages = [
    HomePage(),
    Scaffold(body: Center(child: Text("Liste des Produits"))),
    Scaffold(body: Center(child: Text("Mon Panier"))),
    Scaffold(body: Center(child: Text("Favoris"))),
    Scaffold(body: Center(child: Text("Profile"))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[clickedIndex], 
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            clickedIndex = index;
          });
        },
        currentIndex: clickedIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color.fromARGB(164, 179, 178, 178),
        selectedItemColor: Colors.white,
        unselectedItemColor: const Color.fromARGB(255, 227, 83, 160),
        selectedFontSize: 14,
        selectedLabelStyle: TextStyle(color: Colors.white),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Acceuil"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Liste des Produits"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Mon Panier"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favoris"),
          BottomNavigationBarItem(icon: Icon(Icons.face_2), label: "Profile"),
        ],
      ),
    );
  }
}