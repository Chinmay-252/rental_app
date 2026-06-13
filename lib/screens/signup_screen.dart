import 'package:flutter/material.dart';
import 'login_screen.dart';
import '../widgets/auth_background.dart';


class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
     final TextEditingController fullNameController = TextEditingController();
 
  final TextEditingController phoneController = TextEditingController();
 
  final TextEditingController emailController = TextEditingController();
 
  final TextEditingController passwordController = TextEditingController();
 
  final TextEditingController confirmPasswordController =
      TextEditingController();
 
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
 
  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
 
  void registerUser() {
    if (fullNameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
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
 
    if (passwordController.text != confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match')),
      );
      return;
    }
 
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Account created successfully')),
    );
 
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return AuthBackground(
      card: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthTabSwitcher(
            isLoginActive: false,
            onSignInTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            onSignUpTap: () {},
          ),
 
          const SizedBox(height: 20),
 
          AuthTextField(
            controller: fullNameController,
            hint: "Full name",
            icon: Icons.person_outline,
          ),
 
          const SizedBox(height: 16),
 
          AuthTextField(
            controller: phoneController,
            hint: "Phone number",
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),
 
          const SizedBox(height: 16),
 
          AuthTextField(
            controller: emailController,
            hint: "Email address",
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
          ),
 
          const SizedBox(height: 16),
 
          AuthTextField(
            controller: passwordController,
            hint: "Create password",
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
 
          const SizedBox(height: 16),
 
          AuthTextField(
            controller: confirmPasswordController,
            hint: "Confirm password",
            icon: Icons.lock_outline,
            obscureText: obscureConfirmPassword,
            suffixIcon: IconButton(
              icon: Icon(
                obscureConfirmPassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: Colors.white54,
                size: 20,
              ),
              onPressed: () {
                setState(() {
                  obscureConfirmPassword = !obscureConfirmPassword;
                });
              },
            ),
          ),
 
          const SizedBox(height: 16),
 
          Text.rich(
            TextSpan(
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 12,
              ),
              children: const [
                TextSpan(text: "By continuing you agree to our "),
                TextSpan(
                  text: "Terms",
                  style: TextStyle(
                    color: Colors.cyanAccent,
                    decoration: TextDecoration.underline,
                  ),
                ),
                TextSpan(text: " & "),
                TextSpan(
                  text: "Privacy Policy",
                  style: TextStyle(
                    color: Colors.cyanAccent,
                    decoration: TextDecoration.underline,
                  ),
                ),
                TextSpan(text: "."),
              ],
            ),
          ),
 
          const SizedBox(height: 20),
 
          AuthGradientButton(
            label: "Create Account",
            onPressed: registerUser,
          ),
 
          const SizedBox(height: 20),
 
          AuthSwitchPrompt(
            text: "Already have an account?",
            actionText: "Sign in",
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
