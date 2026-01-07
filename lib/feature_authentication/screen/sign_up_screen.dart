import 'package:flutter/material.dart';
import 'package:glow_app/app_colors.dart';
import 'package:glow_app/feature_authentication/controller/authentication_controller.dart';
import 'package:glow_app/feature_authentication/widget/authentication_button.dart';
import 'package:glow_app/feature_authentication/widget/social_link_buttons.dart';
import 'package:glow_app/feature_authentication/widget/text_field_authentication.dart';
import 'package:glow_app/feature_navigation/screen/navigation_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final AuthController _authController = AuthController();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: AppColors.primary,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Title
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/logo.png'),
                        Text(
                          'Sign Up',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Create you Glow account to get started',
                          style: Theme.of(context).textTheme.titleMedium,

                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),
                  AuthTextField(
                    controller: _emailController,
                    labelText: "Email",
                    prefixIcon: Icons.email,
                    validator: _authController.validateEmail,
                  ),

                  const SizedBox(height: 16),

                  AuthTextField(
                    controller: _passwordController,
                    labelText: "Password",
                    prefixIcon: Icons.lock,
                    validator: _authController.validatePassword,
                    obscureText: _obscurePassword,
                    onToggleVisibility: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  AuthTextField(
                    controller: _confirmPasswordController,
                    labelText: "Confirm Password",
                    prefixIcon: Icons.lock_outline,
                    validator: (value) =>
                        _authController.validateConfirmPassword(
                          value,
                          _passwordController.text,
                        ), // compare values
                    obscureText: _obscureConfirmPassword,
                    onToggleVisibility: () {
                      setState(() {
                        _obscureConfirmPassword = !_obscureConfirmPassword;
                      });
                    },
                  ),

                  const SizedBox(height: 20),
                  // Social Login
                  const SizedBox(height: 40),
                  SocialLinkButtons(),
                  AuthButton(
                    text: "Sign Up",
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NavigationScreen(
                              userName: _emailController.text,
                            ),
                          ),
                        );
                      }
                    },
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
