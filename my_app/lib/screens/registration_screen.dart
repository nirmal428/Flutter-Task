import 'package:flutter/material.dart';

import '../utils/validators.dart';
import 'login_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {

  // Form Key
  final _formKey = GlobalKey<FormState>();

  // Text Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Registration Steps
  int currentStep = 1;

  // Password Visibility
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    otpController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  // STEP 1: Send OTP
  void sendOtp() {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      currentStep = 2;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Demo: OTP step opened successfully'),
      ),
    );
  }

  // STEP 2: Verify OTP
  void verifyOtp() {

    // OTP validation is not required for this demo.

    setState(() {
      currentStep = 3;
    });
  }

  // STEP 3: Complete Registration
  void completeRegistration() {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration completed successfully!'),
      ),
    );

    // Go back to Login Screen
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF7F6FB),

      appBar: AppBar(
        title: const Text('Create Account'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,

              children: [

                const SizedBox(height: 15),

                // Registration Icon
                const Icon(
                  Icons.person_add_alt_1_rounded,
                  size: 75,
                  color: Color(0xFF6750A4),
                ),

                const SizedBox(height: 18),

                // Heading
                const Text(
                  'Join Socially',
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6750A4),
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  currentStep == 1
                      ? 'Enter your details to get started.'
                      : currentStep == 2
                          ? 'Verify your email with OTP.'
                          : 'Create a secure password for your account.',

                  textAlign: TextAlign.center,

                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 30),

                // STEP 1: NAME AND EMAIL
                if (currentStep == 1) ...[

                  // Full Name
                  TextFormField(
                    controller: nameController,

                    textCapitalization: TextCapitalization.words,

                    decoration: InputDecoration(
                      labelText: 'Full Name',
                      hintText: 'Enter your full name',

                      prefixIcon: const Icon(
                        Icons.person_outline,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Name is required';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Email
                  TextFormField(
                    controller: emailController,

                    keyboardType: TextInputType.emailAddress,

                    decoration: InputDecoration(
                      labelText: 'Email Address',
                      hintText: 'Enter your email',

                      prefixIcon: const Icon(
                        Icons.email_outlined,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    validator: Validators.email,
                  ),

                  const SizedBox(height: 25),

                  // Send OTP Button
                  SizedBox(
                    height: 52,

                    child: ElevatedButton(
                      onPressed: sendOtp,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6750A4),
                        foregroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),

                      child: const Text(
                        'Send OTP',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],

                // STEP 2: OTP
                if (currentStep == 2) ...[

                  TextFormField(
                    controller: otpController,

                    keyboardType: TextInputType.number,

                    decoration: InputDecoration(
                      labelText: 'Enter OTP',
                      hintText: 'Enter OTP received on email',

                      prefixIcon: const Icon(
                        Icons.verified_user_outlined,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    // No OTP validation for now.
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    height: 52,

                    child: ElevatedButton(
                      onPressed: verifyOtp,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6750A4),
                        foregroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),

                      child: const Text(
                        'Verify OTP',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),

                  TextButton(
                    onPressed: () {
                      setState(() {
                        currentStep = 1;
                      });
                    },

                    child: const Text('Change Email'),
                  ),
                ],

                // STEP 3: PASSWORD
                if (currentStep == 3) ...[

                  // Password
                  TextFormField(
                    controller: passwordController,

                    obscureText: !isPasswordVisible,

                    decoration: InputDecoration(
                      labelText: 'Create Password',

                      prefixIcon: const Icon(
                        Icons.lock_outline,
                      ),

                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isPasswordVisible =
                                !isPasswordVisible;
                          });
                        },

                        icon: Icon(
                          isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    validator: Validators.password,
                  ),

                  const SizedBox(height: 20),

                  // Confirm Password
                  TextFormField(
                    controller: confirmPasswordController,

                    obscureText: !isConfirmPasswordVisible,

                    decoration: InputDecoration(
                      labelText: 'Confirm Password',

                      prefixIcon: const Icon(
                        Icons.lock_reset_outlined,
                      ),

                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isConfirmPasswordVisible =
                                !isConfirmPasswordVisible;
                          });
                        },

                        icon: Icon(
                          isConfirmPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    validator: (value) {
                      return Validators.confirmPassword(
                        value,
                        passwordController.text,
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  // Complete Registration
                  SizedBox(
                    height: 52,

                    child: ElevatedButton(
                      onPressed: completeRegistration,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6750A4),
                        foregroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),

                      child: const Text(
                        'Complete Registration',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 20),

                // Already have account
                if (currentStep == 1)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [

                      const Text(
                        'Already have an account?',
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        child: const Text(
                          'Login',
                          style: TextStyle(
                            color: Color(0xFF6750A4),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}