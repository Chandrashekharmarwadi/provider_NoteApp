import 'dart:io';
import 'package:my_practice_project/model/note_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  /* DbHelper._();
  static final DbHelper instance = DbHelper._();*/
  static final DbHelper db = DbHelper();
  Database? _database;
  static const Column_Table = 'NoteId';
  static const Column_Id = 'NoteId';
  static const Column_Title = 'NoteTitle';
  static const Column_Desc = 'NoteDesc';

  Future<Database> getDb() async {
    if (_database != null) {
      return _database!;
    } else {
      return await initDb();
    }
  }

  Future<Database> initDb() async {
    Directory directory = await getApplicationDocumentsDirectory();
    var dbPath = join(directory.path + 'notedb.db');
    return openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) {
        db.execute(
          "create table $Column_Table( $Column_Id integer primary key autoincrement, $Column_Title text, $Column_Desc text )",
        );
      },
    );
  }

  Future<bool> addData(NoteModel notemodel) async {
    var db = await getDb();
    int count = await db.insert(Column_Table, notemodel.toMap());
    return count > 0;
  }

  Future<List<NoteModel>> getNotes() async {
    var db = await getDb();
    List<NoteModel> listNotes = [];
    var data = await db.query(Column_Table);
    for (Map<String, dynamic> eachdata in data) {
      NoteModel noteModel = NoteModel.fromMap(eachdata);
      listNotes.add(noteModel);
    }
    return listNotes;
  }

  Future<bool> updateData(NoteModel notemodel) async {
    var db = await getDb();
    int count = await db.update(
      Column_Table,
      notemodel.toMap(),
      where: "$Column_Id=${notemodel.noteid}",
    );
    return count > 0;
  }

  Future<bool> deleteData(int id) async {
    var db = await getDb();
    var count1 = await db.delete(
      Column_Table,
      where: "$Column_Id=?",
      whereArgs: [id.toString()],
    );
    return count1 > 0;
  }
}
