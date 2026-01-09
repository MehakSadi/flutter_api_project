import 'package:flutter/material.dart';
import 'package:flutter_api_project/database/my_databas.dart';
import 'package:flutter_api_project/view/model/sqli_not_modl.dart';
import 'package:flutter_api_project/view/screen/sqflite/add_note_screen.dart';
import 'package:flutter_api_project/view/screen/sqflite/update_note/update_note.dart';
import 'package:path/path.dart';

class SqfliteDatabase extends StatefulWidget {
  const SqfliteDatabase({super.key});

  @override
  State<SqfliteDatabase> createState() => _SqfliteDatabaseState();
}

class _SqfliteDatabaseState extends State<SqfliteDatabase> {
  MyDatabas databas = MyDatabas();

  void refreshScreen() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            ' SqfLite Locatal database',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 21,
              color: Colors.amber,
            ),
          ),
        ),
      ),

      body: FutureBuilder(
        future: databas.getNotes(),
        builder: (Context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (snapshot.hasData && snapshot.data != null) {
            List<SqliNotModl> notes = snapshot.data!;
            return ListView(
              children: [
                for (var note in notes)
                  ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (Context) => UpdateNote(notModl: note),
                        ),
                      ).then((value) => refreshScreen());
                    },
                    title: Text(note.title),
                    subtitle: Text(note.body),
                    trailing: IconButton(
                      onPressed: () {
                        databas.deleteNote(note);
                        refreshScreen();
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ),
              ],
            );
          }
          return Center(child: Text('Empty'));
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNoteScreen()),
          ).then((value) {
            //
            refreshScreen();
          });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
