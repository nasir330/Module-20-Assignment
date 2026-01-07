class Urls {
  static final _baseUrl = 'http://35.73.30.144:2005/api/v1';
  static String registrationUrl = '$_baseUrl/Registration';
  static String loginUrl = '$_baseUrl/Login';
  static String updateProfileUrl = '$_baseUrl/ProfileUpdate';
  static String createTask = '$_baseUrl/createTask';
  static String taskStatusCountUrl = '$_baseUrl/taskStatusCount';
  static String newTaskUrl = '$_baseUrl/listTaskByStatus/New';
  static String progressTaskUrl = '$_baseUrl/listTaskByStatus/Progress';
  static String completedTaskUrl = '$_baseUrl/listTaskByStatus/Completed';
  static String cancelTaskUrl = '$_baseUrl/listTaskByStatus/Cancelled';
  static String deleteTaskUrl(String taskId) => '$_baseUrl/deleteTask/$taskId';
  static String changeStatus(String taskId,String status) => '$_baseUrl/updateTaskStatus/$taskId/$status';

}