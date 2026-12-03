class ToDoModel {
  String title = '';
  String? description;
  bool isDone = false;
  DateTime? taskDate;

  ToDoModel({
    required this.title,
    this.description,
    this.isDone = false,
    DateTime? dateTime,
  }): taskDate = dateTime ?? DateTime.now();

  Map<String, dynamic> toJsonString(){
    Map<String, dynamic> data = Map<String, dynamic>();
    data['title'] = this.title;
    data['description'] = this.description;
    data['isDone'] = this.isDone;
    data['dateTime'] = this.taskDate.toString();

    return data;
  }

  ToDoModel.fromMap(Map<String,dynamic> data){
    title = data['title'];
    description = data['description'];
    isDone = data['isDone'];
    taskDate = DateTime.parse(data['dateTime'] ?? DateTime.now().toString());
  }

}
