import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/data/models/task_model.dart';
import 'package:task_manager/data/models/task_status-count_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/providers/task_provider.dart';
import 'package:task_manager/ui/screens/add_new_task_screen.dart';
import 'package:task_manager/ui/widgets/snack_bar.dart';
import 'package:task_manager/ui/widgets/task_card.dart';
import 'package:task_manager/ui/widgets/task_count_status.dart';
import 'package:task_manager/ui/widgets/task_manager_app_bar.dart';

class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});
  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    Future.wait([
      taskProvider.fetchTaskStatusCount(),
      taskProvider.fetchTaskByStatus('New'),
    ]);

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TaskManagerAppBar(),
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider, child) {
          return Column(
            children: [
              const SizedBox(height: 10),
              SizedBox(
                height: 90,
                child: Visibility(
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: taskProvider.taskStatusCount.length,
                    itemBuilder: (context, index) {
                      final counts = taskProvider.taskStatusCount;
                      return TaskCountStatus(
                        count: counts[index].count,
                        title: counts[index].status,
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 2);
                    },
                  ),
                ),
              ),
              Expanded(
                child: Visibility(
                  replacement: Center(child: CircularProgressIndicator()),
                  child: ListView.separated(
                    itemCount: taskProvider.newTask.length,
                    itemBuilder: (context, index) {
                      return TaskCard(
                        taskModel: taskProvider.newTask[index],
                        cardColor: Colors.blue,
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
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNewTaskScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
