import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/providers/task_provider.dart';
import 'package:task_manager/ui/widgets/task_card.dart';
import 'package:task_manager/ui/widgets/task_manager_app_bar.dart';

class ProgressTaskScreen extends StatefulWidget {
  const ProgressTaskScreen({super.key});

  @override
  State<ProgressTaskScreen> createState() => _ProgressTaskScreenState();
}

class _ProgressTaskScreenState extends State<ProgressTaskScreen> {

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
      taskProvider.fetchTaskByStatus('Progress'),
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
                itemCount: taskProvider.progressTask.length,
                itemBuilder: (context, index) {
                  return TaskCard(
                    taskModel: taskProvider.progressTask[index],
                    cardColor: Colors.amber,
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
