import 'package:flutter/material.dart';
import 'package:flutter_hive/models/notes_model.dart';
import 'package:hive_flutter/adapters.dart';
import 'hive_services.dart';
import 'noteBottomSheet.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        title: const Text("Flutter Hive", style: TextStyle(color: Colors.white),),
      ),

      body: ValueListenableBuilder(
          valueListenable: HiveServices.box.listenable(),
          builder: (context, Box box, widget) {
            return box.length == 0?
                const Center(child: Text("No Note Found!", style: TextStyle(fontSize: 20),),)
                : ListView.builder(
                itemCount: box.length,
                itemBuilder: (context, index){
                  NoteModel noteModel = box.getAt(index);
                  return ListTile(
                    title: Text(noteModel.title.toString()),
                    subtitle: Text(noteModel.note.toString()),

                    trailing: PopupMenuButton(
                      icon: const Icon(Icons.more_vert),
                      itemBuilder: (context)=> [
                        PopupMenuItem(
                            onTap: (){
                              noteBottomSheet(
                                context,
                                index: index,
                                title: noteModel.title.toString(),
                                note: noteModel.note.toString()
                              );
                              },
                            child: const ListTile(title: Text("Edit"),trailing: Icon(Icons.edit),)
                        ),
                        PopupMenuItem(
                            onTap: (){HiveServices().deleteUser(index: index);},
                            child: const ListTile(title: Text("Delete"),trailing: Icon(Icons.delete),)
                    ),
                  ],
                ),

                  );
                }
            );
          }
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
          onPressed: (){noteBottomSheet(context);}
      ),
    );
  }
}