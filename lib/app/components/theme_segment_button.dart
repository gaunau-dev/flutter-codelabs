import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../config/theme_mode_notifier.dart';

class ThemeModeSegmentedButton extends StatefulWidget {
  const ThemeModeSegmentedButton({super.key});

  @override
  State<ThemeModeSegmentedButton> createState() =>
      _ThemeModeSegmentedButtonState();
}

class _ThemeModeSegmentedButtonState extends State<ThemeModeSegmentedButton> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SegmentedButton<ThemeMode>(
      segments: const [
        ButtonSegment(
          value: ThemeMode.light,
          icon: Icon(Icons.light_mode),
          label: Text('Light'),
        ),
        ButtonSegment(
          value: ThemeMode.dark,
          icon: Icon(Icons.dark_mode),
          label: Text('Dark'),
        ),
        ButtonSegment(
          value: ThemeMode.system,
          icon: Icon(Icons.settings_suggest),
          label: Text('System'),
        ),
      ],
      selected: <ThemeMode>{_themeMode},
      onSelectionChanged: (newSelection) {

        setState(() {
          _themeMode = newSelection.first;
        });

        final newMode = newSelection.first;
        context.read<ThemeModeNotifier>().setThemeMode(newMode);
        // TODO: Gọi notifier hoặc setThemeMode() ở đây nếu dùng Provider/BLoC
      },
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? colorScheme.primaryContainer
              : colorScheme.surfaceContainerHigh;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? colorScheme.onPrimaryContainer
              : colorScheme.onSurfaceVariant;
        }),
      ),
    );
  }
}
