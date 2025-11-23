import 'package:flutter/material.dart';
import 'package:my_practice_project/custom/CustomTextField.dart';
import 'package:my_practice_project/custom/customButton.dart';
import 'package:my_practice_project/model/note_model.dart';
import 'package:my_practice_project/provider/note_provider.dart';
import 'package:provider/provider.dart';

class UpdateNotes extends StatefulWidget {
  int? note_id;
  String title;
  String desc;
  UpdateNotes({super.key,required this.title,required this.desc, this.note_id});

  @override
  State<UpdateNotes> createState() => _UpdateNotesState();
}

class _UpdateNotesState extends State<UpdateNotes> {

  TextEditingController UpdateTitle = TextEditingController();
  TextEditingController UpdateDesc = TextEditingController();


  updateData(int? id,String title,String desc){
    if(title==''&& desc==''){
      return showDialog(context: context, builder: (BuildContext context){
        return AlertDialog(
          title: Text("Enter required Fields"),
        );
      });
    }
    else{
      context.read<NotesProvider>().updateNotes(NoteModel(title: title, desc: desc,noteid: id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text("Update Data"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            customTextfield(controller: UpdateTitle, text: widget.title, toHide: false),
            customTextfield(controller: UpdateDesc, text: widget.desc, toHide: false),
            CustomButtonRequired(onPressed: (){
              var title = UpdateTitle.text.toString();
              var desc = UpdateDesc.text.toString();
              updateData(widget.note_id,title,desc);
              Navigator.pop(context);
            }, textButton: "Update")
          ],
        ),
      ),
    );
  }
}
