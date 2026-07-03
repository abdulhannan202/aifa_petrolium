import 'dart:convert';

import 'package:fbrinvoices/Core/Prefrences.dart';
import 'package:fbrinvoices/Views/Notification/Models/Notificationcount.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../../Core/Apicalls.dart';
import '../../../Core/Endpoints.dart';


class Notificationrepo extends ChangeNotifier {
  List<Notifications>? notifications;
  int unreadNotification = 0;

  bool isLoading = false;


  Future<Notificationcount?> notificationlist(

      ) async {
    try {
      int? userid =AppPreferences.getInt(AppPreferences.userid.toString());
      final url =
         "${Endpoints.notificationurl}/$userid";

      print('URL: $url');

      final result = await ApiCalls.getdata1(url: url);

      print("FULL RESULT >>> $result");

      if (result != null && result['success'] == true) {

        final abc = Notificationcount.fromJson(result);

        notifications = abc.notifications ?? [];

        print("TOTAL NOTIFICATIONS >>> ${notifications!.length}");

        notifyListeners();

        return abc; // 🔥 IMPORTANT FIX
      }

    } catch (e) {
      print("ERROR: $e");
    }

    return null;
  }
  Future<void> notificationscounts(int? userid,int? roleid) async {

    try {

      isLoading = true;
      notifyListeners();

      final url = "${Endpoints.notificationurl}?user_id=91&role_id=34";



      print('URL: $url');

      final result = await ApiCalls.getdata1(
        url: url,
      );

      print(result);

      if (result['success'] == true) {

        Notificationcount response =
        Notificationcount.fromJson(result);

        // notifications = response.notifications ?? [];

        unreadNotification = response.unreadCount ?? 0;
        print("Count is :::: $unreadNotification");

        notifyListeners();
      }

    } catch (e) {

      print("ERROR: $e");

    } finally {

      isLoading = false;
      notifyListeners();

    }
  }
  static Future<bool> markAllRead() async {
    const String url =
        'http://84.16.235.111:2167/api/notifications/mark-all-read';

    final body = {
      "user_id": 91,
      "role_id": 34,
    };

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode(body),
      );

      print("STATUS CODE: ${response.statusCode}");
      print("RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("ERROR: $e");
      return false;
    }
  }
}

