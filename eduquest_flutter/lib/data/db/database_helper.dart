
import 'package:eduquest_flutter/data/models/user.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {

static Database? _db;


Future<Database> get database async {
  if(_db != null) return _db!;
  _db= await _initDB();
  return _db!;
}



Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'learnly.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }


 Future _onCreate(Database db , int version) async {
 await db.execute('''
  CREATE TABLE users(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL,
    email TEXT NOT NULL,
    password TEXT NOT NULL
  )
''');

 }


 Future<int> insertUser(User user) async {
  print("you in the insert User now  in databasehelper ");
  final db = await database;

  return await db.insert('users', user.toMap());
 }



 Future<User?> getUser(String email ,String password) async {
  final db = await database;
  final res = await db.query(
  'users',
   where: 'email= ? AND  password = ?',
   whereArgs: [email,password]
  );
  print(res);
  if(res.isNotEmpty) return User.fromMap(res.first);
   return null;

 }


}
