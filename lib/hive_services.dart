import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'models/notes_model.dart';

class HiveServices {
  static const boxName = "user_notes_box";

  // Get reference to an already opened box
  static Box<NoteModel> box = Hive.box<NoteModel>(boxName);

  /// Add new user
  Future<void> addUser({required NoteModel noteModel}) async {
    await box.add(noteModel);
  }

  /// update user data
  Future<void> updateUser({required int index,required NoteModel noteModel}) async {
    await box.putAt(index,noteModel);
  }

  /// delete user
  Future<void> deleteUser({required int index}) async {
    await box.deleteAt(index);
  }

}