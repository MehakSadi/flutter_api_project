import 'package:flutter/material.dart';
import 'package:flutter_api_project/view/screen/auth/auth_screen.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home_Screen extends StatefulWidget {
  const Home_Screen({super.key});

  @override
  State<Home_Screen> createState() => _Home_ScreenState();
}

class _Home_ScreenState extends State<Home_Screen> {
  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () async {
              final SharedPreferences? prefs = await _prefs;
              prefs?.clear();
              Get.offAll(AuthScreen());
            },
            child: Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),

      body: Column(
        children: [
          Text('Welcome Home'),
          TextButton(
            onPressed: () async {
              final SharedPreferences? prefs = await _prefs;
              print(prefs?.get('token'));
            },
            child: Text('Print token'),
          ),
        ],
      ),
    );
  }
}
