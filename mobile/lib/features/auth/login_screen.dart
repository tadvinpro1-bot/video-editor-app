import 'package:flutter/material.dart';
import '../../widgets/text_field.dart';
import '../../widgets/primary_button.dart';
import '../../core/localization.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context).t;
    return Scaffold(
      appBar: AppBar(title: Text(t('login'))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          AppTextField(label: t('email'), controller: email),
          const SizedBox(height: 12),
          AppTextField(label: t('password'), controller: password, obscure: true),
          const SizedBox(height: 24),
          PrimaryButton(
            text: t('login'),
            loading: loading,
            onPressed: () async {
              setState(() => loading = true);
              // TODO: call backend /auth/login
              await Future.delayed(const Duration(milliseconds: 700));
              if (mounted) setState(() => loading = false);
              if (mounted) Navigator.pushReplacementNamed(context, '/new');
            },
          ),
          TextButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupScreen())),
            child: Text(t('signup')),
          )
        ]),
      ),
    );
  }
}

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context).t;
    return Scaffold(
      appBar: AppBar(title: Text(t('signup'))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          AppTextField(label: t('name'), controller: name),
          const SizedBox(height: 12),
          AppTextField(label: t('email'), controller: email),
          const SizedBox(height: 12),
          AppTextField(label: t('password'), controller: password, obscure: true),
          const SizedBox(height: 24),
          PrimaryButton(
            text: t('signup'),
            loading: loading,
            onPressed: () async {
              setState(() => loading = true);
              // TODO: call backend /auth/signup
              await Future.delayed(const Duration(milliseconds: 700));
              if (mounted) setState(() => loading = false);
              if (mounted) Navigator.pop(context);
            },
          ),
        ]),
      ),
    );
  }
}
