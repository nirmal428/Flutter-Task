
import 'package:flutter/material.dart';
import 'package:task3/screens/home_screen.dart';


class ContactScreen extends StatefulWidget {
  final VoidCallback onBack;

  const ContactScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {

  // Form Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  // Send Message Function
  void sendMessage() {
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String message = messageController.text.trim();

    if (name.isEmpty || email.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields'),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Message submitted successfully!'),
        ),
      );

      nameController.clear();
      emailController.clear();
      messageController.clear();
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1220),
        foregroundColor: Colors.white,
        elevation: 0,

        title: const Text(
          "Contact Me",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
        },),
      ),



      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Heading
            const Text(
              'Get In Touch',
              style: TextStyle(
                color: Colors.cyan,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Have a project or an opportunity? '
              'Feel free to contact me.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 30),

            // Contact Information
            const Text(
              'Contact Information',
              style: TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            contactItem(
              Icons.email,
              'Email',
              'your-email@example.com',
            ),

            contactItem(
              Icons.phone,
              'Phone',
              '+91 XXXXX XXXXX',
            ),

            contactItem(
              Icons.location_on,
              'Location',
              'Lucknow, Uttar Pradesh',
            ),

            const SizedBox(height: 30),

            // Contact Form
            const Text(
              'Send Me a Message',
              style: TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Name Field
            textField(
              controller: nameController,
              hint: 'Enter your name',
              icon: Icons.person,
            ),

            const SizedBox(height: 15),

            // Email Field
            textField(
              controller: emailController,
              hint: 'Enter your email',
              icon: Icons.email,
            ),

            const SizedBox(height: 15),

            // Message Field
            TextField(
              controller: messageController,
              maxLines: 5,
              style: const TextStyle(color: Colors.white),

              decoration: InputDecoration(
                hintText: 'Write your message...',
                hintStyle: const TextStyle(color: Colors.white54),

                prefixIcon: const Icon(
                  Icons.message,
                  color: Colors.cyan,
                ),

                filled: true,
                fillColor: const Color(0xFF172033),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Send Button
            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: sendMessage,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  foregroundColor: Colors.black,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                child: const Text(
                  'Send Message',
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
    );
  }

  // Reusable Contact Information Widget
  Widget contactItem(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: Row(
        children: [

          Container(
            height: 45,
            width: 45,

            decoration: BoxDecoration(
              color: Colors.cyan.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),

            child: Icon(
              icon,
              color: Colors.cyan,
            ),
          ),

          const SizedBox(width: 15),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                title,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Reusable TextField Widget
  Widget textField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),

        prefixIcon: Icon(
          icon,
          color: Colors.cyan,
        ),

        filled: true,
        fillColor: const Color(0xFF172033),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
