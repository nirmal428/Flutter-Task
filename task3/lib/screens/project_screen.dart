
import 'package:flutter/material.dart';

class ProjectScreen extends StatelessWidget {
  const ProjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),

      appBar: AppBar(title: Text("My Project"),automaticallyImplyActions: true,),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Page Heading
            const Text(
              'My Projects',
              style: TextStyle(
                color: Colors.cyan,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Here are some projects I have developed '
              'using different technologies.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 25),

            // Project 1
            projectCard(
              icon: Icons.analytics,
              title: 'Diamond Price Prediction',
              description:
                  'A machine learning project that predicts '
                  'diamond prices based on different features.',
              technologies: ['Python', 'ML', 'Flask', 'Scikit-learn'],
              githubUrl: 'https://github.com/nirmal428/DiamondPricePrediction',
            ),

            const SizedBox(height: 20),

            // Project 2
            projectCard(
              icon: Icons.school,
              title: 'Student Performance Prediction',
              description:
                  'A machine learning application that predicts '
                  'student performance using academic information.',
              technologies: ['Python', 'ML', 'Streamlit', 'Flask'],
              githubUrl:
                  'https://github.com/nirmal428/Student-Performance-Prediction',
            ),

            const SizedBox(height: 20),

            // Project 3
            projectCard(
              icon: Icons.face,
              title: 'SnapClass Attendance',
              description:
                  'An attendance management system using '
                  'face recognition and voice verification.',
              technologies: ['Python', 'OpenCV', 'Streamlit', 'Supabase'],
              githubUrl:
                  'https://github.com/nirmal428/snapclass-attendance-main',
            ),

            const SizedBox(height: 20),

            // Project 4
            projectCard(
              icon: Icons.smart_toy,
              title: 'Multi-Agent Research Assistant',
              description:
                  'An AI-powered research assistant using '
                  'multiple agents and Retrieval-Augmented Generation.',
              technologies: ['Python', 'LangChain', 'RAG', 'Groq'],
              githubUrl:
                  'https://github.com/nirmal428/Multi-Agent-Research-Assistant',
            ),

            const SizedBox(height: 20),

            // Project 5
            projectCard(
              icon: Icons.fitness_center,
              title: 'GymVision',
              description:
                  'An AI fitness trainer that tracks exercises '
                  'and provides feedback on workout form.',
              technologies: ['Python', 'OpenCV', 'MediaPipe', 'Groq'],
              githubUrl:
                  'https://github.com/nirmal428/AI-GYM-Trainer',
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  // Reusable Project Card
  Widget projectCard({
    required IconData icon,
    required String title,
    required String description,
    required List<String> technologies,
    required String githubUrl,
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

          // Project Icon
          Container(
            height: 50,
            width: 50,

            decoration: BoxDecoration(
              color: Colors.cyan.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(
              icon,
              color: Colors.cyan,
              size: 28,
            ),
          ),

          const SizedBox(height: 15),

          // Project Title
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // Project Description
          Text(
            description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 15),

          // Technology Chips
          Wrap(
            spacing: 8,
            runSpacing: 8,

            children: technologies.map((tech) {
              return Chip(
                label: Text(tech),

                backgroundColor: const Color(0xFF0B1220),

                labelStyle: const TextStyle(
                  color: Colors.cyan,
                  fontSize: 11,
                ),

                side: BorderSide.none,
                visualDensity: VisualDensity.compact,
              );
            }).toList(),
          ),

          const SizedBox(height: 15),

          // GitHub Button
          OutlinedButton.icon(
            onPressed: () {
              debugPrint('GitHub: $githubUrl');
            },

            icon: const Icon(
              Icons.code,
              color: Colors.cyan,
            ),

            label: const Text(
              'View on GitHub',
              style: TextStyle(
                color: Colors.cyan,
              ),
            ),

            style: OutlinedButton.styleFrom(
              side: const BorderSide(
                color: Colors.cyan,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
