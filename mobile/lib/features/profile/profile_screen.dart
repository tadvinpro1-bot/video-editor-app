import 'package:flutter/material.dart';
import '../../core/localization.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool dark = false;
  bool fa = true;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context).t;
    return Scaffold(
      appBar: AppBar(title: Text(t('profile'))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SwitchListTile(
              title: Text(t('dark_mode')),
              value: dark,
              onChanged: (v) => setState(() => dark = v),
            ),
            ListTile(
              title: Text(t('language')),
              subtitle: Text(fa ? 'فارسی' : 'English'),
              trailing: DropdownButton<bool>(
                value: fa,
                onChanged: (v) => setState(() => fa = v ?? true),
                items: const [
                  DropdownMenuItem(value: true, child: Text('فارسی')),
                  DropdownMenuItem(value: false, child: Text('English')),
                ],
              ),
            ),
            const SizedBox(height: 24),
            OutlinedButton(onPressed: (){}, child: Text(t('logout'))),
          ],
        ),
      ),
    );
  }
}
