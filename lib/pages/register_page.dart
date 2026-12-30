import 'package:material_ui/material_ui.dart';
import 'package:mobileapplicationapp/pages/login_page.dart';
import 'package:mobileapplicationapp/widgets/auth_widgets.dart';

enum AccountRole { user, admin }

enum Gender {
  male("Male"),
  female("Female"),
  other("Other");

  final String label;
  const Gender(this.label);
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  AccountRole _role = AccountRole.user;
  Gender? _gender;

  String get _roleLabel => _role == AccountRole.user ? "User" : "Admin";

  bool get _canSubmit =>
      _nameController.text.trim().isNotEmpty &&
      _emailController.text.trim().isNotEmpty &&
      _phoneController.text.trim().isNotEmpty &&
      _addressController.text.trim().isNotEmpty &&
      _gender != null &&
      _passwordController.text.isNotEmpty &&
      _confirmController.text.isNotEmpty;

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Registered as $_roleLabel. Please log in.")),
    );
    _goToLogin();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    void refresh(String _) => setState(() {});

    return AuthLayout(
      isLogin: false,
      onLoginTab: _goToLogin,
      onRegisterTab: () {},
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Create Account",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Account Role",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _RoleChip(
                    label: "User",
                    icon: Icons.person_outline,
                    selected: _role == AccountRole.user,
                    onTap: () => setState(() => _role = AccountRole.user),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _RoleChip(
                    label: "Admin",
                    icon: Icons.person,
                    selected: _role == AccountRole.admin,
                    onTap: () => setState(() => _role = AccountRole.admin),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            AuthField(
              controller: _nameController,
              label: "Full Name",
              hint: "Your full name",
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              onChanged: refresh,
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? "Full name is required"
                  : null,
            ),
            const SizedBox(height: 16),
            AuthField(
              controller: _emailController,
              label: "Email",
              hint: "you@example.com",
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              onChanged: refresh,
              validator: validateEmail,
            ),
            const SizedBox(height: 16),
            AuthField(
              controller: _phoneController,
              label: "Phone Number",
              hint: "98XXXXXXXX",
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              onChanged: refresh,
              validator: (v) {
                final value = v?.trim() ?? '';
                if (value.isEmpty) return "Phone number is required";
                if (!RegExp(r'^9[78]\d{8}$').hasMatch(value)) {
                  return "Enter a valid 10-digit phone number";
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            AuthField(
              controller: _addressController,
              label: "Address",
              hint: "Street, city, district",
              keyboardType: TextInputType.streetAddress,
              textInputAction: TextInputAction.next,
              onChanged: refresh,
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? "Address is required"
                  : null,
            ),
            const SizedBox(height: 16),
            const Text(
              "Gender",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<Gender>(
              initialValue: _gender,
              isExpanded: true,
              hint: const Text(
                "Select gender",
                style: TextStyle(fontSize: 15, color: Color(0xFF9E9E9E)),
              ),
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.muted,
              ),
              style: const TextStyle(fontSize: 15, color: AppColors.text),
              dropdownColor: Colors.white,
              borderRadius: BorderRadius.circular(16),
              decoration: authInputDecoration(),
              items: [
                for (final gender in Gender.values)
                  DropdownMenuItem(value: gender, child: Text(gender.label)),
              ],
              onChanged: (value) => setState(() => _gender = value),
              validator: (v) => v == null ? "Gender is required" : null,
            ),
            const SizedBox(height: 16),
            AuthField(
              controller: _passwordController,
              label: "Password",
              hint: "At least 6 characters",
              isPassword: true,
              textInputAction: TextInputAction.next,
              onChanged: refresh,
              validator: validatePassword,
            ),
            const SizedBox(height: 16),
            AuthField(
              controller: _confirmController,
              label: "Confirm Password",
              hint: "Re-enter password",
              isPassword: true,
              textInputAction: TextInputAction.done,
              onChanged: refresh,
              validator: (v) {
                if (v == null || v.isEmpty) {
                  return "Please confirm your password";
                }
                if (v != _passwordController.text) {
                  return "Passwords do not match";
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            AuthButton(
              text: "Register as $_roleLabel",
              onPressed: _canSubmit ? _register : null,
            ),
            const SizedBox(height: 14),
            AuthBottomLink(
              question: "Already registered?",
              action: "Login",
              onTap: _goToLogin,
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _RoleChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: selected ? AppColors.roleSelectedBg : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? const Color(0xFF555555) : AppColors.border,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: selected ? AppColors.brand : AppColors.text,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: selected ? AppColors.brand : AppColors.text,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
