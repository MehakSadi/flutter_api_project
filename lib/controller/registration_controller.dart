import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_api_project/utils/Api_end_point.dart';
import 'package:flutter_api_project/view/screen/login_&_register/home_screen.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class RegistrationController extends GetxController {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  Future<void> registerWithEmail() async {
    try {
      var url = Uri.parse(
        ApiEndPoint.baseUrl + ApiEndPoint.authEndPoints.registerEmail,
        // ApiEndPoint.baseUrl + ApiEndPoint.authEndPoints.registerEmail,
      );

      Map body = {
        'name': namecontroller.text.trim(),
        'email': emailcontroller.text.trim(),
        'password': passwordcontroller.text.trim(),
      };
      var headers = {'Content-Type': 'application/json'};

      http.Response resresponse = await http.post(
        url,
        body: jsonEncode(body),
        headers: headers,
      );

      if (resresponse.statusCode == 200 || resresponse.statusCode == 201) {
        if (resresponse.body.isEmpty) {
          throw 'Server returned empty response';
        }
        final json = jsonDecode(resresponse.body);
        if (json['code'] == 0) {
          var token = json['data']['Token'];
          print(token);
          final SharedPreferences? prefs = await _prefs;

          await prefs?.setString('token', token);
          namecontroller.clear();
          emailcontroller.clear();
          passwordcontroller.clear();
          Get.off(Home_Screen());
        } else {
          throw jsonDecode(resresponse.body)['Message'] ??
              'Unknown Errors occured';
        }
      } else {
        throw jsonDecode(resresponse.body)['Message'] ??
            'Unknown Errors occured';
      }
    } catch (e) {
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
