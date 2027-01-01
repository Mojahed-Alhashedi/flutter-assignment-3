import 'package:flutter/material.dart';
import 'validators.dart';
import 'widgets.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();
  bool obscurePassword = true;
  bool agreeTerms = false;

  void submit() {
    if (!agreeTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please agree to the Terms and Privacy Policy')),
      );
      return;
    }
    if (formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created successfully!')),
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
                      const Text('Create your\naccount',
                          style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 28),
                      inputField(
                        label: 'Full name',
                        hint: 'Enter your name',
                        icon: Icons.person_outline,
                        validator: validateName,
                      ),
                      const SizedBox(height: 20),
                      inputField(
                        label: 'Email',
                        hint: 'Enter your email',
                        icon: Icons.mail_outline,
                        validator: validateEmail,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 20),
                      inputField(
                        label: 'Password',
                        hint: 'Create a password',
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: agreeTerms,
                            activeColor: darkGreen,
                            onChanged: (value) =>
                                setState(() => agreeTerms = value ?? false),
                          ),
                          const Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(top: 12),
                              child: Text.rich(
                                TextSpan(
                                  text: 'I agree to the ',
                                  children: [
                                    TextSpan(
                                      text: 'Terms of Service',
                                      style: TextStyle(
                                          color: darkGreen,
                                          decoration: TextDecoration.underline),
                                    ),
                                    TextSpan(text: ' and '),
                                    TextSpan(
                                      text: 'Privacy Policy',
                                      style: TextStyle(
                                          color: darkGreen,
                                          decoration: TextDecoration.underline),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      primaryButton('Sign Up', submit),
                      const SizedBox(height: 20),
                      orDivider(),
                      const SizedBox(height: 20),
                      facebookButton('Sign up with Facebook', () {}),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Already have an account? '),
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: const Text('Log In',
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