import 'package:flutter/material.dart';
import 'package:untitled12/core/utils/app_colors.dart';
import 'package:untitled12/core/utils/app_text_styles.dart';
import 'package:untitled12/features/home/data/model/get_task_response.dart';

import '../../features/home/data/repo/repo_task.dart';
import '../../features/home/presentation/views/edit_task_view.dart';

class TaskItem extends StatelessWidget {
  const TaskItem({
    super.key,
    required this.task,
  });

  final Task task;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xffDDF8E8),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [


          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  task.title ?? "",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: AppFontWeight.bold,
                    color: AppColors.black,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  task.description ?? "",
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.blackLight,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  task.createdAt ?? "",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),


          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditTaskView(task: task),
                ),
              );
            },
            icon: const Icon(Icons.edit),
          )
        ],
      ),
    );
  }
}