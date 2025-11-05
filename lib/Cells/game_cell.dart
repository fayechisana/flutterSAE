import 'package:firstapp/screens/details.dart';
import 'package:firstapp/Entities/game.dart';
import 'package:flutter/material.dart';

class GameCell extends StatelessWidget {
  Game game;
  GameCell(this.game, {super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, Details.routeName, arguments: game);
      },
      child: Card(
        child: Container(
          padding: EdgeInsets.all(8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Image.asset(game.image, width: 200),
              Column(
                children: [
                  Text(
                    game.name,
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                  Text(
                    game.price,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
