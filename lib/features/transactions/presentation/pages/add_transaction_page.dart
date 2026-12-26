import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../app/app_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../cubit/add_transaction_cubit.dart';
import '../cubit/add_transaction_state.dart';
import '../widgets/add_transaction_top_bar.dart';
import '../widgets/transaction_amount_card.dart';
import '../widgets/transaction_category_grid.dart';
import '../widgets/transaction_suggestions_row.dart';
import '../widgets/transaction_type_toggle.dart';

/// Add Transaction screen matching Figma `22:368` (Light) & `22:1182` (Dark).
class AddTransactionPage extends StatelessWidget {
  const AddTransactionPage({
    super.key,
    this.initialIsExpense = true,
  });

  final bool initialIsExpense;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AddTransactionCubit>(
      create: (_) => AddTransactionCubit(initialIsExpense: initialIsExpense),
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
  final _titleController = TextEditingController();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    _titleController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _notesController.dispose();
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

  Future<void> _pickTime(BuildContext context, TimeOfDay current) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: current,
    );
    if (picked != null && context.mounted) {
      context.read<AddTransactionCubit>().selectTime(picked);
    }
  }

  void _onSave(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AddTransactionCubit>().markSaved();
    context.showSnack(context.l10n.transactionSaved);
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<AddTransactionCubit, AddTransactionState>(
      builder: (context, state) {
        _dateController.text =
            DateFormat('MM/dd/yyyy').format(state.selectedDate);
        _timeController.text = state.selectedTime.format(context);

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
                    const AddTransactionTopBar(),
                    const SizedBox(height: AppConstants.spaceLg),
                    TransactionTypeToggle(
                      isExpense: state.isExpense,
                      onChanged: (isExpense) => context
                          .read<AddTransactionCubit>()
                          .setTransactionType(isExpense: isExpense),
                    ),
                    const SizedBox(height: AppConstants.spaceLg),
                    TransactionAmountCard(
                      controller: _amountController,
                      validator: (value) {
                        final parsed = double.tryParse((value ?? '').trim());
                        if (parsed == null || parsed <= 0) {
                          return l10n.invalidAmount;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppConstants.spaceLg),
                    TransactionSuggestionsRow(
                      suggestions: const [],
                      onSelect: (chip) {
                        _titleController.text = chip.title;
                        _amountController.text = chip.amount.toStringAsFixed(2);
                      },
                      onViewAll: () => Navigator.of(context)
                          .pushNamed(AppRouter.suggestions),
                    ),
                    const SizedBox(height: AppConstants.spaceLg),
                    TransactionCategoryGrid(
                      selectedCategory: state.selectedCategory,
                      onSelect:
                          context.read<AddTransactionCubit>().selectCategory,
                    ),
                    const SizedBox(height: AppConstants.spaceLg),
                    AppTextField(
                      controller: _titleController,
                      label: l10n.itemName,
                      hint: l10n.itemNameHint,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if ((value ?? '').trim().isEmpty) {
                          return l10n.itemNameRequired;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppConstants.spaceLg),
                    Row(
                      children: [
                        Expanded(
                          child: AppTextField(
                            controller: _dateController,
                            label: l10n.date,
                            readOnly: true,
                            onTap: () => _pickDate(context, state.selectedDate),
                          ),
                        ),
                        const SizedBox(width: AppConstants.spaceMd),
                        Expanded(
                          child: AppTextField(
                            controller: _timeController,
                            label: l10n.time,
                            readOnly: true,
                            onTap: () => _pickTime(context, state.selectedTime),
                          ),
                        ),
                      ],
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
                      label: l10n.saveTransaction,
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
