import 'package:flutter/material.dart';
import 'package:flutter_hive/hive_services.dart';
import 'package:flutter_hive/home_screen.dart';
import 'package:hive_flutter/adapters.dart';
import 'caching/home_screen.dart';
import 'models/notes_model.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(NoteModelAdapter());
  await Hive.openBox<NoteModel>(HiveServices.boxName);

  //var myBox = await Hive.openBox<NoteModel>(HiveServices.boxName);
  var myBox = await Hive.openBox('myBox');
 // var b = Hive.box('myBox');
  print('path: ${myBox.path}');
  print('Length: ${myBox.length}');
  myBox.put('name', "h");
  print('Print value: ${myBox.get('name')}');
  myBox.delete('name');
  print('After delete: ${myBox.get('name')??""}');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Hive',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}