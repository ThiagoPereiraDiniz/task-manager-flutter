import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/onboarding/pages/onboarding_page.dart';

class SettingsPage extends StatelessWidget {
  final VoidCallback onToggleTheme;

  const SettingsPage({super.key, required this.onToggleTheme});

  Future<void> _showOnboarding(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();

    // 🔄 Marca onboarding como não concluído
    await prefs.setBool('onboarding_completed', false);

    Navigator.push(
      context,
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => OnboardingPage(
          onFinish: () async {
            await prefs.setBool('onboarding_completed', true);

            Navigator.pop(context); // Fecha onboarding
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('Ver tutorial'),
            subtitle: const Text('Rever como o app funciona'),
            onTap: () => _showOnboarding(context),
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.dark_mode),
            title: const Text('Alternar tema'),
            subtitle: const Text('Modo claro / escuro'),
            onTap: onToggleTheme,
          ),
        ],
      ),
    );
  }
}
