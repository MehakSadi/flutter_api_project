import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_api_project/view/screen/profile.dart';
import 'package:http/http.dart' as http;

class SignupApi extends StatefulWidget {
  const SignupApi({super.key});

  @override
  State<SignupApi> createState() => _SignupApiState();
}

class _SignupApiState extends State<SignupApi> {
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  void dispose() {
    username.dispose();
    password.dispose();
    super.dispose();
  }

  //or
  // remove this line and add add in try/catch
  String baseUrl = 'https://dummyjson.com';
  bool loading = false;

  void login() async {
    setState(() {
      loading = true;
    });
    try {
      //Here
      // http.post(Uri.parse('https://dummyjson.com/auth/login'));
      // or thiss one is corrected....
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        body: jsonEncode({
          'username': username.text.trim(),
          'password': password.text.trim(),
          // 'expiresInMins': 30,
        }),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String token = data['accessToken'] ?? data['token'];

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Profile(token: token)),
        );
      } else {
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(content: Text('Login Failed: Check credentials')),
        // );
        print('Login failed: ${response.body}');
      }
    } catch (e) {
      print('Login error: $e');
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text('LogIn & Signup with Rest API with Null safety'),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            TextField(
              controller: username,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                  borderRadius: BorderRadius.circular(12),
                ),

                hintText: 'User Name',
                prefixIcon: Icon(Icons.email),
              ),
            ),

            SizedBox(height: 10),
            TextField(
              controller: password,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                  borderRadius: BorderRadius.circular(12),
                ),

                hintText: 'Password',
                prefixIcon: Icon(Icons.lock),
              ),
            ),

            SizedBox(height: 20),
            loading
                ? Center(child: CircularProgressIndicator())
                : ElevatedButton(
                    onPressed: login,
                    child: Text(
                      'LogIn',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
