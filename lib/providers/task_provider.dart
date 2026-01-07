import 'package:flutter/cupertino.dart';
import 'package:task_manager/core/enums/api_states.dart';
import 'package:task_manager/data/models/task_model.dart';
import 'package:task_manager/data/models/task_status-count_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';

class TaskProvider extends ChangeNotifier {
  List<TaskModel> _newTask = [];
  List<TaskModel> _progressTask = [];
  List<TaskModel> _cancelledTask = [];
  List<TaskModel> _completedTask = [];
  List<TaskStatusCountModel> _taskStatusCount = [];

  ApiStates _taskListState = ApiStates.initial;
  ApiStates _taskCountState = ApiStates.initial;
  String? _errorMessage;

  List<TaskModel> get newTask => _newTask;
  List<TaskModel> get progressTask => _progressTask;
  List<TaskModel> get cancelledTask => _cancelledTask;
  List<TaskModel> get completedTask => _completedTask;
  List<TaskStatusCountModel> get taskStatusCount => _taskStatusCount;

  Future<void> fetchTaskStatusCount() async {
    _taskCountState = ApiStates.loading;
    notifyListeners();

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.taskStatusCountUrl,
    );

    if (response.isSuccess) {
      _taskStatusCount = [];
      for (Map<String, dynamic> jsonData in response.responseData['data']) {
        _taskStatusCount.add(TaskStatusCountModel.formJson(jsonData));
      }
      _taskCountState = ApiStates.success;
      _errorMessage = null;
    } else {
      _taskStatusCount = ApiStates.error as List<TaskStatusCountModel>;
      _errorMessage =
          response.errorMessage ?? 'Failed to task count due to server error';
    }
    notifyListeners();
  }

  Future<void> fetchTaskByStatus(String status) async {
    _taskListState = ApiStates.loading;
    notifyListeners();

    String url;
    switch (status) {
      case 'New':
        url = Urls.newTaskUrl;
        break;
      case 'Progress':
        url = Urls.progressTaskUrl;
        break;
      case 'Cancelled':
        url = Urls.cancelTaskUrl;
        break;
      case 'Completed':
        url = Urls.completedTaskUrl;
        break;
      default:
        url = Urls.newTaskUrl;
    }

    final ApiResponse response = await ApiCaller.getRequest(url: url);

    if (response.isSuccess) {
      List<TaskModel> tasks = [];
      for (Map<String, dynamic> jsonData in response.responseData['data']) {
        tasks.add(TaskModel.fromJson(jsonData));
      }
      switch (status) {
        case 'New':
          _newTask = tasks;
          break;
        case 'Progress':
         _progressTask= tasks;
          break;
        case 'Cancelled':
          _cancelledTask= tasks;
          break;
        case 'Completed':
          _completedTask= tasks;
          break;
        default:
          _newTask= tasks;
      }

      _taskListState = ApiStates.success;
      _errorMessage = null;
    } else {
      _taskStatusCount = ApiStates.error as List<TaskStatusCountModel>;
      _errorMessage =
          response.errorMessage ?? 'Failed to fetch task';
    }
    notifyListeners();
  }
}
