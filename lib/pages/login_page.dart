

import 'package:material_ui/material_ui.dart';
import 'package:mobileapplicationapp/pages/dashboard_page.dart';
import 'package:mobileapplicationapp/pages/register_page.dart';
import 'package:mobileapplicationapp/widgets/auth_widgets.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool get _canSubmit =>
      _emailController.text.trim().isNotEmpty &&
      _passwordController.text.isNotEmpty;

  void _goToRegister() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const RegisterPage()),
    );
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DashboardPage()),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      isLogin: true,
      onLoginTab: () {},
      onRegisterTab: _goToRegister,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome back",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "Sign in to your account to continue.",
              style: TextStyle(fontSize: 14, color: AppColors.muted),
            ),
            const SizedBox(height: 24),
            AuthField(
              controller: _emailController,
              label: "Email Address",
              hint: "you@example.com",
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: validateEmail,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 18),
            AuthField(
              controller: _passwordController,
              label: "Password",
              hint: "Enter password",
              isPassword: true,
              textInputAction: TextInputAction.done,
              validator: validatePassword,
              onChanged: (_) => setState(() {}),
              trailingLabel: GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Forgot password tapped")),
                  );
                },
                child: const Text(
                  "Forgot?",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brand,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            AuthButton(text: "Login", onPressed: _canSubmit ? _login : null),
            const SizedBox(height: 18),
            AuthBottomLink(
              question: "Don't have an account?",
              action: "Register now",
              onTap: _goToRegister,
            ),
          ],
        ),
      ),
    );
  }
}