import 'package:fbrinvoices/Firebase/firebaseinit.dart';
import 'package:flutter/material.dart';

import '../BottomNavigationbar/bottomnavigationbar.dart';
import '../Core/Apicalls.dart';
import '../Core/Endpoints.dart';
import '../Core/Prefrences.dart';

class LoginApi extends ChangeNotifier {
  Future<bool> post({
    required String username,
    required String password,
    required BuildContext context,

  }) async {
    try {
      final token = Firebaseservice.token;
      print(token);
      final body = {
        "p_operation": 4,
        "p_username": username,
        "p_password": password,
        "p_fcm_token":token
      };
print("Data  to be pass at login api :::: $body");
      final result = await ApiCalls.post(
        url: Endpoints.loginurl,
        body: body,
      );
      print("Login URL: ${Endpoints.loginurl}");

      if (result == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Something went wrong"),
          ),
        );
        return false;
      }

      if (result["status"] == "success") {
        await AppPreferences.setString(
          AppPreferences.username,
          username,
        );

        await AppPreferences.setString(
          AppPreferences.password,
          password,
        );

        await AppPreferences.setBoolean(
          AppPreferences.isLoggedIn,
          true,
        );
     await AppPreferences.setInt(AppPreferences.userid.toString(),  result["user_id"]);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const MainScreen(),
          ),
        );

        return true;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result["message"] ?? "Login Failed",
          ),
          backgroundColor: Colors.red,
        ),
      );

      return false;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }
  }
  Future<bool> session({
    required String username,
    required String password,
    required BuildContext context,
  }) async {
    try {
      final body = {
        "p_operation": 4,
        "p_username": username,
        "p_password": password,
      };

      final result = await ApiCalls.post(
        url: Endpoints.loginurl,
        body: body,
      );
      print("Login URL: ${Endpoints.loginurl}");

      if (result == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Something went wrong"),
          ),
        );
        return false;
      }

      if (result["status"] == "success") {

print("Session started:::: ${result["status"]}");
        return true;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result["message"] ?? "Login Failed",
          ),
          backgroundColor: Colors.red,
        ),
      );

      return false;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }
  }
}