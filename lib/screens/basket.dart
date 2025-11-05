import 'package:firstapp/Entities/User.dart';
import 'package:firstapp/Servises/user_service.dart';
import 'package:flutter/material.dart';

class Basket extends StatelessWidget {
  const Basket({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () async {
          //await UserService().SaveUser(User.full("sana", "sana@gmail.com"));
          await UserService().getUser().then((value) {
            print(value.name);
            print(value.email);
          });
        },
        child: Text("add user"),
      ),
    );
  }
}
