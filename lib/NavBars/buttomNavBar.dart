import 'package:firstapp/screens/basket.dart';
import 'package:firstapp/screens/home.dart';
import 'package:firstapp/screens/library.dart';
import 'package:flutter/material.dart';

class Buttomnavbar extends StatefulWidget {
  static const String routeName = "/";

  Buttomnavbar({super.key});

  @override
  State<Buttomnavbar> createState() => _ButtomnavbarState();
}

class _ButtomnavbarState extends State<Buttomnavbar> {
  List<Widget> pages = [Home(), Library(), Basket()];

  var mcurrentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[mcurrentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: mcurrentIndex,
        onTap: (value) {
          setState(() {
            mcurrentIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: "Library"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_basket),
            label: "Basket",
          ),
        ],
      ),
    );
  }
}
