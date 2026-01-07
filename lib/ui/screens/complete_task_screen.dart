import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/data/models/task_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/providers/task_provider.dart';
import 'package:task_manager/ui/widgets/snack_bar.dart';
import 'package:task_manager/ui/widgets/task_card.dart';
import 'package:task_manager/ui/widgets/task_manager_app_bar.dart';

class CompleteTaskScreen extends StatefulWidget {
  const CompleteTaskScreen({super.key});

  @override
  State<CompleteTaskScreen> createState() => _CompleteTaskScreenState();
}

class _CompleteTaskScreenState extends State<CompleteTaskScreen> {
  bool _getCompletedTaskInProgress = false;
  List<TaskModel> _completedTaskList = [];

  Future<void> _getAllCompletedTask() async {
    _getCompletedTaskInProgress = true;
    setState(() {});
    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.completedTaskUrl,
    );
    _getCompletedTaskInProgress = false;
    setState(() {});
    List<TaskModel> list = [];
    if (response.isSuccess) {
      for (Map<String, dynamic> jsonData in response.responseData['data']) {
        list.add(TaskModel.fromJson(jsonData));
      }
    } else {
      showSnackBarMessage(context, response.errorMessage.toString());
    }
    _completedTaskList = list;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final taskProvider = Provider.of<TaskProvider>(context,listen: false);
    Future.wait([
      //taskProvider.fetchTaskStatusCount(),
      taskProvider.fetchTaskByStatus('Completed'),
    ]);
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TaskManagerAppBar(),
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Visibility(
              replacement: Center(child: CircularProgressIndicator()),
              child: ListView.separated(
                itemCount: taskProvider.completedTask.length,
                itemBuilder: (context, index) {
                  return TaskCard(
                    taskModel: taskProvider.completedTask[index],
                    cardColor: Colors.green,
                    refreshParent: () async {
                     await loadData();
                    },
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 5);
                },
              ),
            ),
          );
        }
      ),
    );
  }
}
