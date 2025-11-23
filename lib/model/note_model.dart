import 'package:my_practice_project/database/notes_database.dart';

class NoteModel {
  int? noteid;
  String title;
  String desc;

  NoteModel({required this.title, required this.desc, this.noteid});
  factory NoteModel.fromMap(Map<String, dynamic> map) {
    return NoteModel(
      title: map[DbHelper.Column_Title],
      desc: map[DbHelper.Column_Desc],
      noteid: map[DbHelper.Column_Id],
    );
  }

  Map<String,dynamic> toMap(){
    return {
      DbHelper.Column_Id:noteid,
      DbHelper.Column_Title:title,
      DbHelper.Column_Desc:desc
    };
  }
}
