import 'package:flutter/material.dart';
import 'package:todo_application/components/dialog.dart';
import 'package:todo_application/components/to_do_tiles.dart';
import 'package:todo_application/main.dart';
//import 'package:hive/hive.dart';
//import 'package:todo_application/data/database.dart';

void main(){
  runApp(app());
}
class HomePage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => homework();
}
class homework extends State<HomePage>{
  // final _mybox=Hive.box('mybox');
  // ToDoDatabase db=ToDoDatabase();
  final _controller =TextEditingController();

  // @override
  // void initState() {
  //   if(_mybox.get('TODOLIST')==null){
  //     db.createIntialData();
  //   }else{
  //     db.loadData();
  //   }
  //   super.initState();
  // }

  List todoList=[
    // ['Do exercise',false],
    // ['Practise work',false],
    ];

    void checkBoxChanged(bool? value,int index){
      setState(() {

        //db.todoList[index][1]=! db.todoList[index][1];
        todoList[index][1]=! todoList[index][1];

      });
      //db.upgradeData();
    }

    void saveNewTask(){
      setState(() {
        //db.todoList.add([_controller.text, false]);
        todoList.add([_controller.text, false]);
          _controller.clear();

      });
      Navigator.of(context).pop();
      //db.upgradeData();
    }

    void createNewTask(){
      showDialog(
        context: context,
         builder: (context){ 
          return DialogBox(
            controller: _controller,
            onSaved: saveNewTask,
            onCancel: () => Navigator.of(context).pop(),
            );
          },
         );
    }

    void deleteTask(int index){
      setState(() {

        //db.todoList.removeAt(index);
        todoList.removeAt(index);
      });
      //db.upgradeData();
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow.shade100,
      appBar: AppBar(
        backgroundColor: Colors.yellow.shade300,
        title: Text('TO DO (List and Improve)',
          style: TextStyle(color: Colors.black54,fontSize: 25,fontWeight: FontWeight.w800,fontStyle: FontStyle.italic),),
        elevation: 5,
        shadowColor: Colors.yellow.shade600,
        toolbarHeight: 70,
      ),
      body: Container(
        width:double.infinity,
        height: double.infinity,
        // decoration: BoxDecoration(
        //   image: DecorationImage(
        //       image: AssetImage('assets/images/nightocean.jpg'),
        //     fit: BoxFit.fill
        //   ),
        // ),
        child: ListView.builder(
          itemBuilder: (context, index) {
            return ToDoTiles(
              //taskName: db.todoList[index][0],
              taskName: todoList[index][0],
               //taskCompleted: db.todoList[index][1],
              taskCompleted: todoList[index][1],
                onChanged: (value) => checkBoxChanged(value,index),
                deleteFunction: (context)=>deleteTask(index),
                );
          },
          //itemCount: db.todoList.length
          itemCount: todoList.length
          ,),
      ),


      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add,size: 25,),


        ),
          

    
    );
  }
}