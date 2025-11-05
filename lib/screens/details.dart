import 'package:firstapp/Entities/game.dart';
import 'package:flutter/material.dart';

class Details extends StatefulWidget {
  static const String routeName = "/Details";
  late Game game;

  Details({super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  var quantity = 300;

  @override
  Widget build(BuildContext context) {
    widget.game = ModalRoute.of(context)?.settings.arguments as Game;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(widget.game.name, style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: ListView(
          children: [
            Image.asset(widget.game.image),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived",
              ),
            ),
            Center(
              child: Text(widget.game.price, style: TextStyle(fontSize: 20)),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Center(
                child: Text(
                  "Qantity : ${quantity}",
                  style: TextStyle(fontSize: 15),
                ),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  quantity--;
                });
                print(quantity);
              },
              icon: Icon(Icons.shopping_basket_outlined),
              label: Text("Purchase", style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}
