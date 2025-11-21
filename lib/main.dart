import 'package:flutter/material.dart';
import 'package:todo_app/models/item_properties.dart';

class Items extends StatefulWidget {
  const Items({super.key});

  @override
  State<Items> createState() => _ItemsState();
}

class _ItemsState extends State<Items> {
  List<ItemProperties> tasks = [];

  void _deleteTodo(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const Center(
        child: Text(
          'No tasks yet. Tap + to add one.',
          style: TextStyle(fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];

        return ListTile(
          // leading: Checkbox(
          //   value: task.done,
          //   onChanged: (v) => _toggle(index, v),
          // ),
          title: Text(
            task.title,
            style: TextStyle(
              decoration: task.done
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
            ),
          ),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _deleteTodo(index),
          ),
        );
      },
    );
  }
}
