import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tes_mobile_dev_gii/core/theme_controller.dart';
import 'package:tes_mobile_dev_gii/data/models/todo_item.dart';
import 'package:tes_mobile_dev_gii/modules/todo/add_task_dialog.dart';
import 'todo_controller.dart';

class TodoListView extends GetView<TodoController> {
  const TodoListView({super.key});

  @override
  Widget build(BuildContext context) {
    final themeC = Get.put(ThemeController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
        actions: [
          Obx(
            () => IconButton(
              icon: Icon(
                themeC.isDark.value ? Icons.dark_mode : Icons.light_mode,
              ),
              onPressed: themeC.toggleTheme,
            ),
          ),
        ],
      ),
      body: Obx(
        () => controller.tasks.isEmpty
            ? const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.task_alt, size: 80, color: Colors.grey),
                    SizedBox(height: 16),
                    Text(
                      "Belum ada tugas. Tambah tugas baru!",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.tasks.length,
                itemBuilder: (_, i) {
                  TodoItem task = controller.tasks[i];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      color: Color(task.color),
                      child: ListTile(
                        leading: Checkbox(
                          value: task.isDone,
                          activeColor: Colors.white,
                          checkColor: Colors.black,
                          onChanged: (_) => controller.toggleTask(i),
                        ),
                        title: Text(
                          task.title,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            decoration: task.isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                        subtitle: Text(
                          task.description,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            decoration: task.isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.white),
                          onPressed: () => controller.removeTask(i),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showAddTaskDialog(context, controller),
        child: const Icon(Icons.add),
      ),
    );
  }
}
