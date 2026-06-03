import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';

enum AppTextVariant { title, body, caption }

class AppText extends StatelessWidget {
  const AppText(
    this.text, {
    super.key,
    this.variant = AppTextVariant.body,
    this.style,
    this.maxLines,
    this.overflow,
  });

  const AppText.title(
    this.text, {
    super.key,
    this.style,
    this.maxLines,
    this.overflow,
  }) : variant = AppTextVariant.title;

  const AppText.body(
    this.text, {
    super.key,
    this.style,
    this.maxLines,
    this.overflow,
  }) : variant = AppTextVariant.body;

  const AppText.caption(
    this.text, {
    super.key,
    this.style,
    this.maxLines,
    this.overflow,
  }) : variant = AppTextVariant.caption;

  final String text;
  final AppTextVariant variant;
  final TextStyle? style;
  final int? maxLines;
  final TextOverflow? overflow;

  TextStyle get _baseStyle {
    return switch (variant) {
      AppTextVariant.title => AppTextStyles.title,
      AppTextVariant.body => AppTextStyles.body,
      AppTextVariant.caption => AppTextStyles.caption,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final themedStyle = switch (variant) {
      AppTextVariant.title => _baseStyle.copyWith(color: colorScheme.onSurface),
      AppTextVariant.body => _baseStyle.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
      AppTextVariant.caption => _baseStyle.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
    };

    return Text(
      text,
      style: style == null ? themedStyle : themedStyle.merge(style),
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
