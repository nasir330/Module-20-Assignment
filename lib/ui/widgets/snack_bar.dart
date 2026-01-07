import 'package:flutter/material.dart';

showSnackBarMessage(
  BuildContext context,
  String message, [
  bool isError = false,
]) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      //backgroundColor: isError ? Colors.red : Colors.green,
      duration: Duration(seconds: 2),
    ),
  );
}
