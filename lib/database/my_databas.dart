import 'package:flutter_api_project/view/model/sqli_not_modl.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class MyDatabas {
  Future<Database> database() async {
    final database = openDatabase(
      // Set the path to the database. Note: Using the `join` function from the
      // `path` package is best practice to ensure the path is correctly
      // constructed for each platform.
      join(await getDatabasesPath(), 'notes_database.db'),
      // When the database is first created, create a table to store dogs.
      onCreate: (db, version) {
        // Run the CREATE TABLE statement on the database.
        return db.execute(
          'CREATE TABLE dogs(id INTEGER PRIMARY KEY, name TEXT, body TEXT)',
        );
      },
      // Set the version. This executes the onCreate function and provides a
      // path to perform database upgrades and downgrades.
      version: 1,
    );

    return database;
  }

  Future<List<SqliNotModl>> getNotes() async {
    List<SqliNotModl> note = [];
    final Database = await database();
    final data = await Database.query('notes');

    for (var note in data) {
      SqliNotModl myNote = SqliNotModl.fromMap(note);
      note.addAll(note);
    }
    return note;
  }

  Future<void> insertNote(SqliNotModl note) async {
    final Database = await database();
    Database.insert(
      'note',
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateNote(SqliNotModl note) async {
    final Database = await database();
    Database.update(
      'note',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<void> deleteNote(SqliNotModl note) async {
    final Database = await database();
    Database.delete('note', where: 'id = ?', whereArgs: [note.id]);
  }
}
