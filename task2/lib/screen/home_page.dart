import 'package:flutter/material.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Basic Info"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      
      body: Padding(
        padding: const EdgeInsets.all(16),

        child: ListView(
          children: [

            Row(children: [
              Image.asset(
                'assets/images/9.jpg',
                width: 100,
                height: 100,
              ),

              SizedBox(width: 15),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Nirmal maurya",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                  ),
                 ),
                  Text("Flutter Developer"),
                ],
              )


            ],),

            const SizedBox(height: 10),

          
            const Text(
              "I am a passionate Computer Science graduate "
              "interested in Flutter development, AI/ML, and "
              "building innovative applications. I enjoy learning "
              "new technologies and developing practical projects "
              "to solve real-world problems.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 25),

          
            const Text(
              "Contact Information",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Row(
              children: [
                Icon(Icons.email, color: Colors.blue),
                SizedBox(width: 10),
                Text("nirmal@gmail.com"),
              ],
            ),

            const SizedBox(height: 15),

            const Row(
              children: [
                Icon(Icons.phone, color: Colors.blue),
                SizedBox(width: 10),
                Text("+91 XXXXX"),
              ],
            ),

            const SizedBox(height: 15),

            const Row(
              children: [
                Icon(Icons.location_on, color: Colors.blue),
                SizedBox(width: 10),
                Text("Lucknow, Uttar Pradesh"),
              ],
            ),

            const SizedBox(height: 30),

            
            const Text(
              "My Skills",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                skillChip("Flutter"),
                skillChip("Dart"),
                skillChip("Python"),
                skillChip("Machine Learning"),
                skillChip("SQL"),
                skillChip("AI/ML"),
              ],
            ),

            const SizedBox(height: 30),

          ],
        ),
      ),
    );
  }

  Widget skillChip(String skill) {
    return Chip(
      label: Text(skill),
      backgroundColor: Colors.blue.shade100,
      side: BorderSide.none,
    );
  }
}
