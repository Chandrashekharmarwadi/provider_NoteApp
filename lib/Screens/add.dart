import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:my_practice_project/custom/CustomTextField.dart';
import 'package:my_practice_project/custom/customButton.dart';
import 'package:my_practice_project/model/note_model.dart';
import 'package:my_practice_project/provider/note_provider.dart';
import 'package:provider/provider.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  addNotes(String title, String desc) async {
    if (title == '' && desc == '') {
      return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(title: Text("Enter Required Fields"));
        },
      );
    } else {
      context.read<NotesProvider>().addNotes(
        NoteModel(title: title, desc: desc),
      );


      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber, title: Text('Add Data')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            customTextfield(
              controller: titleController,
              text: 'Enter the titlle',
              toHide: false,
            ),
            customTextfield(
              controller: descController,
              text: 'Enter the Descreption',
              toHide: false,
            ),
            CustomButtonRequired(
              onPressed: () {
                addNotes(
                  titleController.text.toString(),
                  descController.text.toString(),
                );
              },
              textButton: 'Add Data',
            ),
          ],
        ),
      ),
    );
  }
}
