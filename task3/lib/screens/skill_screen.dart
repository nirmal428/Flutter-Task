
import 'package:flutter/material.dart';

class SkillScreen extends StatelessWidget {
  const SkillScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),

      appBar: AppBar(title: Text("My Skills"),automaticallyImplyActions: true,),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Skills',
              style: TextStyle(
                color: Colors.cyan,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),
            const Text(
              'Technologies and tools I use to build '
              'applications and solve problems.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 30),
            skillCategory(
              title: 'Programming Languages',
              icon: Icons.code,
              skills: [
                {'name': 'Python', 'level': 0.85},
                {'name': 'Dart', 'level': 0.70},
                {'name': 'Java', 'level': 0.60},
                {'name': 'SQL', 'level': 0.75},
              ],
            ),

            const SizedBox(height: 25),

            // App Development
            skillCategory(
              title: 'App Development',
              icon: Icons.phone_android,
              skills: [
                {'name': 'Flutter', 'level': 0.70},
                {'name': 'Flutter Widgets', 'level': 0.75},
                {'name': 'API Integration', 'level': 0.60},
                {'name': 'Provider', 'level': 0.55},
              ],
            ),

            const SizedBox(height: 25),

            // AI and Machine Learning
            skillCategory(
              title: 'AI & Machine Learning',
              icon: Icons.smart_toy,
              skills: [
                {'name': 'Machine Learning', 'level': 0.80},
                {'name': 'Deep Learning', 'level': 0.65},
                {'name': 'NLP', 'level': 0.70},
                {'name': 'LangChain & RAG', 'level': 0.75},
                {'name': 'Computer Vision', 'level': 0.70},
              ],
            ),

            const SizedBox(height: 25),

            // Database and Tools
            skillCategory(
              title: 'Database & Tools',
              icon: Icons.storage,
              skills: [
                {'name': 'MySQL', 'level': 0.75},
                {'name': 'Git & GitHub', 'level': 0.80},
                {'name': 'Streamlit', 'level': 0.80},
                {'name': 'FastAPI', 'level': 0.55},
              ],
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  // Reusable Skill Category Widget
  Widget skillCategory({
    required String title,
    required IconData icon,
    required List<Map<String, dynamic>> skills,
  }) {

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF172033),
        borderRadius: BorderRadius.circular(15),

        border: Border.all(
          color: Colors.cyan.withOpacity(0.3),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Category Heading
          Row(
            children: [

              Icon(
                icon,
                color: Colors.cyan,
                size: 25,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Skills List
          ...skills.map((skill) {

            double level = skill['level'];

            return Padding(
              padding: const EdgeInsets.only(bottom: 18),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Skill Name and Percentage
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      Text(
                        skill['name'],
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),

                      Text(
                        '${(level * 100).toInt()}%',
                        style: const TextStyle(
                          color: Colors.cyan,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Progress Indicator
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),

                    child: LinearProgressIndicator(
                      value: level,
                      minHeight: 8,
                      backgroundColor: const Color(0xFF0B1220),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.cyan,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
