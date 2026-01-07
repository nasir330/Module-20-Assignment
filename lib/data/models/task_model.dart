// "_id": "6948dd91880cc5d30a30649a",
// "title": "nw Task1",
// "description": "nw Task1nw Task1nw Task1nw Task1",
// "status": "New",
// "email": "nasir@mail.com",
// "createdDate": "2025-10-02T06:21:45.327Z"

class TaskModel {
  String? id;
  String? title;
  String? description;
  String? status;
  String? email;
  String? createdDate;

  TaskModel({
    required this.id,
    required  this.title,
    required this.description,
    required this.status,
    required this.email,
    required this.createdDate,
  });

  factory TaskModel.fromJson(Map<String,dynamic> jsonData){
    return TaskModel(
        id: jsonData['_id'],
        title: jsonData['title'],
        description: jsonData['description'],
        status: jsonData['status'],
        email: jsonData['email'],
        createdDate: jsonData['createdDate'],
    );
  }

}
