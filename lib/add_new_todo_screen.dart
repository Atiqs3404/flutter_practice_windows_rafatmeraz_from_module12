import 'package:flutter/material.dart';
import 'package:todo_app/home_screen.dart';
import 'package:todo_app/todo.dart';

class AddNewTodoScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return _AddNewTodoScreenState();
  }
}

class _AddNewTodoScreenState extends State<AddNewTodoScreen>{

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("add new todo"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(hintText: "Title",),
                validator: (String? value){
                  // “If value is null or empty (after trimming spaces), return true. Otherwise, return false."
                  if(value?.trim().isEmpty ?? true){
                    return "Enter a valid title";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _descriptionController ,
                decoration: InputDecoration(hintText: "Description"),
                validator: (String? value){
                  // “If value is null or empty (after trimming spaces), return true. Otherwise, return false."
                  if(value?.trim().isEmpty ?? true){
                    return "Enter a valid description";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16,),
              ElevatedButton(onPressed: (){
                // “If the form fields are not valid, stop here and don’t continue.” ! (null assertion operator) = Ensures that currentState is not null (forces it).
                if(_formKey.currentState!.validate() == false){
                  return;
                }

                Todo todo = Todo(title: _titleController.text.trim(), description: _descriptionController.text.trim(), status: "Pending", createdDate: DateTime.now());
                // returns to previous page with context, todo value
                Navigator.pop(context, todo);
              }, child: Text("Save"))
            ],
          ),
        ),
      ),
    );
  }
  
}