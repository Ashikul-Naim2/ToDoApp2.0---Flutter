import 'package:flutter/material.dart';
import 'package:todo/data/database.dart';
import 'package:todo/util/dialog_box.dart';
import '../util/todo_tile.dart';
import 'package:hive_flutter/hive_flutter.dart';


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  //refer the hive box
  final _myBox = Hive.box("mybox");
  ToDoDataBase db =ToDoDataBase();
  @override
  void initState() {
    // if its the frist time open app create default data
    if(_myBox.get("TODOLIST")==null){
      db.createInitialData();
    }
    else{
      //already exist data
      db.loadData();
    }
    super.initState();
  }
  final _controller = TextEditingController();



  // checkbox toggle
  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
    db.updateData();
  }

  // save new task
  void saveNewTask() {
    setState(() {
      db.toDoList.add([_controller.text, false]);
      _controller.clear();
    });
    Navigator.of(context).pop();
    db.updateData();
  }

  // new task dialog
  void createNewtask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  // delete task
  void deleteTask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        centerTitle: true,
        title: const Text("To Do"),
        elevation: 0,
        backgroundColor: Colors.yellow[700],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewtask,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: db.toDoList.length,
        itemBuilder: (context, index) {
          return TodoTile(
            taskName: db.toDoList[index][0],
            taskCompleted: db.toDoList[index][1],
            onChanged: (value) => checkBoxChanged(value, index),
            deleteFunction: (context) => deleteTask(index),
          );
        },
      ),
    );
  }
}
