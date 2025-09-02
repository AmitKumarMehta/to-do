import 'package:hive/hive.dart';
class ToDoDatabase{
  List todoList=[];
  final _mybox=Hive.box('mybox');

  //user first time enter to this application
  void createIntialData(){
    todoList=[];
  }
//load the data to the database
  void loadData(){
    todoList=_mybox.get("TODOLIST");
  }
  //updrade the database
void upgradeData(){
    _mybox.put("TODOLIST", todoList);
}
}