import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();

  bool hidePassword = true, hideConfirm = true;

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    confirm.dispose();
    super.dispose();
  }

  void register() {
    if (formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Registration successful!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    color: const Color(0xFF6750E8),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 45,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Create Account',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              const Text(
                'Create an account to get started.',
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 30),

              field(
                name,
                'Full Name',
                Icons.person,
                (v) => v == null || v.trim().isEmpty ? 'Enter your name' : null,
              ),

              field(
                email,
                'Email Address',
                Icons.email,
                (v) => v == null || !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(v)
                    ? 'Enter a valid email'
                    : null,
              ),

              field(
                password,
                'Password',
                Icons.lock,
                (v) =>
                    v == null || v.length < 6 ? 'Minimum 6 characters' : null,
                obscure: hidePassword,
                toggle: () => setState(() => hidePassword = !hidePassword),
              ),

              field(
                confirm,
                'Confirm Password',
                Icons.lock,
                (v) => v != password.text ? 'Passwords do not match' : null,
                obscure: hideConfirm,
                toggle: () => setState(() => hideConfirm = !hideConfirm),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6750E8),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('CREATE ACCOUNT'),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account?'),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Login'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget field(
    TextEditingController controller,
    String label,
    IconData icon,
    String? Function(String?) validator, {
    bool obscure = false,
    VoidCallback? toggle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          suffixIcon: toggle == null
              ? null
              : IconButton(
                  onPressed: toggle,
                  icon: Icon(obscure ? Icons.visibility_off : Icons.visibility),
                ),
        ),
      ),
    );
  }
}
