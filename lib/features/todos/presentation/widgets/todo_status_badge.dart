import 'package:flutter/material.dart';

import '../../../../app/localization/l10n_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_text.dart';

class TodoStatusBadge extends StatelessWidget {
  const TodoStatusBadge({super.key, required this.isCompleted});

  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    final colors = TodoStatusColors.resolve(context, isCompleted: isCompleted);
    final label = isCompleted ? context.l10n.completed : context.l10n.pending;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: AppRadius.small,
        border: Border.all(color: colors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        child: AppText.caption(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: colors.foreground,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class TodoStatusColors {
  const TodoStatusColors({
    required this.background,
    required this.foreground,
    required this.border,
  });

  final Color background;
  final Color foreground;
  final Color border;

  static TodoStatusColors resolve(
    BuildContext context, {
    required bool isCompleted,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (isCompleted) {
      return isDark
          ? const TodoStatusColors(
              background: AppColors.successDarkBackground,
              foreground: AppColors.successDarkForeground,
              border: AppColors.successDarkBorder,
            )
          : const TodoStatusColors(
              background: AppColors.successLightBackground,
              foreground: AppColors.successLightForeground,
              border: AppColors.successLightBorder,
            );
    }

    return isDark
        ? const TodoStatusColors(
            background: AppColors.warningDarkBackground,
            foreground: AppColors.warningDarkForeground,
            border: AppColors.warningDarkBorder,
          )
        : const TodoStatusColors(
            background: AppColors.warningLightBackground,
            foreground: AppColors.warningLightForeground,
            border: AppColors.warningLightBorder,
          );
  }
}
