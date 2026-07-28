import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:untitled12/core/utils/app_assets.dart';
import 'package:untitled12/core/widgets/custome_text_form_field.dart';
import 'package:untitled12/core/widgets/custom_btn.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../data/repo/repo_task.dart';

class AddTaskView extends StatefulWidget {
  const AddTaskView({super.key});

  @override
  State<AddTaskView> createState() => _AddTaskViewState();
}

class _AddTaskViewState extends State<AddTaskView> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final endTimeController = TextEditingController();

  String? selectedGroup;

  bool isLoading = false;

  TaskRepo repo = TaskRepo();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Task"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [

              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  AppAssets.flag,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              CustomeTextFormField(
                controller: titleController,
                hintText: "Title",
                prefixIcon: null,
                suffixIcon: null,
              ),

              const SizedBox(height: 10),

              CustomeTextFormField(
                controller: descriptionController,
                hintText: "Description",
                prefixIcon: null,
                suffixIcon: null,
              ),

              const SizedBox(height: 10),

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
                          SvgPicture.asset(
                            AppAssets.profile,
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

              const SizedBox(height: 10),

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

              const SizedBox(height: 20),

              isLoading
                  ? const CircularProgressIndicator()
                  : CustomBtn(
                text: "Add Task",
                onPressed: onAddTaskPressed,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> onAddTaskPressed() async {
    setState(() {
      isLoading = true;
    });

    var result = await repo.newTask(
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
}