
import 'package:flutter/material.dart';
import 'forget_password_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();

  bool isPasswordVisible = false;

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // Login Function
  void login() {

    if (_formKey.currentState!.validate()) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomePage(),
        ),
      );

    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  // Login Icon
                  const Center(
                    child: Icon(
                      Icons.lock_outline,
                      size: 65,
                      color: Colors.cyanAccent,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Welcome Text
                  const Center(
                    child: Text(
                      "Welcome Back",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Center(
                    child: Text(
                      "Login to continue",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white60,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Email Label
                  const Text(
                    "Email Address",
                    style: TextStyle(color: Colors.white54),
                  ),

                  const SizedBox(height: 10),

                  // Email Field
                  TextFormField(
                    controller: emailController,

                    keyboardType: TextInputType.emailAddress,

                    textInputAction: TextInputAction.next,

                    autofillHints: const [
                      AutofillHints.email,
                    ],

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration: InputDecoration(
                      hintText: "example@gmail.com",

                      hintStyle: const TextStyle(
                        color: Colors.white54,
                      ),

                      prefixIcon: const Icon(
                        Icons.email_outlined,
                        color: Colors.cyanAccent,
                      ),

                      filled: true,
                      fillColor: const Color(0xFF172337),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),

                    // Email Validation
                    validator: (value) {

                      String email = value?.trim() ?? "";

                      if (email.isEmpty) {
                        return "Please enter your email";
                      }

                      final emailRegex = RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                      );

                      if (!emailRegex.hasMatch(email)) {
                        return "Please enter a valid email address";
                      }

                      return null;
                    },

                    onChanged: (value) {
                      // Remove extra spaces from validation input
                    },
                  ),

                  const SizedBox(height: 20),

                  // Password Label
                  const Text(
                    "Password",
                    style: TextStyle(color: Colors.white54),
                  ),

                  const SizedBox(height: 10),

                  // Password Field
                  TextFormField(
                    controller: passwordController,

                    obscureText: !isPasswordVisible,

                    textInputAction: TextInputAction.done,

                    autofillHints: const [
                      AutofillHints.password,
                    ],

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration: InputDecoration(
                      hintText: "Enter your password -> Nirmal@123",

                      hintStyle: const TextStyle(
                        color: Colors.white54,
                      ),

                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        color: Colors.cyanAccent,
                      ),

                      suffixIcon: IconButton(
                        icon: Icon(
                          isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.white60,
                        ),

                        onPressed: () {
                          setState(() {
                            isPasswordVisible =
                                !isPasswordVisible;
                          });
                        },
                      ),

                      filled: true,
                      fillColor: const Color(0xFF172337),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),

                    // Password Validation
                    validator: (value) {

                      if (value == null || value.isEmpty) {
                        return "Please enter your password";
                      }

                      if (value.length < 8) {
                        return "Password must be at least 8 characters";
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  // Forgot Password
                  Align(
                    alignment: Alignment.centerRight,

                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const ForgetPasswordScreen(),
                          ),
                        );
                      },

                      child: const Text(
                        "Forgot Password?",
                        style: TextStyle(
                          color: Colors.cyanAccent,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Login Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      onPressed: login,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyanAccent,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      child: const Text(
                        "Login",
                        style: TextStyle(
                          color: Color(0xFF0B1220),
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
