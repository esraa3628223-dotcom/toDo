import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:untitled12/core/utils/app_colors.dart';
import 'package:untitled12/core/utils/app_text_styles.dart';
import 'package:untitled12/core/widgets/custom_btn.dart';
import 'package:untitled12/core/widgets/custome_text_form_field.dart';
import 'package:untitled12/features/home/data/model/get_task_response.dart';
import 'package:untitled12/features/home/presentation/views/mark_as_done.dart';

import '../../../../core/helper/mu_navigator.dart';
import '../../../../core/utils/app_assets.dart';
import '../../data/repo/repo_task.dart';


class EditTaskView extends StatefulWidget {
  const EditTaskView({
    super.key,
    required this.task,
  });

  final Task task;

  @override
  State<EditTaskView> createState() => _EditTaskViewState();
}

class _EditTaskViewState extends State<EditTaskView> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController endTimeController;

  bool isLoading = false;

  TaskRepo repo = TaskRepo();

  String? selectedGroup = "Personal";

  @override
  void initState() {
    super.initState();

    titleController =
        TextEditingController(text: widget.task.title);

    descriptionController =
        TextEditingController(text: widget.task.description);

    endTimeController =
        TextEditingController(text: widget.task.createdAt);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
        title: const Text("Edit Task"),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: onDeletePressed,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.delete_outline,
                      color: Colors.white,
                      size: 16,
                    ),
                    SizedBox(width: 4),
                    Text(
                      "Delete",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: ClipOval(
                      child: Image.asset(
                        AppAssets.flag,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "In Progress",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: AppFontWeight.regular,
                          color: AppColors.black,
                        ),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        "Believe you can, and you're halfway there.",
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.black,
                          fontWeight: AppFontWeight.regular,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),


            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: DropdownButtonFormField<String>(
                value: selectedGroup,
                decoration: InputDecoration(
                  hintText: "Group",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                items: [
                  const DropdownMenuItem(
                    value: "Home",
                    child: Row(
                      children: [
                        Icon(Icons.home, color: Colors.pink),
                        SizedBox(width: 10),
                        Text("Home"),
                      ],
                    ),
                  ),
                  DropdownMenuItem(
                    value: "Personal",
                    child: Row(
                      children: [
                        SvgPicture.asset(AppAssets.profile,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 10),
                        const Text("Personal"),
                      ],
                    ),
                  ),
                  const DropdownMenuItem(
                    value: "Work",
                    child: Row(
                      children: [
                        Icon(Icons.work_outline),
                        SizedBox(width: 10),
                        Text("Work"),
                      ],
                    ),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedGroup = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 20),

            CustomeTextFormField(
              controller: titleController,
              hintText: "Title",
              prefixIcon: null,
              suffixIcon: null,
            ),

            const SizedBox(height: 20),

            CustomeTextFormField(
              controller: descriptionController,
              hintText: "Description",
              prefixIcon: null,
              suffixIcon: null,
            ),

            const SizedBox(height: 20),

            CustomeTextFormField(
              controller: endTimeController,
              hintText: "End Time",
              prefixIcon: const Padding(
                padding: EdgeInsets.all(8),
                child: Icon(
                  Icons.calendar_month,
                  color: AppColors.primary,
                ),
              ),
              suffixIcon: null,
            ),

            const SizedBox(height: 40),

            CustomBtn(
              text: "Mark As Done",
              onPressed: () {
                goTo(
                  context,
                  toPage: MarkAsDoneView(
                    task: widget.task,
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            isLoading
                ? const CircularProgressIndicator()
                : CustomBtn(
              text: "Update",
              onPressed: onUpdatePressed,
              backgroundColor: Colors.white,
              textColor: AppColors.primary,
              borderColor: AppColors.primary,
              borderWidth: .5,
            )
          ],
        ),
      ),
    );
  }

  Future<void> onUpdatePressed() async {
    setState(() {
      isLoading = true;
    });

    var result = await repo.updateTasks(
      id: widget.task.id!,
      title: titleController.text,
      description: descriptionController.text,
    );

    setState(() {
      isLoading = false;
    });

    result.fold(
          (error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(error.message),
          ),
        );
      },
          (message) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text(message),
          ),
        );

        Navigator.pop(context, true);
      },
    );
  }

  Future<void> onDeletePressed() async {
    bool? delete = await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Task"),
          content: const Text(
            "Are you sure you want to delete this task?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text(
                "Delete",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (delete != true) return;

    setState(() {
      isLoading = true;
    });

    var result = await repo.deleteTasks(
      id: widget.task.id!,
    );

    setState(() {
      isLoading = false;
    });

    result.fold(
          (error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(error.message),
          ),
        );
      },
          (message) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text(message),
          ),
        );

        Navigator.pop(context, true);
      },
    );
  }
}
