import 'package:firstapp/Cells/library_cell.dart';
import 'package:firstapp/Entities/game.dart';
import 'package:flutter/material.dart';

class Library extends StatelessWidget {
  static const String routeName = "/Library";
  var games = [
    Game("lib/assets/dmc5.jpg", "devils may cry", "200 TND"),
    Game("lib/assets/fifa.jpg", "Fifa", "300 TND"),
    Game("lib/assets/minecraft.jpg", "MineCraft", "100 TND"),
    Game("lib/assets/nfs.jpg", "dNeed for speed", "200 TND"),
    Game("lib/assets/re8.jpg", "Resident evil", "200 TND"),
    Game("lib/assets/nfs.jpg", "dNeed for speed", "200 TND"),
    Game("lib/assets/re8.jpg", "Resident evil", "200 TND"),
    Game("lib/assets/nfs.jpg", "dNeed for speed", "200 TND"),
  ];
  Library({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(
          child: Text("Library", style: TextStyle(color: Colors.white)),
        ),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: games.length,
        itemBuilder: (context, index) {
          return LibraryCell(games[index]);
        },
      ),
    );
  }
}
