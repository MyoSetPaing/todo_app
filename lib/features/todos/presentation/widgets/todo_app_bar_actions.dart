import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/core/theme/app_spacing.dart';

import '../../../../app/localization/l10n_extensions.dart';
import '../../../../app/localization/locale_cubit.dart';
import '../../../../app/theme/app_theme_mode.dart';
import '../../../../app/theme/theme_cubit.dart';
import '../../../../core/widgets/app_text.dart';

class TodoAppBarActions extends StatelessWidget {
  const TodoAppBarActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        BlocBuilder<ThemeCubit, AppThemeMode>(
          builder: (context, themeMode) {
            return PopupMenuButton<AppThemeMode>(
              icon: Icon(_themeIcon(themeMode)),
              tooltip: context.l10n.theme,
              initialValue: themeMode,
              onSelected: (selectedThemeMode) {
                context.read<ThemeCubit>().setThemeMode(selectedThemeMode);
              },
              itemBuilder: (context) {
                return [
                  PopupMenuItem<AppThemeMode>(
                    value: AppThemeMode.system,
                    child: _SelectedMenuItem(
                      label: context.l10n.systemTheme,
                      isSelected: themeMode == AppThemeMode.system,
                    ),
                  ),
                  PopupMenuItem<AppThemeMode>(
                    value: AppThemeMode.light,
                    child: _SelectedMenuItem(
                      label: context.l10n.lightTheme,
                      isSelected: themeMode == AppThemeMode.light,
                    ),
                  ),
                  PopupMenuItem<AppThemeMode>(
                    value: AppThemeMode.dark,
                    child: _SelectedMenuItem(
                      label: context.l10n.darkTheme,
                      isSelected: themeMode == AppThemeMode.dark,
                    ),
                  ),
                ];
              },
            );
          },
        ),
        BlocBuilder<LocaleCubit, Locale>(
          builder: (context, locale) {
            return PopupMenuButton<Locale>(
              tooltip: context.l10n.language,
              initialValue: locale,
              onSelected: (selectedLocale) {
                context.read<LocaleCubit>().setLocale(selectedLocale);
              },
              itemBuilder: (context) {
                return [
                  PopupMenuItem<Locale>(
                    value: LocaleCubit.english,
                    child: _SelectedMenuItem(
                      label: context.l10n.english,
                      isSelected: locale.languageCode == 'en',
                    ),
                  ),
                  PopupMenuItem<Locale>(
                    value: LocaleCubit.myanmar,
                    child: _SelectedMenuItem(
                      label: context.l10n.myanmar,
                      isSelected: locale.languageCode == 'my',
                    ),
                  ),
                ];
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.language),
                    const SizedBox(width: AppSpacing.xs),
                    AppText.caption(_localeCode(locale)),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  IconData _themeIcon(AppThemeMode themeMode) {
    return switch (themeMode) {
      AppThemeMode.system => Icons.brightness_auto_outlined,
      AppThemeMode.light => Icons.light_mode_outlined,
      AppThemeMode.dark => Icons.dark_mode_outlined,
    };
  }

  String _localeCode(Locale locale) {
    return switch (locale.languageCode) {
      'my' => 'MM',
      _ => 'EN',
    };
  }
}

class _SelectedMenuItem extends StatelessWidget {
  const _SelectedMenuItem({required this.label, required this.isSelected});

  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final textStyle =
        Theme.of(context).popupMenuTheme.textStyle ??
        Theme.of(context).textTheme.bodyMedium;

    return Row(
      children: [
        SizedBox(
          width: AppSpacing.lg,
          child: isSelected ? const Icon(Icons.check, size: 18) : null,
        ),
        SizedBox(width: AppSpacing.sm),
        Text(label, style: textStyle),
      ],
    );
  }
}
