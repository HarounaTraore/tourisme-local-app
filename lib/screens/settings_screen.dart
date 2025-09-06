import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade300,
        title: Text(
          tr('settings'),
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text(tr('dark_mode')),
            value: theme == ThemeMode.dark,
            onChanged: (v) => ref.read(themeProvider.notifier).state =
                v ? ThemeMode.dark : ThemeMode.light,
          ),
          ListTile(
            title: Text(tr('language')),
            trailing: DropdownButton<Locale>(
              value: context.locale,
              items: const [
                DropdownMenuItem(value: Locale('fr'), child: Text('Français')),
                DropdownMenuItem(value: Locale('en'), child: Text('English')),
              ],
              onChanged: (loc) {
                if (loc != null) context.setLocale(loc);
              },
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(tr('about')),
          ),
        ],
      ),
    );
  }
}
