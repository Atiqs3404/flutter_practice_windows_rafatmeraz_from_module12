import 'package:flutter/material.dart';
import 'package:todo_app/add_new_todo_screen.dart';

import 'todo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Todo> TodoList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo App")),
      body: ListView.builder(
        itemCount: TodoList.length,
        itemBuilder: (context, index) {
          Todo todo = TodoList[index];

          return ListTile(
            onLongPress: (){
              // Removes item at index on longPress
              TodoList.removeAt(index);
              setState(() {});
            },
            title: Text(todo.title),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(todo.description),
                Text("Created date: ${todo.createdDate}"),
              ],
            ),
            trailing: Text(todo.status),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Async await waiting for a return value from the other page
          Todo? todo = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNewTodoScreen()),
          );

          // Adding the returned data to TodoList
          if (todo != null) {
            TodoList.add(todo);
            setState(() {});
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
