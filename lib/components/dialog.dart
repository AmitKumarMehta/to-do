import 'package:flutter/material.dart';
import 'package:todo_application/components/my_btn.dart';

class DialogBox extends StatelessWidget {
  final controller;
  final VoidCallback onSaved;
  final VoidCallback onCancel;
   DialogBox({
    super.key,
    required this.controller,
    required this.onSaved,
    required this.onCancel,
    });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow.shade200,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),

      ),


      content: Container(height: 150,
      // decoration: BoxDecoration(
      //   image: DecorationImage(image: AssetImage('assets/images/water.jpg'),fit: BoxFit.fill)
      // ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TextField(
            controller: controller,
            decoration: InputDecoration(
              focusColor: Colors.deepOrange.shade900,
              border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),

              ),
              hintText: 'Add New Task',
              hintStyle: TextStyle(fontStyle: FontStyle.italic,fontWeight: FontWeight.w500)
            ),
          ),
          SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              MyButton(text: 'Save', onPressed:onSaved ),
              const SizedBox(width: 8,),
              MyButton(text: 'Cancel', onPressed:onCancel ),

            ],
          )
          // Row(
          //   children: [
          //     //buttons for save and cancel
          //     Padding(padding: EdgeInsets.only(left: 20,right: 20),
          //     child:ElevatedButton(onPressed: (){}, child: Text('Create'))),
          //     Padding(padding: EdgeInsets.only(left: 20),
          //     child:ElevatedButton(onPressed: (){}, child: Text('Cancel'))),
          //   ],
          // )
        ],
      ),),
      
    );
  }
}