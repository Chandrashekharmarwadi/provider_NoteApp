import 'package:flutter/material.dart';
import 'package:my_practice_project/Screens/update.dart';
import 'package:my_practice_project/model/note_model.dart';
import 'package:my_practice_project/provider/note_provider.dart';
import 'package:provider/provider.dart';

import 'add.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getInitialNotes();
  }

  getInitialNotes() {
    context.read<NotesProvider>().fetchInitialNotes();
    /*context.read<NotesProvider>().getNotes();*/
  }

  deleteData(int deleteId){
    context.read<NotesProvider>().deleteNotes(deleteId);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<NotesProvider>(
      builder: (_, data, __) {
        var currentData = data.fetchNotes();
        return Scaffold(
          appBar: AppBar(
            title: Text('Note App'),
            backgroundColor: Colors.amber,
          ),
          body: ListView.builder(
            itemBuilder: (_, index) {
              return ListTile(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => UpdateNotes(
                        title: currentData[index].title,
                        desc: currentData[index].desc,
                        note_id: currentData[index].noteid,
                      ),
                    ),
                  );
                },
                leading: CircleAvatar(
                  child: Text('${currentData[index].noteid}'),
                ),
                title: Text('${currentData[index].title}'),
                subtitle: Text('${currentData[index].desc}'),
                trailing: IconButton(onPressed: (){
                  deleteData(currentData[index].noteid!);
                }, icon: Icon(Icons.delete)),
              );
            },
            itemCount: currentData.length,
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.red,
            child: Icon(Icons.add, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddScreen()),
              );
            },
          ),
        );
      },
    );
  }
}
