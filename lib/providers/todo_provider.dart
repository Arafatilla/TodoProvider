import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/todo.dart';

class TodoNotifier extends Notifier<List<Todo>>{

  @override
  List<Todo> build() => [];  
   
    // add todo fun 

   void  addTodo(Todo todo) {
        state = [...state, todo];
    }
    // remove todo fun
    void removeTodo(String id) {
        state = state.where((todo) => todo.id != id).toList();
    } 

    // toggle todo fun
    void toggleTodo(String id) {
        state = state.map((todo) {
            if (todo.id == id) {
                return Todo(
                    id: todo.id,
                    title: todo.title,
                    isCompleted: !todo.isCompleted,
                );
            }
            return todo;
        }).toList();
    }

}
    

final todoProvider = NotifierProvider<TodoNotifier, List<Todo>>(
   TodoNotifier.new,
);

final completedTodoProvider = Provider<List<Todo>> ((ref){
      
      final todos = ref.watch(todoProvider);
        
        return todos.where((todo) => todo.isCompleted).toList();
});