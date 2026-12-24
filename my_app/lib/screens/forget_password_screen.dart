import 'package:flutter/material.dart';
import '../utils/validators.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() =>
      _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState
    extends State<ForgetPasswordScreen> {

  // Form Key
  final _formKey = GlobalKey<FormState>();

  // Text Controllers
  final emailController = TextEditingController();
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Current Step
  int currentStep = 1;

  // Password Visibility
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  @override
  void dispose() {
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

    // No OTP validation in this UI demo.
    setState(() {
      currentStep = 3;
    });
  }

  // STEP 3: Reset Password
  void resetPassword() {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Password reset form completed successfully!'),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF7F6FB),

      appBar: AppBar(
        title: const Text('Forgot Password'),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,

              children: [

                const SizedBox(height: 20),

                // Lock Icon
                const Icon(
                  Icons.lock_reset_rounded,
                  size: 80,
                  color: Color(0xFF6750A4),
                ),

                const SizedBox(height: 20),

                // Heading
                const Text(
                  'Reset Your Password',
                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6750A4),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  currentStep == 1
                      ? 'Enter your email address to receive an OTP.'
                      : currentStep == 2
                          ? 'Enter the OTP sent to your email.'
                          : 'Create your new password.',
                  textAlign: TextAlign.center,

                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 35),

                // STEP 1: EMAIL FIELD
                if (currentStep == 1) ...[

                  TextFormField(
                    controller: emailController,

                    keyboardType: TextInputType.emailAddress,

                    decoration: InputDecoration(
                      labelText: 'Email Address',
                      hintText: 'Enter your registered email',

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

                // STEP 2: OTP FIELD
                if (currentStep == 2) ...[

                  TextFormField(
                    controller: otpController,

                    keyboardType: TextInputType.number,

                    decoration: InputDecoration(
                      labelText: 'Enter OTP',
                      hintText: 'Enter received OTP',

                      prefixIcon: const Icon(
                        Icons.verified_user_outlined,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    // OTP validation is intentionally disabled.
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

                // STEP 3: CREATE NEW PASSWORD
                if (currentStep == 3) ...[

                  // New Password
                  TextFormField(
                    controller: passwordController,

                    obscureText: !isPasswordVisible,

                    decoration: InputDecoration(
                      labelText: 'New Password',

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
                      labelText: 'Confirm New Password',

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

                  SizedBox(
                    height: 52,

                    child: ElevatedButton(
                      onPressed: resetPassword,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6750A4),
                        foregroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),

                      child: const Text(
                        'Reset Password',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],

              ],
            ),
          ),
        ),
      ),
    );
  }
}