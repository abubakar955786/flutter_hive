import 'package:flutter/material.dart';
import 'hive_services.dart';
import 'models/notes_model.dart';

noteBottomSheet (BuildContext context, {int? index, String? title, String? note}) {

  TextEditingController titleController = TextEditingController();
  TextEditingController noteController = TextEditingController();

  if(index == null){
    titleController.clear();
    noteController.clear();
  }else{
    titleController.text = title.toString();
    noteController.text = note.toString();
  }

  showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_){
        return Container(
          height: 300,
          width: double.infinity,
          margin: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          child: Column(
            children: [
              const Text('Add Note', style: TextStyle(fontSize: 20),),
              const SizedBox(height: 4,),
              TextFormField(
                controller: titleController,
                maxLines: 1,
                style: const TextStyle(fontSize: 22,fontWeight: FontWeight.w500),
                // autofocus: true,
                decoration: const InputDecoration(
                  hintText: "Title",
                  border: InputBorder.none,
                ),
              ),
              TextFormField(
                controller: noteController,
                style: const TextStyle(fontSize: 20,fontWeight: FontWeight.w400),
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: "Note",
                  border: InputBorder.none,
                ),
              ),

              const Spacer(),

              SizedBox(
                height: 45,
                width: double.infinity,
                child: ElevatedButton(
                    onPressed: (){
                      NoteModel noteModel = NoteModel(
                          title: titleController.text.toString(),
                          note: noteController.text.toString());

                      if(index == null){
                        HiveServices().addUser(noteModel: noteModel);
                      }else{
                        HiveServices().updateUser(index: index, noteModel: noteModel);
                      }
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurpleAccent
                    ),
                    child: Text(index == null?"Create":"Update", style: const TextStyle(color: Colors.white),)),
              )
            ],
          ),
        );
      }
  );
}