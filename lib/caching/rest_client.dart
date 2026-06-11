import 'dart:convert';
import 'package:http/http.dart' as http;
import 'model.dart';

class RestClient {
  
  Future<UserList?> getUserList () async{
    var response = await http.get(Uri.parse('https://reqres.in/api/users?page=2'));


    if(response.statusCode == 200){

      final data = UserList.fromJson(jsonDecode(response.body));

      return data;
    }else{
      return null;
    }
  }
}