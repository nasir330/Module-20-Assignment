import 'package:flutter/material.dart';
import 'package:task_manager/data/models/task_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/widgets/snack_bar.dart';

class TaskCard extends StatefulWidget {
  final TaskModel taskModel;
  final Color cardColor;
  final VoidCallback refreshParent;
  const TaskCard({
    super.key,
    required this.taskModel,
    required this.cardColor,
    required this.refreshParent,
  });

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  bool _changeStatusInProgress = false;
  bool _deleteIsLoading = false;
  Future<void> _changeStatus(String status) async {
    _changeStatusInProgress = true;
    setState(() {});
    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.changeStatus(widget.taskModel.id.toString(), status),
    );
    _changeStatusInProgress = false;
    setState(() {});
    if (response.isSuccess) {
      widget.refreshParent();
      Navigator.pop(context);
    } else {
      showSnackBarMessage(context, response.errorMessage.toString());
    }
  }

Future<void> _deleteTask() async {
  _deleteIsLoading = true;
  setState(()  {});
  final ApiResponse response = await ApiCaller.getRequest(url: Urls.deleteTaskUrl(widget.taskModel.id.toString()));
  _deleteIsLoading = false;
  setState(() { });
  if(response.isSuccess){
    widget.refreshParent();
    showSnackBarMessage(context, 'Task Deleted');
  }else{
    showSnackBarMessage(context, response.errorMessage.toString());
  }
  }

  @override
  Widget build(BuildContext context) {
    void _showChangeStatusDialog() {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Change Status'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Card(
                  child: ListTile(
                    onTap: () {
                      _changeStatus('New');
                    },
                    title: Text('New'),
                    trailing: widget.taskModel.status == 'New'
                        ? Icon(
                            Icons.done,
                            color: Colors.green,
                            size: 24,
                            fontWeight: FontWeight.bold,
                          )
                        : null,
                  ),
                ),
                Card(
                  child: ListTile(
                    onTap: () {
                      _changeStatus('Progress');
                    },
                    title: Text('Progress'),
                    trailing: widget.taskModel.status == 'Progress'
                        ? Icon(Icons.done)
                        : null,
                  ),
                ),
                Card(
                  child: ListTile(
                    onTap: () {
                      _changeStatus('Cancelled');
                    },
                    title: Text('Cancelled'),
                    trailing: widget.taskModel.status == 'Cancelled'
                        ? Icon(Icons.done)
                        : null,
                  ),
                ),
                Card(
                  child: ListTile(
                    onTap: () {
                      _changeStatus('Completed');
                    },
                    title: Text('Completed'),
                    trailing: widget.taskModel.status == 'Completed'
                        ? Icon(Icons.done)
                        : null,
                  ),
                ),
              ],
            ),
          );
        },
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Card(
        color: Colors.white,
        child: ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          title: Text(
            widget.taskModel.title.toString(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.taskModel.description.toString()),
              Text('Date ${widget.taskModel.createdDate}'),
              Row(
                children: [
                  Chip(
                    label: Text(widget.taskModel.status.toString()),
                    labelStyle: TextStyle(color: Colors.white),
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    backgroundColor: widget.cardColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      _showChangeStatusDialog();
                    },
                    icon: Icon(Icons.edit, color: Colors.green),
                  ),
                  IconButton(
                    onPressed: () {
                      _deleteTask();
                    },
                    icon: Icon(Icons.delete, color: Colors.red),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
