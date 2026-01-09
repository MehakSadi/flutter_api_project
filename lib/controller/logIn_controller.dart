import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_api_project/utils/Api_end_point.dart';
import 'package:flutter_api_project/view/screen/login_&_register/home_screen.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class LoginController extends GetxController {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  Future<void> loginWithEmail() async {
    try {
      var url = Uri.parse(
        ApiEndPoint.baseUrl + ApiEndPoint.authEndPoints.registerEmail,
      );

      Map body = {
        'email': emailcontroller.text.trim(),
        'password': passwordcontroller.text.trim(),
      };
      var headers = {'Content-Type': 'application/json'};

      http.Response resresponse = await http.post(
        url,
        body: jsonEncode(body),
        headers: headers,
      );

      if (resresponse.statusCode == 200) {
        final json = jsonDecode(resresponse.body);
        if (json['code'] == 0) {
          var token = json['data']['Token'];
          print(token);
          final SharedPreferences? prefs = await _prefs;

          await prefs?.setString('token', token);

          emailcontroller.clear();
          passwordcontroller.clear();
          Get.offAll(Home_Screen());
        } else {
          throw jsonDecode(resresponse.body)['Message'] ??
              'Unknown Errors occured';
        }
      } else {
        throw jsonDecode(resresponse.body)['Message'] ??
            'Unknown Errors occured';
      }
    } catch (e) {
      Get.back();
      showDialog(
        context: Get.context!,
        builder: (context) {
          return SimpleDialog(
            title: Text('Errors'),
            contentPadding: EdgeInsets.all(20),
            children: [Text(e.toString())],
          );
        },
      );
    }
  }
}
