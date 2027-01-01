import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'validators.dart';
import 'widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  bool obscurePassword = true;
  bool rememberMe = false;

  void submit() {
    if (formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Welcome back!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            const HeaderIllustration(),
            Padding(
              padding: const EdgeInsets.only(top: 182),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
                decoration: const BoxDecoration(
                  color: cream,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Welcome back',
                          style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      const Text('Log in to your account',
                          style: TextStyle(fontSize: 16, color: Colors.grey)),
                      const SizedBox(height: 28),
                      inputField(
                        label: 'Username or email',
                        hint: 'Enter username or email',
                        icon: Icons.person_outline,
                        validator: validateUsernameOrEmail,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 20),
                      inputField(
                        label: 'Password',
                        hint: 'Enter password',
                        icon: Icons.lock_outline,
                        validator: validatePassword,
                        obscureText: obscurePassword,
                        suffixIcon: IconButton(
                          icon: Icon(obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined),
                          onPressed: () =>
                              setState(() => obscurePassword = !obscurePassword),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Checkbox(
                            value: rememberMe,
                            activeColor: darkGreen,
                            onChanged: (value) =>
                                setState(() => rememberMe = value ?? false),
                          ),
                          const Text('Remember me'),
                          const Spacer(),
                          TextButton(
                            onPressed: () {},
                            child: const Text('Forgot password?',
                                style: TextStyle(color: darkGreen)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      primaryButton('Log In', submit),
                      const SizedBox(height: 20),
                      orDivider(),
                      const SizedBox(height: 20),
                      facebookButton('Log in with Facebook', () {}),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Don't have an account? "),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const SignUpScreen()),
                            ),
                            child: const Text('Sign Up',
                                style: TextStyle(
                                    color: darkGreen,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}