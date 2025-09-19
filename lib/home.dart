import 'package:firstapp/game_cell.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  var games = [
    GameCell("lib/assets/dmc5.jpg", "200 TND", "devils may cry"),
    GameCell("lib/assets/fifa.jpg", "300 TND", "FIFA"),
    GameCell("lib/assets/minecraft.jpg", "440 TND", "Mine craft"),
    GameCell("lib/assets/nfs.jpg", "200 TND", "Need for speed"),
    GameCell("lib/assets/minecraft.jpg", "440 TND", "Mine craft"),
    GameCell("lib/assets/nfs.jpg", "200 TND", "Need for speed"),
    GameCell("lib/assets/minecraft.jpg", "440 TND", "Mine craft"),
    GameCell("lib/assets/nfs.jpg", "200 TND", "Need for speed"),
    GameCell("lib/assets/minecraft.jpg", "440 TND", "Mine craft"),
    GameCell("lib/assets/nfs.jpg", "200 TND", "Need for speed"),
  ];
  Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("G-Store Esprit", style: TextStyle(color: Colors.white)),
      ),
      body: ListView.builder(
        itemCount: games.length,
        itemBuilder: (context, index) {
          return games[index];
        },
      ),
    );
  }
}
