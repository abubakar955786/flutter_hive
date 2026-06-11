import 'package:flutter/material.dart';
import 'package:flutter_hive/caching/model.dart';
import 'package:flutter_hive/caching/rest_client.dart';


class CacheScreen extends StatefulWidget {
  const CacheScreen({super.key});

  @override
  State<CacheScreen> createState() => _CacheScreenState();
}

class _CacheScreenState extends State<CacheScreen> {
  bool isReady = false;
  UserList userList = UserList();
  
  
  getUsers () {
    setState(() {isReady = true;});
    RestClient().getUserList().then((value){
      debugPrint("API Response: ${value.toString()}");
      setState(() {
        isReady = false;
        userList = value!;
      });
    }).onError((error, stackTrace){
      debugPrint("Error In API: ${error.toString()}");
    });
  }
  
  
  @override
  void initState() {
    getUsers ();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black45,
        title: const Text('API', style: TextStyle(color: Colors.white)),
      ),
      
      body: isReady? const Center(child: CircularProgressIndicator(color: Colors.black45,)):
          
          ListView.builder(
              itemCount: userList.data!.length,
              itemBuilder: (context, i){
                return ListTile(
                  leading: CircleAvatar(backgroundImage: NetworkImage(userList.data![i].avatar.toString()),backgroundColor: Colors.black45,),
                  title: Text(userList.data![i].firstName.toString()),
                  trailing: Text(userList.data![i].id.toString()),
                );
              })
    );
  }
}
