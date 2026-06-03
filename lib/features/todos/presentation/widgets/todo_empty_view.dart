import 'package:flutter/material.dart';

import '../../../../app/localization/l10n_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_text.dart';

class TodoEmptyView extends StatelessWidget {
  const TodoEmptyView({super.key, this.icon});

  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final emptyIcon = icon;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (emptyIcon != null) ...[
            Icon(
              emptyIcon,
              size: AppSpacing.xxl,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          AppText.body(context.l10n.emptyTodos),
        ],
      ),
    );
  }
}
