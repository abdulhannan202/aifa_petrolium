import 'package:flutter/material.dart';

import '../Core/Apicalls.dart';
import '../Core/Endpoints.dart';
import '../Core/Prefrences.dart';

class LogoutApi extends ChangeNotifier {

  Future<bool> logout(BuildContext context) async {
    try {
      final username =
      AppPreferences.getString(AppPreferences.username);

      final body = {
        "p_operation": 5,
        "p_username": username,
      };

      final result = await ApiCalls.post(
        url: Endpoints.loginurl,
        body: body,
      );

      if (result == null) {
        return false;
      }

      if (result["status"] == "success") {
        await AppPreferences.setBoolean(
          AppPreferences.isLoggedIn,
          false,
        );

        await AppPreferences.removeKey(
          AppPreferences.username,
        );

        await AppPreferences.removeKey(
          AppPreferences.password,
        );

        return true;
      }

      return false;
    } catch (e) {
      debugPrint("Logout Error => $e");
      return false;
    }
  }
}