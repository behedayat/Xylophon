import 'package:flutter/material.dart';
import 'package:mill_app/widgets/navBar.dart';
import '../core/constant/constant.dart';
import '../sub_screen/chat_screen.dart';

class HomeScreen extends StatelessWidget {
  static const String id = "/home";

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppPadding.screen,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hi Jenifer!",
                        style: AppTextStyles.heading,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Good Morning",
                        style: AppTextStyles.caption.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(width: 10,),
                      IconButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(
                            context,
                            ChatScreen.id,
                          );
                        },
                        icon: const Icon(
                          Icons.messenger_outline,
                          color: AppColors.black,
                        ),
                      ),
                      Stack(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.notifications_none,
                              color: AppColors.black,
                            ),
                          ),

                          Positioned(
                            right: 10,
                            top: 10,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),

                    ],
                  )
                ],
              ),

              const SizedBox(height: AppSizes.lg),

              Container(
                decoration: AppDecorations.card.copyWith(
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search",
                    prefixIcon: const Icon(Icons.search),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(14),
                  ),
                ),
              ),

              const SizedBox(height: AppSizes.lg),

              Container(
                padding: const EdgeInsets.all(AppSizes.md),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                ),
                child: Row(
                  children: [

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Welcome!",
                            style: AppTextStyles.title,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Let's manage your projects",
                            style: AppTextStyles.caption.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                      ),
                      child: const Icon(
                        Icons.dashboard_customize_outlined,
                        color: AppColors.primary,
                      ),
                    ),

                  ],
                ),
              ),

              const SizedBox(height: AppSizes.lg),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Ongoing Projects",
                    style: AppTextStyles.title,
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text("View all"),
                  ),
                ],
              ),

              const SizedBox(height: AppSizes.sm),


              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: AppSizes.md,
                mainAxisSpacing: AppSizes.md,
                childAspectRatio: 1.1,
                children: [
                  _projectCard(
                    title: "Mobile App",
                    subtitle: "E-Commerce",
                    progress: 0.5,
                    color: AppColors.primary,
                  ),
                  _projectCard(
                    title: "Dashboard",
                    subtitle: "Task Manager",
                    progress: 0.7,
                    color: Colors.orange,
                  ),
                  _projectCard(
                    title: "Banner",
                    subtitle: "Marketing",
                    progress: 0.4,
                    color: Colors.green,
                  ),
                  _projectCard(
                    title: "UI/UX",
                    subtitle: "Design",
                    progress: 0.6,
                    color: Colors.purple,
                  ),
                ],
              ),

              const SizedBox(height: 120),

            ],
          ),

        ),

      ),
    );
  }

  Widget _projectCard({
    required String title,
    required String subtitle,
    required double progress,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Icon(Icons.folder, color: color),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.title),
              Text(
                subtitle,
                style: AppTextStyles.caption.copyWith(color: Colors.grey),
              ),
            ],
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LinearProgressIndicator(
                value: progress,
                color: color,
                backgroundColor: Colors.grey.shade200,
              ),
              const SizedBox(height: 6),
              Text("${(progress * 100).toInt()}%"),
            ],
          ),
        ],
      ),
    );
  }
}