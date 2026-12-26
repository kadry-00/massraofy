import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../cubit/expense_category_cubit.dart';
import '../cubit/expense_category_state.dart';

class CustomCategoryManagementSheet extends StatelessWidget {
  const CustomCategoryManagementSheet({super.key, required this.cubit});

  final ExpenseCategoryCubit cubit;

  static Future<void> show(BuildContext context) {
    final cubit = context.read<ExpenseCategoryCubit>();
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: CustomCategoryManagementSheet(cubit: cubit),
      ),
    );
  }

  Future<void> _renameCategory(
    BuildContext context,
    String id,
    String currentName,
  ) async {
    final l10n = context.l10n;
    final renamed = await showDialog<bool>(
      context: context,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: _RenameCustomCategoryDialog(
          cubit: cubit,
          categoryId: id,
          currentName: currentName,
        ),
      ),
    );
    if (renamed == true && context.mounted) {
      context.showSnack(l10n.customCategoryRenamed);
    }
  }

  Future<void> _deleteCategory(BuildContext context, String id) async {
    final l10n = context.l10n;
    final confirmed = await AppDialog.showConfirmation(
      context,
      title: l10n.deleteCustomCategoryTitle,
      message: l10n.deleteCustomCategoryMessage,
      confirmLabel: l10n.delete,
      cancelLabel: l10n.cancel,
      isDestructive: true,
      icon: Icons.delete_outline_rounded,
    );
    if (!confirmed || !context.mounted) return;

    final result = cubit.deleteCategory(id);
    if (result == CategoryMutationStatus.success) {
      context.showSnack(l10n.customCategoryDeleted);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.pagePadding,
            AppConstants.spaceSm,
            AppConstants.pagePadding,
            AppConstants.spaceLg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.manageCustomCategories, style: textTheme.titleLarge),
              const SizedBox(height: AppConstants.spaceMd),
              BlocBuilder<ExpenseCategoryCubit, ExpenseCategoryState>(
                builder: (context, state) {
                  if (state.customCategories.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppConstants.spaceXl,
                      ),
                      child: Center(
                        child: Text(
                          l10n.noCustomCategories,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }

                  return Flexible(
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: state.customCategories.length,
                      separatorBuilder: (_, _) =>
                          const Divider(height: AppConstants.spaceSm),
                      itemBuilder: (context, index) {
                        final category = state.customCategories[index];
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            Icons.category_outlined,
                            color: colorScheme.primary,
                          ),
                          title: Text(category.name),
                          trailing: Wrap(
                            spacing: AppConstants.spaceXs,
                            children: [
                              IconButton(
                                tooltip: l10n.renameCategory,
                                onPressed: () => _renameCategory(
                                  context,
                                  category.id,
                                  category.name,
                                ),
                                icon: const Icon(Icons.edit_outlined),
                              ),
                              IconButton(
                                tooltip: l10n.delete,
                                onPressed: () =>
                                    _deleteCategory(context, category.id),
                                icon: Icon(
                                  Icons.delete_outline_rounded,
                                  color: colorScheme.error,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
              const SizedBox(height: AppConstants.spaceSm),
              AppButton(
                label: l10n.done,
                variant: AppButtonVariant.outlined,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RenameCustomCategoryDialog extends StatefulWidget {
  const _RenameCustomCategoryDialog({
    required this.cubit,
    required this.categoryId,
    required this.currentName,
  });

  final ExpenseCategoryCubit cubit;
  final String categoryId;
  final String currentName;

  @override
  State<_RenameCustomCategoryDialog> createState() =>
      _RenameCustomCategoryDialogState();
}

class _RenameCustomCategoryDialogState
    extends State<_RenameCustomCategoryDialog> {
  late final TextEditingController _controller;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.currentName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String? _messageFor(CategoryMutationStatus status) {
    final l10n = context.l10n;
    return switch (status) {
      CategoryMutationStatus.success => null,
      CategoryMutationStatus.emptyName => l10n.customCategoryNameRequired,
      CategoryMutationStatus.duplicateName => l10n.customCategoryAlreadyExists,
      CategoryMutationStatus.notFound => l10n.customCategoryNotFound,
    };
  }

  void _save() {
    final result = widget.cubit.renameCategory(
      widget.categoryId,
      _controller.text,
    );
    final message = _messageFor(result.status);
    if (message != null) {
      setState(() => _errorMessage = message);
      return;
    }
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;

    return AlertDialog(
      title: Text(l10n.renameCategory),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        onChanged: (_) {
          if (_errorMessage != null) setState(() => _errorMessage = null);
        },
        decoration: InputDecoration(
          labelText: l10n.customCategoryQuestion,
          hintText: l10n.customCategoryHint,
          errorText: _errorMessage,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        AppButton(isFullWidth: false, label: l10n.save, onPressed: _save),
      ],
      icon: Icon(Icons.edit_outlined, color: colorScheme.primary),
    );
  }
}
