import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tes_mobile_dev_gii/core/theme_controller.dart';
import 'package:tes_mobile_dev_gii/data/models/todo_item.dart';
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
      body: Obx(() => ListView.builder(
            itemCount: controller.tasks.length,
            itemBuilder: (_, i) {
              TodoItem task = controller.tasks[i];
              return Card(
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
              );
            },
          )),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    final colors = [
      Colors.red,
      Colors.green,
      Colors.blue,
      Colors.orange,
      Colors.purple
    ];
    var selectedColor = colors[0].value.obs;

    Get.dialog(
      AlertDialog(
        title: const Text("Tambah Todo"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Judul"),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: "Deskripsi"),
            ),
            const SizedBox(height: 12),
            Obx(
              () => Wrap(
                spacing: 8,
                children: colors.map((c) {
                  return GestureDetector(
                    onTap: () => selectedColor.value = c.value,
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: c,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: selectedColor.value == c.value
                              ? Colors.black
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                controller.addTask(
                  titleController.text,
                  descController.text,
                  selectedColor.value,
                );
                Get.back();
              }
            },
            child: const Text("Tambah"),
          ),
        ],
      ),
    );
  }
}
