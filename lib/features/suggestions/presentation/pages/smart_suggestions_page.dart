import 'package:flutter/material.dart';

import '../../../../app/app_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../domain/entities/suggestion_item.dart';
import '../widgets/suggestions_category_chips.dart';
import '../widgets/suggestions_item_card.dart';
import '../widgets/suggestions_right_now_card.dart';
import '../widgets/suggestions_top_bar.dart';

/// Smart Suggestions screen matching Figma `22:892` (Light) & `22:1706` (Dark).
class SmartSuggestionsPage extends StatelessWidget {
  const SmartSuggestionsPage({
    super.key,
    this.frequentCategories = const [],
    this.rightNowSuggestion,
    this.frequentItems = const [],
  });

  final List<FrequentCategoryItem> frequentCategories;
  final SuggestionItem? rightNowSuggestion;
  final List<SuggestionItem> frequentItems;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final isEmpty = frequentCategories.isEmpty &&
        rightNowSuggestion == null &&
        frequentItems.isEmpty;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.pagePadding,
            AppConstants.spaceMd,
            AppConstants.pagePadding,
            AppConstants.space2xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SuggestionsTopBar(),
              const SizedBox(height: AppConstants.spaceLg),
              Expanded(
                child: isEmpty
                    ? AppEmptyState(
                        icon: Icons.auto_awesome_outlined,
                        title: l10n.noSuggestionsYet,
                        subtitle: l10n.noSuggestionsSubtitle,
                        actionLabel: l10n.addExpense,
                        onAction: () => Navigator.of(context).pushNamed(
                          AppRouter.addTransaction,
                          arguments: {'isExpense': true},
                        ),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (frequentCategories.isNotEmpty) ...[
                              SuggestionsCategoryChips(
                                categories: frequentCategories,
                              ),
                              const SizedBox(height: AppConstants.space2xl),
                            ],
                            if (rightNowSuggestion != null) ...[
                              SuggestionsRightNowCard(
                                item: rightNowSuggestion!,
                                onQuickAdd: () =>
                                    Navigator.of(context).pushNamed(
                                  AppRouter.addTransaction,
                                  arguments: {'isExpense': true},
                                ),
                              ),
                              const SizedBox(height: AppConstants.space2xl),
                            ],
                            if (frequentItems.isNotEmpty) ...[
                              Text(
                                l10n.frequentlyPurchasedItems,
                                style: textTheme.titleLarge,
                              ),
                              const SizedBox(height: AppConstants.spaceMd),
                              for (final item in frequentItems) ...[
                                SuggestionsItemCard(
                                  item: item,
                                  onTap: () =>
                                      Navigator.of(context).pushNamed(
                                    AppRouter.addTransaction,
                                    arguments: {'isExpense': true},
                                  ),
                                ),
                                const SizedBox(height: AppConstants.spaceSm),
                              ],
                            ],
                          ],
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
