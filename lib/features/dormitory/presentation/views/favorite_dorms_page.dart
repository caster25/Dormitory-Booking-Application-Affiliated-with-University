import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/dormitory/presentation/viewmodels/favorite_dorms_vm.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/dorm_list_card.dart';
import 'package:flutter/material.dart';

class LikeScreen extends BasePage<FavoriteDormsViewModel> {
  const LikeScreen({super.key});

  @override
  FavoriteDormsViewModel createViewModel(BuildContext context) =>
      FavoriteDormsViewModel();

  @override
  Widget buildContent(BuildContext context, FavoriteDormsViewModel vm) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: buildAppBar(title: l10n.favoritesTitle, context: context),
      body: ViewStateBuilder(
        viewModel: vm,
        builder: (context) {
          if (vm.dorms.isEmpty) {
            return Center(
                child: TextWidget.buildText(text: l10n.favoritesEmpty));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: vm.dorms.length,
            itemBuilder: (context, index) {
              final doc = vm.dorms[index];
              return Padding(
                padding: const EdgeInsets.all(8),
                child: DormListCard(
                  dormId: doc.id,
                  dorm: doc.data(),
                  isFavorite: true,
                  onToggleFavorite: () => vm.removeFavorite(doc.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
