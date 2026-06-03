import 'package:flutter/material.dart';

import '../../../../app/localization/l10n_extensions.dart';
import '../../../../core/responsive/responsive_values.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/todo.dart';

class TodoFormSheet extends StatefulWidget {
  const TodoFormSheet({super.key, this.todo});

  final Todo? todo;

  @override
  State<TodoFormSheet> createState() => _TodoFormSheetState();
}

class _TodoFormSheetState extends State<TodoFormSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.todo?.title);
    _descriptionController = TextEditingController(
      text: widget.todo?.description,
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pagePadding = ResponsiveValues.pagePadding(context);
    final title = widget.todo == null
        ? context.l10n.addTodo
        : context.l10n.editTodo;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          pagePadding,
          pagePadding,
          pagePadding,
          pagePadding + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.title(title),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _titleController,
                labelText: context.l10n.title,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return context.l10n.titleRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _descriptionController,
                labelText: context.l10n.description,
                maxLines: 3,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      text: context.l10n.cancel,
                      onPressed: () => Navigator.of(context).pop(),
                      variant: AppButtonVariant.secondary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: AppButton(text: context.l10n.save, onPressed: _save),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final now = DateTime.now();
    final existingTodo = widget.todo;
    final todo = Todo(
      id: existingTodo?.id ?? now.microsecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      isCompleted: existingTodo?.isCompleted ?? false,
      createdAt: existingTodo?.createdAt ?? now,
      updatedAt: now,
    );

    Navigator.of(context).pop(todo);
  }
}
