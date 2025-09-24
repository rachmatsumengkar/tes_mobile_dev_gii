class TodoItem {
  String title;
  String description;
  int color;
  bool isDone;

  TodoItem({
    required this.title,
    required this.description,
    required this.color,
    this.isDone = false,
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
        'color': color,
        'isDone': isDone,
      };

  factory TodoItem.fromJson(Map<String, dynamic> json) => TodoItem(
        title: json['title'],
        description: json['description'],
        color: json['color'],
        isDone: json['isDone'] ?? false,
      );
}
