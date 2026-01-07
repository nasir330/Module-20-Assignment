import 'package:flutter/material.dart';

class TaskCountStatus extends StatelessWidget {
  final int count;
  final String title;
  const TaskCountStatus({
    super.key,
    required this.count,
    required this.title
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation:1,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(
          children: [
            Text(count.toString(), style: Theme.of(context).textTheme.titleLarge,),
            Text(title, style: Theme.of(context).textTheme.bodyLarge,)
          ],
        ),
      ),
    );
  }
}