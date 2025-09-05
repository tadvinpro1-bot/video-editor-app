import 'package:flutter/material.dart';
import '../../core/localization.dart';

class WelcomeScreen extends StatelessWidget {
  final VoidCallback onGetStarted;
  const WelcomeScreen({super.key, required this.onGetStarted});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context).t;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Text(t('welcome_title'), style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              const Icon(Icons.movie_creation_outlined, size: 96),
              const Spacer(),
              FilledButton(
                onPressed: onGetStarted,
                child: Text(t('welcome_cta')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
