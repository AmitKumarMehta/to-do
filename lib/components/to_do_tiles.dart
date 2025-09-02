import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
class ToDoTiles extends StatelessWidget {
  final String taskName;
  final bool taskCompleted;
  final Function(bool?)?onChanged;
  final Function(BuildContext)? deleteFunction;

   ToDoTiles({super.key,
  required this.taskName,
  required this.taskCompleted,
  required this.onChanged,
  required this.deleteFunction,
  });
 
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 25,top: 25,right: 25),
    child:Slidable(
      endActionPane: ActionPane(
        motion: StretchMotion(),
        children: [
          SlidableAction(onPressed: deleteFunction,
          icon:Icons.delete,
          backgroundColor: Colors.red.shade300,
          borderRadius: BorderRadius.circular(21),
          ),
        ],
        ),
      child: Container(
        padding: EdgeInsets.all(24),
        child: Row(
          children: [
            Checkbox(
              value: taskCompleted,
              onChanged: onChanged,
              activeColor: Colors.black,
              ),
      
            //task name
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Text(
                taskName,
                style: TextStyle(
                  decoration: taskCompleted ? TextDecoration.lineThrough :TextDecoration.none,
                  fontSize: 20,
                  fontWeight: FontWeight.w200),
                ),
            ),
          ],
        ),
        decoration: BoxDecoration(
          color: Colors.yellow,
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    )
    );
  }
}