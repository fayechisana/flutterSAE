import 'package:firstapp/Entities/game.dart';
import 'package:firstapp/Cells/game_cell.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  static const routeName = "/Home";
  var games = [
    GameCell(Game("lib/assets/dmc5.jpg", "devils may cry", "200 TND")),
    GameCell(Game("lib/assets/fifa.jpg", "Fifa", "300 TND")),
    GameCell(Game("lib/assets/minecraft.jpg", "MineCraft", "100 TND")),
    GameCell(Game("lib/assets/nfs.jpg", "dNeed for speed", "200 TND")),
    GameCell(Game("lib/assets/re8.jpg", "Resident evil", "200 TND")),
    GameCell(Game("lib/assets/nfs.jpg", "dNeed for speed", "200 TND")),
    GameCell(Game("lib/assets/re8.jpg", "Resident evil", "200 TND")),
    GameCell(Game("lib/assets/nfs.jpg", "dNeed for speed", "200 TND")),
    GameCell(Game("lib/assets/re8.jpg", "Resident evil", "200 TND")),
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
