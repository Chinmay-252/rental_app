import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'signup_screen.dart';
import '../widgets/auth_background.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
     final TextEditingController emailController = TextEditingController();
 
  final TextEditingController passwordController = TextEditingController();
 
  bool obscurePassword = true;
 
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
 
  void loginUser() {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter email and password'),
        ),
      );
      return;
    }
 
    if (!isValidGmail(emailController.text)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid @gmail.com email address'),
        ),
      );
      return;
    }
 
    if (!isValidPassword(passwordController.text)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Password must be at least 8 characters and include a letter, a number, and a symbol',
          ),
        ),
      );
      return;
    }
 
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
    );
  }


   @override
  Widget build(BuildContext context) {
    return AuthBackground(
      card: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthTabSwitcher(
            isLoginActive: true,
            onSignInTap: () {},
            onSignUpTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const SignupScreen()),
              );
            },
          ),
 
          const SizedBox(height: 20),
 
          AuthTextField(
            controller: emailController,
            hint: "Email address",
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
          ),
 
          const SizedBox(height: 16),
 
          AuthTextField(
            controller: passwordController,
            hint: "Password",
            icon: Icons.lock_outline,
            obscureText: obscurePassword,
            suffixIcon: IconButton(
              icon: Icon(
                obscurePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: Colors.white54,
                size: 20,
              ),
              onPressed: () {
                setState(() {
                  obscurePassword = !obscurePassword;
                });
              },
            ),
          ),
 
          const SizedBox(height: 10),
 
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Password reset coming soon"),
                  ),
                );
              },
              child: const Text(
                "Forgot password?",
                style: TextStyle(color: Colors.cyanAccent, fontSize: 12),
              ),
            ),
          ),
 
          const SizedBox(height: 6),
 
          AuthGradientButton(
            label: "Sign In",
            onPressed: loginUser,
          ),
 
          const SizedBox(height: 20),
 
          AuthSwitchPrompt(
            text: "Don't have an account?",
            actionText: "Sign up",
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const SignupScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
