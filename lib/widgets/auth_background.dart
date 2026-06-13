import 'dart:math';
import 'package:flutter/material.dart';
 
/// Returns true only if [email] is a valid Gmail address
/// (must end with "@gmail.com", case-insensitive).
bool isValidGmail(String email) {
  final pattern = RegExp(r'^[\w.+-]+@gmail\.com$', caseSensitive: false);
  return pattern.hasMatch(email.trim());
}
 
/// Returns true only if [password]:
/// - is at least 8 characters long
/// - contains at least one letter
/// - contains at least one number
/// - contains at least one symbol (non-alphanumeric)
bool isValidPassword(String password) {
  if (password.length < 8) return false;
 
  final hasLetter = RegExp(r'[A-Za-z]').hasMatch(password);
  final hasNumber = RegExp(r'[0-9]').hasMatch(password);
  final hasSymbol = RegExp(r'[^A-Za-z0-9]').hasMatch(password);
 
  return hasLetter && hasNumber && hasSymbol;
}
 
/// Shared background for the Login and Signup screens.
/// Provides the dark navy gradient, floating glass "bubbles"
/// (which gently move up and down), app logo, title and tagline,
/// then lays the [card] widget (the glass form card) on top.

class AuthBackground extends StatefulWidget {
  final Widget card;
 
  const AuthBackground({super.key, required this.card});

  @override
  State<AuthBackground> createState() => _AuthBackgroundState();
}

class _AuthBackgroundState extends State<AuthBackground> with SingleTickerProviderStateMixin{
  late final AnimationController _controller;
 
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }
 
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
 
  /// A bubble that gently floats up and down.
  ///
  /// [phase] (0.0 - 1.0) offsets where in the cycle this bubble
  /// starts, so bubbles don't all move in sync.
  /// [amplitude] controls how far (in pixels) it moves up/down.
  Widget _bubble({
    double? top,
    double? left,
    double? right,
    double? bottom,
    required double size,
    double opacity = 0.08,
    double phase = 0,
    double amplitude = 12,
  }) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      bottom: bottom,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = (_controller.value + phase) * 2 * pi;
          return Transform.translate(
            offset: Offset(0, amplitude * sin(t)),
            child: child,
          );
        },
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(opacity),
            border: Border.all(
              color: Colors.white.withOpacity(opacity + 0.05),
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Dark navy gradient background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF13283D),
                  Color(0xFF0E2233),
                  Color(0xFF081420),
                ],
              ),
            ),
          ),
 
          // Decorative glowing bubbles, each floating up and down
          // at a slightly different speed/offset for a natural feel.
          _bubble(top: 40, left: 10, size: 70, opacity: 0.06, phase: 0.0, amplitude: 14),
          _bubble(top: 30, right: -30, size: 120, opacity: 0.05, phase: 0.2, amplitude: 18),
          _bubble(top: 150, left: -40, size: 100, opacity: 0.05, phase: 0.4, amplitude: 16),
          _bubble(top: 230, right: 30, size: 50, opacity: 0.10, phase: 0.6, amplitude: 10),
          _bubble(top: 320, left: 60, size: 60, opacity: 0.07, phase: 0.1, amplitude: 12),
          _bubble(top: 380, right: 70, size: 40, opacity: 0.12, phase: 0.5, amplitude: 8),
          _bubble(bottom: 60, left: -20, size: 90, opacity: 0.05, phase: 0.3, amplitude: 14),
          _bubble(bottom: 120, right: -10, size: 70, opacity: 0.07, phase: 0.7, amplitude: 11),
 
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 30,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 30),
 
                  // Logo
                  Container(
                    height: 64,
                    width: 64,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.cyan.withOpacity(0.12),
                      border: Border.all(
                        color: Colors.cyanAccent.withOpacity(0.6),
                        width: 1.5,
                      ),
                    ),
                    child: const Icon(
                      Icons.home_work_outlined,
                      color: Colors.cyanAccent,
                      size: 32,
                    ),
                  ),
 
                  const SizedBox(height: 16),
 
                  const Text(
                    "OpenRent",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
 
                  const SizedBox(height: 6),
 
                  Text(
                    "Find Your Perfect Rental Home",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.cyanAccent.withOpacity(0.85),
                      letterSpacing: 0.3,
                    ),
                  ),
 
                  const SizedBox(height: 40),
 
                  // Glass card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F2436).withOpacity(0.85),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.08),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: widget.card,
                  ),
 
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
 
/// Pill-shaped Sign In / Sign Up tab switcher shown at the
/// top of the glass card.
class AuthTabSwitcher extends StatelessWidget {
  final bool isLoginActive;
  final VoidCallback onSignInTap;
  final VoidCallback onSignUpTap;
 
  const AuthTabSwitcher({
    super.key,
    required this.isLoginActive,
    required this.onSignInTap,
    required this.onSignUpTap,
  });
 
  Widget _tab({
    required String label,
    required IconData icon,
    required bool active,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: active
                ? const LinearGradient(
                    colors: [Color(0xFF22D3EE), Color(0xFF2563EB)],
                  )
                : null,
            color: active ? null : Colors.transparent,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: active ? Colors.white : Colors.white60,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: active ? Colors.white : Colors.white60,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          _tab(
            label: "Sign In",
            icon: Icons.lock_outline,
            active: isLoginActive,
            onTap: onSignInTap,
          ),
          _tab(
            label: "Sign Up",
            icon: Icons.person_add_alt_1_outlined,
            active: !isLoginActive,
            onTap: onSignUpTap,
          ),
        ],
      ),
    );
  }
}
 
/// Dark glass-style text field used inside the auth card.
class AuthTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType keyboardType;
 
  const AuthTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType = TextInputType.text,
  });
 
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.4)),
        prefixIcon: Icon(icon, color: Colors.cyanAccent, size: 20),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.08)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.08)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.cyanAccent),
        ),
      ),
    );
  }
}
 
/// Cyan -> blue gradient call-to-action button used for
/// "Sign In" / "Create Account".
class AuthGradientButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
 
  const AuthGradientButton({
    super.key,
    required this.label,
    required this.onPressed,
  });
 
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
              colors: [Color(0xFF22D3EE), Color(0xFF2563EB)],
            ),
          ),
          child: Container(
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
 
/// Bottom row e.g. "Don't have an account? Sign up"
class AuthSwitchPrompt extends StatelessWidget {
  final String text;
  final String actionText;
  final VoidCallback onTap;
 
  const AuthSwitchPrompt({
    super.key,
    required this.text,
    required this.actionText,
    required this.onTap,
  });
 
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            " $actionText",
            style: const TextStyle(
              color: Colors.cyanAccent,
              fontWeight: FontWeight.bold,
              fontSize: 13,
              decoration: TextDecoration.underline,
              decorationColor: Colors.cyanAccent,
            ),
          ),
        ),
      ],
    );
  }
}
