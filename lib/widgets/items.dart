import 'package:flutter/material.dart';
import 'package:todo_app/models/item_properties.dart';

class Items extends StatefulWidget {
  const Items({super.key});

  @override
  State<Items> createState() => _ItemsState();
}

class _ItemsState extends State<Items> {
  final TextEditingController _textController = TextEditingController();
  List<ItemProperties> tasks = [];

  void _deleteTodo(int id) {
    setState(() {
      tasks.removeAt(id);
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return Container(color: Colors.white);
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) => ListTile(
        title: TextField(controller: _textController),
        // leading: Checkbox(value: , onChanged: (value) => ),
        trailing: IconButton(
          icon: Icon(Icons.delete),
          onPressed: () {
            _deleteTodo(index);
          },
        ),
      ),
    );
  }
}
