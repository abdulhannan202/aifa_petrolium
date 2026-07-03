import 'dart:convert';

import 'package:http/http.dart' as http;

import 'Apiutils.dart';

class ApiCalls{
  static Future<dynamic> post({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    try {
      print("URL: $url");
      print("Request Body2: $body");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode(body),
      );

      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.body.isNotEmpty) {
        return jsonDecode(response.body);
      }

      return {
        "status": "error",
        "message": "Empty response from server"
      };
    } catch (e) {
      print("Error: $e");

      return {
        "status": "error",
        "message": e.toString(),
      };
    }

  }
  ////put ki
  static Future<dynamic> put({required String url, body, headers}) async {
    var uri = Uri.parse(url);
    print(url);
    final response = await http
        .put(uri, body: body, headers: headers)
        .timeout(const Duration(seconds: 120), onTimeout: () {
      throw "Request time out";
    });
    // print("response : ${response.body}");
    // print("status : ${response.statusCode}");
    final jsonData = jsonDecode(response.body);
    ApiUtils.printResponse(response);
    if (response.statusCode == 200) {
      return jsonData;
      // } else {
      //   throw jsonData['message'] ?? jsonData;
      // }
    } else {
      return null;
    }

  }
  static Future<dynamic> getdata1({
    required String url,
  }) async {

    var uri = Uri.parse(url);

    print("🌐 API URL: $url");

    try {

      final response = await http.get(
        uri,
        headers: {
          "Content-Type": "application/json",
        },
      ).timeout(
        const Duration(seconds: 120),
        onTimeout: () {
          throw "⏳ Request timed out";
        },
      );

      print("📡 Status Code: ${response.statusCode}");
      print("📡 Response Body: ${response.body}");

      if (response.statusCode == 200) {

        final jsonData = jsonDecode(response.body);

        print("✅ Decoded JSON: $jsonData");

        return jsonData;

      } else {

        print("❌ Error Code: ${response.statusCode}");
        return null;

      }

    } catch (e) {

      print("🔥 Exception: $e");
      return null;

    }
  }

  static Future<Map<String, dynamic>> getdata12({required String url}) async {
    final response = await http.get(Uri.parse(url));

    print("📡 Response Status Code: ${response.statusCode}");
    print("📡 Response Body: ${response.body}");

    return jsonDecode(response.body);
  }
  //getdata
  static Future<dynamic> getdata({
    required String url,
    required Map<String, dynamic> body,
  }) async {
    var uri = Uri.parse(url);
    print("🌐 API Callre: $url");
    print("📤 Request Bodyre: $body");

    try {
      final response = await http.post(
        uri,
        body: jsonEncode(body),
        headers: {
          "Content-Type": "application/json",
        },
      ).timeout(const Duration(seconds: 1200), onTimeout: () {
        throw "⏳ Request timed outr";
      });

      print("📡 Response Status Coder: ${response.statusCode}");
      print("📡 Response Headersr: ${response.headers}");
      print("📡 Response Bodymapped: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        print("📡 Decoded JSON Response: ${jsonEncode(jsonData)}");
        return jsonData; // Return the raw JSON response
      } else {
        print("❌ Error: Received non-200 status code: ${response.statusCode}");
        print("❌ Response Body: ${response.body}");
        return null;
      }
    } catch (e) {
      print('🔥 Exception: ${e.toString()}');
      return null;
    }
  }
  static Future<dynamic> simpleget({
    required String url,
  }) async {

    var uri = Uri.parse(url);

    print("🌐 API URL: $url");

    try {

      final response = await http.get(
        uri,
        headers: {
          "Content-Type": "application/json",
        },
      ).timeout(
        const Duration(seconds: 1200),
        onTimeout: () {
          throw "⏳ Request timed out";
        },
      );

      print("📡 Status Code: ${response.statusCode}");
      print("📡 Response Headers: ${response.headers}");
      print("📡 Response Body: ${response.body}");

      if (response.statusCode == 200) {

        final jsonData = jsonDecode(response.body);

        print("✅ Decoded JSON: ${jsonEncode(jsonData)}");

        return jsonData;

      } else {

        print("❌ Non-200 Status Code: ${response.statusCode}");
        print("❌ Response Body: ${response.body}");

        return null;
      }

    } catch (e) {

      print("🔥 Exception: ${e.toString()}");

      return null;
    }
  }
}
