import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';
import 'package:dorm_app/features/dormitory/presentation/viewmodels/dorm_search_vm.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/dorm_list_card.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/filter_button.dart';
import 'package:flutter/material.dart';

class DormScreen extends BasePage<DormSearchViewModel> {
  const DormScreen({super.key});

  @override
  DormSearchViewModel createViewModel(BuildContext context) =>
      DormSearchViewModel();

  @override
  Widget buildContent(BuildContext context, DormSearchViewModel vm) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (!vm.isFiltering) _SearchBar(vm: vm),
            if (!vm.isSearching) _FilterSection(vm: vm),
            const SizedBox(height: 16),
            _Results(vm: vm),
          ],
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.vm});

  final DormSearchViewModel vm;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: ColorsApp.primary01, width: 2),
      ),
      child: TextField(
        controller: vm.searchController,
        decoration: InputDecoration(
          hintText: context.l10n.searchHint,
          border: InputBorder.none,
          prefixIcon: const Icon(Icons.search, color: ColorsApp.primary01),
          suffixIcon: vm.isSearching
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.grey),
                  onPressed: vm.clearSearch,
                )
              : null,
        ),
        onTap: vm.startSearching,
        onChanged: vm.setQuery,
      ),
    );
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection({required this.vm});

  final DormSearchViewModel vm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final sortBy = vm.sortBy;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        DropdownButton<DormSortField>(
          value: sortBy,
          hint: TextWidget.buildText(text: l10n.searchChooseFilter),
          onTap: vm.startFiltering,
          items: [
            DropdownMenuItem(
              value: DormSortField.price,
              child: Text(l10n.searchFilterByPrice),
            ),
            DropdownMenuItem(
              value: DormSortField.rating,
              child: Text(l10n.searchFilterByRating),
            ),
          ],
          onChanged: vm.setSortField,
        ),
        if (sortBy != null) ...[
          const SizedBox(height: 8),
          FilterButton(
            text: _filterText(context, sortBy, vm.sortStep),
            icon: switch (vm.sortStep) {
              SortStep.descending => Icons.arrow_downward,
              SortStep.ascending => Icons.arrow_upward,
              SortStep.none => Icons.filter_list,
            },
            onPressed: vm.cycleSortStep,
          ),
        ],
        if (vm.isFiltering)
          IconButton(
            icon: const Icon(Icons.clear, color: Colors.grey),
            onPressed: vm.clearFilter,
          ),
      ],
    );
  }

  String _filterText(BuildContext context, DormSortField field, SortStep step) {
    final l10n = context.l10n;
    final byPrice = field == DormSortField.price;
    return switch (step) {
      SortStep.descending =>
        byPrice ? l10n.searchSortPriceDesc : l10n.searchSortRatingDesc,
      SortStep.ascending =>
        byPrice ? l10n.searchSortPriceAsc : l10n.searchSortRatingAsc,
      SortStep.none =>
        byPrice ? l10n.searchFilterByPrice : l10n.searchFilterByRating,
    };
  }
}

class _Results extends StatelessWidget {
  const _Results({required this.vm});

  final DormSearchViewModel vm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ViewStateBuilder(
      viewModel: vm,
      errorBuilder: (context, _) => Center(child: Text(l10n.searchLoadError)),
      builder: (context) {
        final results = vm.results ?? const <DormDoc>[];
        if (results.isEmpty) {
          return Center(
            child: Text(
                vm.query.isEmpty ? l10n.searchEnterQuery : l10n.searchNoResults),
          );
        }
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: results.length,
          itemBuilder: (context, index) {
            final doc = results[index];
            return Padding(
              padding: const EdgeInsets.all(8),
              child: DormListCard(
                dormId: doc.id,
                dorm: doc.data(),
                isFavorite: vm.isFavorite(doc.id),
                onToggleFavorite: () => vm.toggleFavorite(doc.id),
              ),
            );
          },
        );
      },
    );
  }
}
