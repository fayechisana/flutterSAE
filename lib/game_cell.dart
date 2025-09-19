import 'package:flutter/material.dart';

class GameCell extends StatelessWidget {
  String name, price, image;
  GameCell(this.image, this.price, this.name, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: EdgeInsets.all(8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Image.asset(image, width: 200),
            Column(
              children: [
                Text(name, style: TextStyle(color: Colors.black, fontSize: 16)),
                Text(
                  price,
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
    );
  }
}
