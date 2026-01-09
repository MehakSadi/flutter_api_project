import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController name = TextEditingController();
  TextEditingController age = TextEditingController();
  TextEditingController city = TextEditingController();

  void saveData() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    try {
      await preferences.setString('name', name.text);
      preferences.setInt('age', int.parse(age.text));
      await preferences.setString('city', city.text);
    } catch (e) {
      print(e);
    }
  }

  void fetchData() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    try {
      String? myName = preferences.getString('name');
      int? myAge = preferences.getInt('age');
      String? myCity = preferences.getString('city');
      print('Name: $myName, Age: $myAge, city : $myCity');
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Save data locally {Shared prefrence}',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 17, 21, 235),
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            TextFormField(
              controller: name,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.black),
                ),
                hintText: 'Name',
              ),
            ),

            SizedBox(height: 7),
            TextFormField(
              controller: age,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.black),
                ),
                hintText: 'Age',
              ),
            ),

            SizedBox(height: 7),
            TextFormField(
              controller: city,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.black),
                ),
                hintText: 'City',
              ),
            ),

            SizedBox(height: 12),
            GestureDetector(
              onTap: saveData,
              child: Container(
                width: 300,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color.fromARGB(255, 41, 7, 231),
                ),
                child: Center(
                  child: Text(
                    'Save',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 15),
            GestureDetector(
              onTap: fetchData,
              child: Container(
                width: 300,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color.fromARGB(255, 41, 7, 231),
                ),
                child: Center(
                  child: Text(
                    'Fetch',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
