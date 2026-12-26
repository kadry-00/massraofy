import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../app/app_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/custom_expense_category.dart';
import '../../domain/entities/income_source_type.dart';
import '../../domain/entities/transaction_category_type.dart';
import '../../domain/entities/transaction_classification.dart';
import '../cubit/add_transaction_cubit.dart';
import '../cubit/add_transaction_state.dart';
import '../cubit/expense_category_cubit.dart';
import '../cubit/expense_category_state.dart';
import '../widgets/add_transaction_top_bar.dart';
import '../widgets/custom_category_management_sheet.dart';
import '../widgets/transaction_amount_card.dart';
import '../widgets/transaction_category_grid.dart';
import '../widgets/transaction_suggestions_row.dart';

/// Add Transaction screen matching Figma `22:368` (Light) & `22:1182` (Dark).
class AddTransactionPage extends StatelessWidget {
  const AddTransactionPage({super.key, this.initialIsExpense = true});

  final bool initialIsExpense;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AddTransactionCubit>(
          create: (_) =>
              AddTransactionCubit(initialIsExpense: initialIsExpense),
        ),
        BlocProvider<ExpenseCategoryCubit>.value(
          value: sl<ExpenseCategoryCubit>(),
        ),
      ],
      child: const _AddTransactionView(),
    );
  }
}

class _AddTransactionView extends StatefulWidget {
  const _AddTransactionView();

  @override
  State<_AddTransactionView> createState() => _AddTransactionViewState();
}

class _AddTransactionViewState extends State<_AddTransactionView> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _dateController = TextEditingController();
  final _notesController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _customCategoryController = TextEditingController();
  final _customIncomeSourceController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    _dateController.dispose();
    _notesController.dispose();
    _descriptionController.dispose();
    _customCategoryController.dispose();
    _customIncomeSourceController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(BuildContext context, DateTime current) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null && context.mounted) {
      context.read<AddTransactionCubit>().selectDate(picked);
    }
  }

  void _onSave(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final cubit = context.read<AddTransactionCubit>();
    final amount = double.parse(_amountController.text.trim());
    final state = cubit.state;
    ExpenseClassification? expenseCategory;
    if (state.isExpense) {
      expenseCategory = state.selectedExpenseCategory;
      if (expenseCategory is CustomExpenseCategory) {
        final selectedId = expenseCategory.id;
        CustomExpenseCategory? currentCategory;
        for (final category
            in context.read<ExpenseCategoryCubit>().state.customCategories) {
          if (category.id == selectedId) {
            currentCategory = category;
            break;
          }
        }
        if (currentCategory == null) {
          context.showSnack(context.l10n.customCategoryNotFound);
          return;
        }
        expenseCategory = currentCategory;
      }
    }

    cubit.markSaved(
      amount: amount,
      description: state.isExpense ? _descriptionController.text : null,
      notes: _notesController.text,
      expenseCategory: expenseCategory,
    );
    context.showSnack(
      cubit.state.isExpense
          ? context.l10n.expenseSaved
          : context.l10n.incomeSaved,
    );
    Navigator.of(context).maybePop();
  }

  void _addCustomCategory(BuildContext context) {
    final l10n = context.l10n;
    final categoryCubit = context.read<ExpenseCategoryCubit>();
    final result = categoryCubit.addCategory(_customCategoryController.text);
    switch (result.status) {
      case CategoryMutationStatus.success:
        final category = result.category!;
        context.read<AddTransactionCubit>().selectExpenseCategory(category);
        _customCategoryController.clear();
        context.showSnack(l10n.customCategoryAdded);
      case CategoryMutationStatus.emptyName:
        context.showSnack(l10n.customCategoryNameRequired);
      case CategoryMutationStatus.duplicateName:
        context.showSnack(l10n.customCategoryAlreadyExists);
      case CategoryMutationStatus.notFound:
        context.showSnack(l10n.customCategoryNotFound);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<AddTransactionCubit, AddTransactionState>(
      builder: (context, state) {
        final locale = Localizations.localeOf(context).languageCode;
        _dateController.text = DateFormat.yMMMd(locale)
            .format(state.selectedDate);

        return Scaffold(
          body: SafeArea(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppConstants.pagePadding,
                  AppConstants.spaceMd,
                  AppConstants.pagePadding,
                  AppConstants.space2xl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AddTransactionTopBar(isExpense: state.isExpense),
                    const SizedBox(height: AppConstants.spaceLg),
                    TransactionAmountCard(
                      controller: _amountController,
                      label: state.isExpense
                          ? l10n.expenseAmountQuestion
                          : l10n.incomeAmountQuestion,
                      validator: (value) {
                        final parsed = double.tryParse((value ?? '').trim());
                        if (parsed == null || parsed <= 0) {
                          return l10n.invalidAmount;
                        }
                        return null;
                      },
                    ),
                    if (state.isExpense) ...[
                      const SizedBox(height: AppConstants.spaceLg),
                      TransactionSuggestionsRow(
                        suggestions: const [],
                        onSelect: (chip) {
                          _descriptionController.text = chip.title;
                          _amountController.text = chip.amount.toStringAsFixed(
                            2,
                          );
                        },
                        onViewAll: () =>
                            Navigator.of(context)
                                .pushNamed(AppRouter.suggestions),
                      ),
                    ],
                    const SizedBox(height: AppConstants.spaceLg),
                    if (state.isExpense)
                      BlocBuilder<ExpenseCategoryCubit, ExpenseCategoryState>(
                        builder: (context, categoryState) {
                          final selectedIsOther =
                              state.selectedExpenseCategory ==
                              TransactionCategoryType.other;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TransactionCategoryGrid(
                                selectedCategory: state.selectedExpenseCategory,
                                customCategories:
                                    categoryState.customCategories,
                                onSelect: context
                                    .read<AddTransactionCubit>()
                                    .selectExpenseCategory,
                                onManageCategories: () =>
                                    CustomCategoryManagementSheet.show(context),
                              ),
                              if (selectedIsOther) ...[
                                const SizedBox(height: AppConstants.spaceMd),
                                AppTextField(
                                  controller: _customCategoryController,
                                  label: l10n.customCategoryQuestion,
                                  hint: l10n.customCategoryHint,
                                  textInputAction: TextInputAction.done,
                                  validator: (value) {
                                    if ((value ?? '').trim().isEmpty) {
                                      return l10n.customCategoryNameRequired;
                                    }
                                    return l10n.customCategoryMustBeAdded;
                                  },
                                ),
                                const SizedBox(height: AppConstants.spaceSm),
                                Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: AppButton(
                                    label: l10n.addCustomCategory,
                                    isFullWidth: false,
                                    onPressed: () =>
                                        _addCustomCategory(context),
                                  ),
                                ),
                              ] else ...[
                                const SizedBox(height: AppConstants.spaceMd),
                                AppTextField(
                                  controller: _descriptionController,
                                  label: l10n.expenseDescriptionQuestion,
                                  hint: l10n.expenseDescriptionHint,
                                  maxLines: 2,
                                  textInputAction: TextInputAction.next,
                                  validator: (value) {
                                    if ((value ?? '').trim().isEmpty) {
                                      return l10n.expenseDescriptionRequired;
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ],
                          );
                        },
                      )
                    else
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IncomeSourceGrid(
                            selectedSource: state.selectedIncomeSource,
                            onSelect: context
                                .read<AddTransactionCubit>()
                                .selectIncomeSource,
                          ),
                          if (state.selectedIncomeSource ==
                              IncomeSourceType.other) ...[
                            const SizedBox(height: AppConstants.spaceMd),
                            AppTextField(
                              controller: _customIncomeSourceController,
                              label: l10n.customIncomeSourceQuestion,
                              hint: l10n.customIncomeSourceHint,
                              textInputAction: TextInputAction.next,
                              onChanged: context
                                  .read<AddTransactionCubit>()
                                  .updateCustomIncomeSourceName,
                              validator: (value) {
                                if ((value ?? '').trim().isEmpty) {
                                  return l10n.customIncomeSourceRequired;
                                }
                                return null;
                              },
                            ),
                          ],
                        ],
                      ),
                    const SizedBox(height: AppConstants.spaceLg),
                    AppTextField(
                      controller: _dateController,
                      label: l10n.date,
                      readOnly: true,
                      onTap: () => _pickDate(context, state.selectedDate),
                    ),
                    const SizedBox(height: AppConstants.spaceLg),
                    AppTextField(
                      controller: _notesController,
                      label: l10n.notesOptional,
                      hint: l10n.notesHint,
                      maxLines: 2,
                      textInputAction: TextInputAction.done,
                    ),
                    const SizedBox(height: AppConstants.space2xl),
                    AppButton(
                      label: state.isExpense
                          ? l10n.saveExpense
                          : l10n.saveIncome,
                      onPressed: () => _onSave(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
