
import 'package:flutter/material.dart';
import 'package:task3/screens/project_screen.dart';
 
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Section
              Center(
                child: Column(
                  children: [  
                    const CircleAvatar(
                      radius: 65,
                      backgroundColor: Colors.cyan,
                      child: CircleAvatar(
                        radius: 61,
                        backgroundColor: Color.fromARGB(255, 46, 64, 103),
                        child: Icon(
                          Icons.person,
                          size: 75,
                          color: Colors.cyan,
                        ),
                      ),
                    ),
                    

                    const SizedBox(height: 20),
                   ElevatedButton(onPressed: (){
                    Navigator.push(context,MaterialPageRoute(builder: (context)=> ProjectScreen()));
                   }, child: Text('Login')),
                    const Text(
                      'Hello, I am',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(height: 8),
                    const Text(
                      'Nirmal Maurya',
                      style: TextStyle(
                        color: Colors.cyan,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),  

                    const SizedBox(height: 8),
                    const Text(
                      'Flutter Developer',
                      style: TextStyle(
                        color: Colors.cyan,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),
                    const Text(
                      'Building beautiful and user-friendly applications.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              // About Section
              const Text(
                'About Me',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),
              const Text(
                'I am a passionate developer interested in Flutter, '
                'Artificial Intelligence and Machine Learning. '
                'I enjoy creating modern applications and learning '
                'new technologies.',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 30),

              // Skills Section
              const Text(
                'My Skills',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  skillChip('Flutter'),
                  skillChip('Dart'),
                  skillChip('Python'),
                  skillChip('SQL'),
                  skillChip('AI / ML'),
                  skillChip('Git & GitHub'),
                ],
              ),

              const SizedBox(height: 30),

              // Contact Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Contact section coming soon!'),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan,
                    foregroundColor: Colors.black,
                  ),

                  child: const Text(
                    'Contact Me',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable Skill Chip
  Widget skillChip(String skill) {
    return Chip(
      label: Text(skill),
      backgroundColor: const Color(0xFF172033),
      labelStyle: const TextStyle(
        color: Colors.cyan,
        fontWeight: FontWeight.w500,
      ),
      side: const BorderSide(
        color: Colors.cyan,
      ),
    );
  }
}