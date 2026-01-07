import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/providers/task_provider.dart';
import 'package:task_manager/ui/widgets/task_card.dart';
import 'package:task_manager/ui/widgets/task_manager_app_bar.dart';

import '../../data/models/task_model.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
import '../widgets/snack_bar.dart';

class CancelledTaskScreen extends StatefulWidget {
  const CancelledTaskScreen({super.key});

  @override
  State<CancelledTaskScreen> createState() => _CancelledTaskScreenState();
}

class _CancelledTaskScreenState extends State<CancelledTaskScreen> {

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
      taskProvider.fetchTaskByStatus('Cancelled'),
    ]);
  }
  @override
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
                itemCount: taskProvider.cancelledTask.length,
                itemBuilder: (context, index) {
                  return TaskCard(
                    taskModel: taskProvider.cancelledTask[index],
                    cardColor: Colors.red,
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
