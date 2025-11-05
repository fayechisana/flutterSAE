import 'dart:async';

import 'package:firstapp/Entities/User.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  Future<void> SaveUser(User user) async {
    await SharedPreferences.getInstance().then((sp) {
      sp.setString("current_user_name", user.name);
      sp.setString("current_user_email", user.email);
      print("User saved !!");
    });
  }

  Future<User> getUser() async {
    User u = User();
    await SharedPreferences.getInstance().then((sp) {
      u.name = sp.getString("current_user_name")!;
      u.email = sp.getString("current_user_email")!;
    });
    return u;
  }
}
