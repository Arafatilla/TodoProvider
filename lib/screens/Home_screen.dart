import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/todo.dart';
import '../providers/todo_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todoProvider);
    final completedTodos = ref.watch(completedTodoProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                return ListTile(
                  title: Text(todo.title),
                  leading: Checkbox(
                    value: todo.isCompleted,
                    onChanged: (value) {
                      ref.read(todoProvider.notifier).toggleTodo(todo.id);
                    },
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      ref.read(todoProvider.notifier).removeTodo(todo.id);
                    },
                  ),
                );
              },
            ),
          ),
          const Divider(),
          const Text('Completed Todos'),
          Expanded(
            child: ListView.builder(
              itemCount: completedTodos.length,
              itemBuilder: (context, index) {
                final todo = completedTodos[index];
                return ListTile(
                  title: Text(todo.title),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add a new todo for demonstration purposes
          final newTodo = Todo(
            id: DateTime.now().toString(),
            title: 'New Todo ${todos.length + 1}',
            isCompleted: false,
          );
          // here we have used the notifier which will notify the widget of the change in state and rebuild the widget
          ref.read(todoProvider.notifier).addTodo(newTodo);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}