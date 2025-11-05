import 'package:firstapp/CustomWidget/customWidgetDecoration.dart';
import 'package:flutter/material.dart';

class Signup extends StatelessWidget {
  static const routeName = "/Signup";
  late String username, email, password, birthdate, address;
  GlobalKey<FormState> currentKey = GlobalKey();
  Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(
          child: Text("Sign up", style: TextStyle(color: Colors.white)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: currentKey,
          child: ListView(
            children: [
              Image.asset("lib/assets/minecraft.jpg"),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: TextFormField(
                  decoration: Customwidgetdecoration(
                    "username",
                    "enter your username",
                    Icon(Icons.person),
                  ).custopmInputDeco(),
                  onSaved: (newValue) => username = newValue!,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "username should not be empty";
                    }
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: TextFormField(
                  decoration: Customwidgetdecoration(
                    "email",
                    "enter your email",
                    Icon(Icons.email),
                  ).custopmInputDeco(),
                  onSaved: (newValue) => email = newValue!,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "email should not be empty";
                    }
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: TextFormField(
                  obscureText: true,
                  decoration: Customwidgetdecoration(
                    "password",
                    "enter your password",
                    Icon(Icons.password),
                  ).custopmInputDeco(),
                  onSaved: (newValue) => password = newValue!,
                  validator: (value) {
                    if (value!.length < 8) {
                      return "password should have 8 characters";
                    }
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: TextFormField(
                  decoration: Customwidgetdecoration(
                    "birthdate",
                    "enter your birthdate",
                    Icon(Icons.cake),
                  ).custopmInputDeco(),
                  onSaved: (newValue) => birthdate = newValue!,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: TextFormField(
                  decoration: Customwidgetdecoration(
                    "address",
                    "enter your address",
                    Icon(Icons.home),
                  ).custopmInputDeco(),
                  onSaved: (newValue) => address = newValue!,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  if (currentKey.currentState!.validate()) {
                    currentKey.currentState!.save();
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Sign up"),
                          content: Text("User added !!"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("OK"),
                            ),
                          ],
                        );
                      },
                    );
                  }
                },
                child: Text("submit", style: TextStyle(fontSize: 20)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
