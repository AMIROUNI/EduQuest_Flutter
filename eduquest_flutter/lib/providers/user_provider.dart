



import 'package:eduquest_flutter/data/db/database_helper.dart';
import 'package:eduquest_flutter/data/models/user.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier{

final dbHelper = DatabaseHelper();
User? currentUser;



Future<bool> signUp(String username , String email , String password) async{

  print("signUp  work now ..............");
final user = User(username: username, email: email, password: password);
  await dbHelper.insertUser(user);
  print( "user should insert now ");
  return true;
}



  Future<bool> signIn(String email, String password) async {
    final user = await dbHelper.getUser(email, password);
    if (user != null) {
      currentUser = user;
      notifyListeners();
      return true;
    }
    return false;
  }






}