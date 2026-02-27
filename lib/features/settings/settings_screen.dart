import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/core/theme/theme_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Settings"), centerTitle: true,),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            "Appearance",
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Card(
            child: Column(
              children: [
                RadioListTile<ThemeMode>(
                  title: const Text("System Default"),
                  value: ThemeMode.system,
                  groupValue: themeMode,
                  onChanged: (value) {
                    ref.read(themeModeProvider.notifier).state = value!;
                  },
                ),
                RadioListTile<ThemeMode>(
                  title: const Text("Light Mode"),
                  value: ThemeMode.light,
                  groupValue: themeMode,
                  onChanged: (value) {
                    ref.read(themeModeProvider.notifier).state = value!;
                  },
                ),
                RadioListTile<ThemeMode>(
                  title: const Text("Dark Mode"),
                  value: ThemeMode.dark,
                  groupValue: themeMode,
                  onChanged: (value) {
                    ref.read(themeModeProvider.notifier).state = value!;
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          Text(
            "About",
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Card(
            child: const ListTile(
              leading: Icon(Icons.info_outline),
              title: Text("TaskFlow"),
              subtitle: Text("Version 1.0.0"),
            ),
          ),

          const SizedBox(height: 12),

          Card(
            child: const ListTile(
              leading: Icon(Icons.code),
              title: Text("Built with Flutter & Riverpod"),
            ),
          ),
        ],
      ),
    );
  }
}