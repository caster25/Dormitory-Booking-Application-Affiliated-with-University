import 'package:carousel_slider/carousel_slider.dart';
import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/dorm_labels.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';
import 'package:dorm_app/features/dormitory/presentation/viewmodels/dorm_feed_vm.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/dorm_card.dart';
import 'package:flutter/material.dart';

class FeedsScreen extends BasePage<DormFeedViewModel> {
  const FeedsScreen({super.key});

  @override
  DormFeedViewModel createViewModel(BuildContext context) =>
      DormFeedViewModel();

  @override
  Widget buildContent(BuildContext context, DormFeedViewModel vm) {
    final l10n = context.l10n;
    final recommended = vm.recommended;
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (recommended == null)
              const Center(child: CircularProgressIndicator())
            else if (recommended.isEmpty)
              Center(child: TextWidget.buildText(text: l10n.dormNoDormitories))
            else
              _RecommendedCarousel(dorms: recommended),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              child: Row(
                children: [
                  const Icon(Icons.hotel, color: Colors.purple, size: 24),
                  const SizedBox(width: 8),
                  TextWidget.buildText(text: l10n.dormRecommended),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ViewStateBuilder(
              viewModel: vm,
              builder: (context) => DormGrid(
                dorms: [
                  for (final doc in vm.all ?? const <DormDoc>[])
                    MapEntry(doc.id, doc.data()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecommendedCarousel extends StatelessWidget {
  const _RecommendedCarousel({required this.dorms});

  final List<DormDoc> dorms;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CarouselSlider.builder(
      options: CarouselOptions(height: 350, autoPlay: true, viewportFraction: 0.8),
      itemCount: dorms.length,
      itemBuilder: (context, index, _) {
        final doc = dorms[index];
        final dorm = doc.data();
        final images = List<String>.from(dorm['imageUrl'] ?? const []);
        return GestureDetector(
          onTap: () => openDormDetail(context, doc.id),
          child: Stack(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(0, 2)),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: images.isEmpty
                      ? const SizedBox(
                          height: 350,
                          width: double.infinity,
                          child: ColoredBox(color: Colors.black12))
                      : Image.network(images.first,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: 350),
                ),
              ),
              Positioned(
                bottom: 16,
                left: 16,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  color: Colors.black.withValues(alpha: 0.6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextWidget.buildText(
                          text: l10n.dormTitle(dorm), fontSize: 18),
                      const SizedBox(height: 4),
                      TextWidget.buildText(
                          text: l10n.labelValue(l10n.labelPrice,
                              l10n.unitBaht(context.formatNumber(dorm['price']))),
                          color: ColorsApp.red),
                      const SizedBox(height: 2),
                      TextWidget.buildText(text: l10n.ratingText(dorm['rating'])),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
