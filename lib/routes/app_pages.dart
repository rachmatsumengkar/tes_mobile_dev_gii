import 'package:get/get.dart';
import '../modules/todo/todo_binding.dart';
import '../modules/todo/todo_list_view.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.todo,
      page: () => const TodoListView(),
      binding: TodoBinding(),
    ),
  ];
}
