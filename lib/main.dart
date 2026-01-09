import 'package:flutter/material.dart';
import 'package:flutter_api_project/view/screen/Shared_Prefrence/home_screen.dart';
import 'package:flutter_api_project/view/screen/auth/auth_screen.dart';
import 'package:flutter_api_project/view/screen/complx_json_future_buildr.dart';
import 'package:flutter_api_project/view/screen/json_custom_modle.dart';
import 'package:flutter_api_project/view/screen/json_mdl_home_screen.dart';
import 'package:flutter_api_project/view/screen/login_&_register/home_screen.dart';
import 'package:flutter_api_project/view/screen/put_post_api.dart';
import 'package:flutter_api_project/view/screen/signup_api.dart';
import 'package:flutter_api_project/view/screen/sqflite/sqflite_database.dart';
import 'package:flutter_api_project/view/screen/upload_image.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
// import 'package:flutter_api_project/view/screen/json_mdl_home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsFlutterBinding.ensureInitialized();
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: AuthScreen(),
      // SqfliteDatabase(),
      // HomeScreen(),
      // UploadImage(),
      // SignupApi(),
      // PutPostApi(),
      // JsonCustomModle(),
      // JsonMdlHomeScreen(),
      // const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center());
  }
}
