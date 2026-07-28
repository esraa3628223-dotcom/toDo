import 'package:flutter/material.dart';
import 'package:untitled12/core/utils/app_colors.dart';
import 'package:untitled12/core/utils/app_text_styles.dart';
import 'package:untitled12/core/widgets/empty_task.dart';
import 'package:untitled12/core/widgets/task_item.dart';
import 'package:untitled12/features/home/data/model/get_task_response.dart';
import 'package:untitled12/features/profile/presentation/view/profile_view.dart';
import '../../../../core/network/api_helper.dart';
import '../../data/repo/repo_task.dart';
import 'add_task_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<Task> tasks = [];
  TaskRepo repo = TaskRepo();

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    getTasks();
  }

  Future<void> getTasks() async {
    setState(() {
      isLoading = true;
    });

    var result = await repo.myTasks();

    result.fold(
          (error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(error.message),
          ),
        );
      },
          (response) {
        setState(() {
          tasks = response.tasks ?? [];
        });
      },
    );

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              Row(

                children: [
                  GestureDetector(
                    onTap: () async {
                      var result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ProfileView(),
                        ),
                      );

                      if (result == true) {
                        setState(() {});
                      }
                    },
                    child: const CircleAvatar(
                    radius: 25,
                    backgroundImage:
                    AssetImage('assets/images/flag.png'
                    ),
                      ),
        ),

                   SizedBox(width: 15),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hello!",
                        style: TextStyle(
                          color: AppColors.blackLight,
                          fontSize: 12,
                          fontWeight: AppFontWeight.light,
                        ),
                      ),

                      Text(
                        currentUsername ?? "",
                        style: TextStyle(
                          color: AppColors.black,
                          fontSize: 16,
                          fontWeight: AppFontWeight.regular,
                        ),
                      ),
                    ],
                  ),

                ],

              ),

              const SizedBox(height: 25),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Tasks",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: AppFontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: isLoading
                    ? const Center(
                  child: CircularProgressIndicator(),
                )
                    : tasks.isEmpty
                    ? const EmptyTask()
                    : ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    return TaskItem(
                      task: tasks[index],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () async {
          var result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskView(),
            ),
          );

          if (result == true) {
            getTasks();
          }
        },
        child: const Icon(
          Icons.note_add_outlined,
          color: Colors.white,
)
)
);
}
}