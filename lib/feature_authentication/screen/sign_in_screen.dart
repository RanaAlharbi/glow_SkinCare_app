import 'package:flutter/material.dart';
import 'package:glow_app/app_colors.dart';
import 'package:glow_app/feature_authentication/controller/authentication_controller.dart';
import 'package:glow_app/feature_authentication/screen/sign_up_screen.dart';
import 'package:glow_app/feature_authentication/widget/authentication_button.dart';
import 'package:glow_app/feature_authentication/widget/social_link_buttons.dart';
import 'package:glow_app/feature_authentication/widget/text_field_authentication.dart';
import 'package:glow_app/feature_navigation/screen/navigation_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final AuthController _authController = AuthController();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Title
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/logo.png'),
                        Text(
                          'Sign In',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Welcome back, you have been missed!',
                          style: Theme.of(context).textTheme.titleMedium,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Email Field
                  AuthTextField(
                    controller: _emailController,
                    labelText: "Email",
                    prefixIcon: Icons.email,
                    validator: _authController.validateEmail,
                  ),

                  const SizedBox(height: 16),

                  // Password Field
                  AuthTextField(
                    controller: _passwordController,
                    labelText: "Password",
                    prefixIcon: Icons.lock,
                    validator: _authController.validatePassword,
                    obscureText: _obscurePassword, //to hide passwored
                    onToggleVisibility: () {
                      setState(() {
                        _obscurePassword =
                            !_obscurePassword; //called when the user taps the "eye" icon
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  // Login Button
                  AuthButton(
                    text: "Login",
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        //validation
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

                  const SizedBox(height: 20),

                  // Social Login
                  const SizedBox(height: 40),
                  SocialLinkButtons(),

                  //Link to sign Up Page 
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don’t have an account?", style: TextStyle(color: AppColors.lightCream)),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SignUpScreen(),
                            ),
                          );
                        },
                        child: const Text("Sign Up"),
                      ),
                    ],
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
