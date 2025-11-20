import 'package:hive_flutter/hive_flutter.dart';

class ToDoDataBase{
  List toDoList = [];

  //refer ou box
  final Box _myBox = Hive.box("mybox");

  //run thus method if tgis is the 1st time opening
void createInitialData(){
  toDoList = [
    ['Make Tutorial', false],
    ["Do Exercise", false],
  ];
}

//load the data from database
void loadData(){
  toDoList = _myBox.get("TODOLIST");
}

//update database

void updateData(){
  _myBox.put("TODOLIST" , toDoList);
}
}