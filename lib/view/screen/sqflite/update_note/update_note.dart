import 'package:flutter/material.dart';
import 'package:flutter_api_project/database/my_databas.dart';
import 'package:flutter_api_project/view/model/sqli_not_modl.dart';

class UpdateNote extends StatefulWidget {
  final SqliNotModl notModl;
  UpdateNote({super.key, required this.notModl});

  @override
  State<UpdateNote> createState() => _UpdateNoteState();
}

class _UpdateNoteState extends State<UpdateNote> {
  @override
  TextEditingController title = TextEditingController();
  TextEditingController body = TextEditingController();
  MyDatabas database = MyDatabas();

  @override
  void initState() {
    title.text = widget.notModl.title;
    body.text = widget.notModl.body;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Updated note screen ',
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
                  id: widget.notModl.id,
                  title: title.text,
                  body: body.text,
                );
                await database.updateNote(note);
                Navigator.pop(context);
              },
              child: Text(
                'Updated Note',
                style: TextStyle(fontSize: 17, color: Colors.amber),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
