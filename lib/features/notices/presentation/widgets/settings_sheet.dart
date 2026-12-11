import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/extentions/context_extention.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../../../../core/theme/app_dimentions.dart';
import '../../../../extentions/context_extention.dart';

/// Settings: language (English / বাংলা) and theme (Light / Dark).
Future<void> showSettingsSheet(
  BuildContext context, {
  required ThemeMode themeMode,
  required ValueChanged<ThemeMode> onThemeModeChanged,
}) {
  return showModalBottomSheet<void>(
    context: context,
    builder: (_) => _SettingsSheet(
      themeMode: themeMode,
      onThemeModeChanged: onThemeModeChanged,
    ),
  );
}

class _SettingsSheet extends StatefulWidget {
  const _SettingsSheet({
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  State<_SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends State<_SettingsSheet> {
  late ThemeMode _mode = widget.themeMode;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppDimensions.headerMargin,
          0,
          AppDimensions.headerMargin,
          AppDimensions.paddingLarge,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              LocaleKeys.settings_title.tr(),
              style: context.text.titleLarge,
            ),
            SizedBox(height: AppDimensions.paddingMedium),
            _Label(LocaleKeys.settings_language.tr()),
            SegmentedButton<String>(
              segments: [
                ButtonSegment(
                  value: 'en',
                  label: Text(LocaleKeys.settings_english.tr()),
                ),
                ButtonSegment(
                  value: 'bn',
                  label: Text(
                    LocaleKeys.settings_bangla.tr(),
                    style: const TextStyle(fontFamily: 'HindSiliguri'),
                  ),
                ),
              ],
              selected: {context.locale.languageCode},
              onSelectionChanged: (v) => context.setLocale(Locale(v.first)),
            ),
            SizedBox(height: AppDimensions.paddingMediumLarge),
            _Label(LocaleKeys.settings_theme.tr()),
            SegmentedButton<ThemeMode>(
              segments: [
                ButtonSegment(
                  value: ThemeMode.light,
                  icon: const Icon(Icons.light_mode_outlined, size: 18),
                  label: Text(LocaleKeys.settings_light.tr()),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  icon: const Icon(Icons.dark_mode_outlined, size: 18),
                  label: Text(LocaleKeys.settings_dark.tr()),
                ),
              ],
              showSelectedIcon: false,
              selected: {_mode},
              onSelectionChanged: (v) {
                setState(() => _mode = v.first);
                widget.onThemeModeChanged(v.first);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: context.text.labelSmall?.copyWith(
          fontSize: 12.5,
          letterSpacing: 0.6,
          color: context.colors.onSurfaceVariant,
        ),
      ),
    );
  }
}
