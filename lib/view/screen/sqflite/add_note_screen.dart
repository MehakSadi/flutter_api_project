import 'package:flutter/material.dart';
import 'package:flutter_api_project/database/my_databas.dart';
import 'package:flutter_api_project/view/model/sqli_not_modl.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  TextEditingController title = TextEditingController();
  TextEditingController body = TextEditingController();
  MyDatabas database = MyDatabas();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Add note screen ',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: Colors.amber,
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            TextFormField(
              controller: title,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.black),
                ),
                hintText: 'Title',
              ),
            ),

            SizedBox(height: 10),
            TextFormField(
              controller: body,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.black),
                ),
                hintText: 'body',
              ),
            ),

            SizedBox(height: 17),

            ElevatedButton(
              onPressed: () async {
                SqliNotModl note = SqliNotModl(
                  title: title.text,
                  body: body.text,
                );
                await database.insertNote(note);
                Navigator.pop(context);
              },
              child: Text(
                'Save Note',
                style: TextStyle(fontSize: 17, color: Colors.amber),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
