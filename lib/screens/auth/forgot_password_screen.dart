import 'package:flutter/material.dart';
import '../../../consts/app_colors.dart';
import '../../../consts/validator.dart';
import '../../../widgets/subtitle_text.dart';
import '../../../widgets/title_text.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _requestLink() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    final ok = await context.read<AuthProvider>().sendPasswordReset(email);
    if (!ok) return;

    navigator.pop();
    messenger.showSnackBar(
      SnackBar(content: Text('Link za reset je poslat na $email')),
    );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FootyHub')),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            children: [
              const SizedBox(height: 32),
              const Icon(Icons.lock_reset, size: 80, color: AppColors.primary),
              const SizedBox(height: 16),
              const TitleText(label: 'Zaboravljena lozinka'),
              const SizedBox(height: 8),
              const SubtitleText(
                label: 'Unesi email adresu na koju želiš da ti pošaljemo link za reset lozinke.',
              ),
              const SizedBox(height: 32),
              Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'tvojemail@email.com',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: MyValidators.emailValidator,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _requestLink,
                icon: const Icon(Icons.send),
                label: const Text('Pošalji link'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}