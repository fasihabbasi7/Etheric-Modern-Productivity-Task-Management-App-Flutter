class Task {
  String title;
  String time;
  String tag;
  String description;
  bool isDone;

  Task({
    required this.title,
    required this.time,
    required this.tag,
    required this.description,
    this.isDone = false,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'time': time,
    'tag': tag,
    'description': description,
    'isDone': isDone,
  };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    title: json['title'],
    time: json['time'],
    tag: json['tag'],
    description: json['description'],
    isDone: json['isDone'],
  );
}
