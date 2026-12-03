import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'log_in_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        backgroundColor: AppColors.appbarColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: AppColors.primaryText,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 10),

            const CircleAvatar(
              radius: 40,
              backgroundColor: AppColors.fabColor,
              child: Text(
                'UB',
                style: TextStyle(
                  color: AppColors.primaryText,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),

            const Text(
              'Ubaid Baig',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryText,
              ),
            ),
            const SizedBox(height: 4),

            const Text(
              'Grade 8 · Section B',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.secondaryText,
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.taskCardBgColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.taskCardBorderColor),
                    ),
                    child: Column(
                      children: const [
                        Text(
                          '12',
                          style: TextStyle(
                            color: AppColors.primaryText,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Quizzes',
                          style: TextStyle(
                            color: AppColors.secondaryText,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.taskCardBgColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.taskCardBorderColor),
                    ),
                    child: Column(
                      children: const [
                        Text(
                          '82%',
                          style: TextStyle(
                            color: AppColors.primaryText,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Avg score',
                          style: TextStyle(
                            color: AppColors.secondaryText,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.taskCardBgColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.taskCardBorderColor),
                    ),
                    child: Column(
                      children: const [
                        Text(
                          '#5',
                          style: TextStyle(
                            color: AppColors.primaryText,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Class rank',
                          style: TextStyle(
                            color: AppColors.secondaryText,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.taskCardBgColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.taskCardBorderColor),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.email_outlined,
                        color: AppColors.secondaryText,
                      ),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Email",
                            style: TextStyle(
                              color: AppColors.secondaryText,
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            "ubaid.baig@school.edu",
                            style: TextStyle(
                              color: AppColors.primaryText,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Divider(color: AppColors.taskCardBorderColor),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.school_outlined,
                        color: AppColors.secondaryText,
                      ),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "School",
                            style: TextStyle(
                              color: AppColors.secondaryText,
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            "City Public School",
                            style: TextStyle(
                              color: AppColors.primaryText,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Divider(color: AppColors.taskCardBorderColor),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_outlined,
                        color: AppColors.secondaryText,
                      ),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Joined",
                            style: TextStyle(
                              color: AppColors.secondaryText,
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            "March 2026",
                            style: TextStyle(
                              color: AppColors.primaryText,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.taskCardBgColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.taskCardBorderColor),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.notifications_none_rounded,
                        color: AppColors.secondaryText,
                      ),
                      const SizedBox(width: 15),
                      const Text(
                        "Notifications",
                        style: TextStyle(
                          color: AppColors.primaryText,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: AppColors.secondaryText,
                        size: 13,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Divider(color: AppColors.taskCardBorderColor),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () {
                      var route = MaterialPageRoute(
                        builder: (context) {
                          return LogInScreen();
                        },
                      );
                      Navigator.pushAndRemoveUntil(context, route, (route) => false);
                    },
                    child: Row(
                      children: [
                        const Icon(
                          Icons.login_outlined,
                          color: AppColors.cancelIconColor,
                        ),
                        const SizedBox(width: 15),
                        const Text(
                          "Log out",
                          style: TextStyle(
                            color: AppColors.cancelIconColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
