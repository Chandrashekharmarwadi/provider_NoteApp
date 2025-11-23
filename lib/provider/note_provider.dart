import 'package:flutter/material.dart';
import 'package:my_practice_project/database/notes_database.dart';
import 'package:my_practice_project/model/note_model.dart';

class NotesProvider extends ChangeNotifier {
  DbHelper db = DbHelper.db;
  List<NoteModel> arrNots = [];

  fetchInitialNotes() async {
    arrNots = await db.getNotes();
    notifyListeners();
  }

  List<NoteModel> fetchNotes() {
    fetchInitialNotes();
    return arrNots;
  }

  addNotes(NoteModel notemodel) async {
    var check = await db.addData(notemodel);
    if (check) {
      arrNots = await db.getNotes();
      notifyListeners();
    }
  }

  updateNotes(NoteModel notemodel) async{
    var check = await db.updateData(notemodel);
    if(check){
      arrNots = await db.getNotes();
      notifyListeners();
    }
  }

  deleteNotes(int id)async{
    var check = await db.deleteData(id);
    if(check){
      arrNots = await db.getNotes();
      notifyListeners();
    }
  }
}
