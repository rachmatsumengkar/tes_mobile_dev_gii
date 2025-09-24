import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tes_mobile_dev_gii/data/models/todo_item.dart';

class TodoController extends GetxController {
  final box = GetStorage();
  var tasks = <TodoItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    List? storedTasks = box.read<List>('tasks');
    if (storedTasks != null) {
      tasks.value = storedTasks
          .map((e) => TodoItem.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    ever(
      tasks,
      (_) => box.write('tasks', tasks.map((e) => e.toJson()).toList()),
    );
  }

  void addTask(String title, String desc, int color) {
    tasks.add(TodoItem(title: title, description: desc, color: color));
  }

  void removeTask(int index) {
    tasks.removeAt(index);
  }

  void toggleTask(int index) {
    tasks[index].isDone = !tasks[index].isDone;
    tasks.refresh();
  }
}
