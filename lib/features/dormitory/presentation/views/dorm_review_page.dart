import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/dorm_labels.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/full_screen_image.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/dormitory/presentation/viewmodels/dorm_review_vm.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DormReview extends BasePage<DormReviewViewModel> {
  const DormReview({
    super.key,
    required this.dormitory,
    required this.dormitoryId,
  });

  final Map<String, dynamic> dormitory;
  final String dormitoryId;

  @override
  DormReviewViewModel createViewModel(BuildContext context) =>
      DormReviewViewModel(dormitoryId);

  @override
  Widget buildContent(BuildContext context, DormReviewViewModel vm) {
    final l10n = context.l10n;
    final images = List<String>.from(dormitory['imageUrl'] ?? const []);
    Widget line(String label, Object? value) => TextWidget.buildText(
        text: l10n.labelValue(label, value ?? l10n.commonNoData), fontSize: 16);
    const gap = SizedBox(height: 10);
    final dateFormat =
        DateFormat.yMd(Localizations.localeOf(context).toString()).add_Hm();

    return Scaffold(
      appBar: buildAppBar(title: l10n.dormDetailTitle, context: context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget.buildText(
                        text: l10n.labelValue(
                            l10n.labelDormName, dormitory['name'] ?? ''),
                        fontSize: 18,
                        isBold: true),
                    gap,
                    line(l10n.labelAddress, dormitory['address']),
                    gap,
                    line(l10n.labelAvailableRooms, dormitory['availableRooms']),
                    gap,
                    line(l10n.labelDormType,
                        l10n.dormTypeName(dormitory['dormType'])),
                    gap,
                    line(
                        l10n.labelPrice,
                        l10n.unitBahtPerTerm(
                            context.formatNumber(dormitory['price']))),
                    gap,
                    line(l10n.labelElectricity,
                        l10n.unitBahtPerUnit(dormitory['electricityRate'] ?? '-')),
                    gap,
                    line(l10n.labelWater,
                        l10n.unitBahtPerUnit(dormitory['waterRate'] ?? '-')),
                    gap,
                    line(
                        l10n.labelDeposit,
                        l10n.unitBaht(
                            context.formatNumber(dormitory['securityDeposit']))),
                    gap,
                    line(l10n.labelEquipment, dormitory['equipment']),
                    gap,
                    line(l10n.labelResidents,
                        l10n.unitPeople(dormitory['occupants'] ?? '-')),
                    gap,
                    line(l10n.labelRules, dormitory['rule']),
                    gap,
                    line(l10n.labelTotalRooms, dormitory['totalRooms']),
                    gap,
                    TextWidget.buildText(
                        text: '${l10n.labelImages}:', fontSize: 18),
                    gap,
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: images.length,
                        itemBuilder: (context, index) => GestureDetector(
                          onTap: () => FullScreenImage.open(context,
                              imageUrl: images[index]),
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(images[index],
                                  fit: BoxFit.cover, width: 150),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget.buildText(
                        text: l10n.reviewDormRating(
                            formatRating((dormitory['rating'] as num?) ?? 0)),
                        fontSize: 18),
                    gap,
                    ViewStateBuilder(
                      viewModel: vm,
                      errorBuilder: (context, error) =>
                          Text(l10n.commonErrorWithDetail(error)),
                      builder: (context) {
                        if (vm.reviews.isEmpty) return Text(l10n.noReviewsYet);
                        return Column(
                          children: [
                            for (final review in vm.reviews)
                              Card(
                                elevation: 2,
                                margin: const EdgeInsets.only(top: 10),
                                child: ListTile(
                                  title: TextWidget.buildText(
                                    text: l10n.labelValue(
                                        l10n.labelUser,
                                        vm.nameOf(review['userId']) ??
                                            (vm.isNameLoaded(review['userId'])
                                                ? l10n.commonUnknownUser
                                                : l10n.loadingUsername)),
                                    fontSize: 16,
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TextWidget.buildText(
                                          text: l10n.labelValue(
                                              l10n.labelRating,
                                              review['rating'] ?? '-')),
                                      TextWidget.buildText(
                                          text: l10n.labelValue(
                                              l10n.labelReview,
                                              review['reviewText'] ?? '')),
                                      TextWidget.buildText(
                                          text: l10n.labelValue(
                                              l10n.labelDate,
                                              _formatDate(dateFormat,
                                                  review['timestamp']))),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateFormat format, Object? timestamp) =>
      timestamp is Timestamp ? format.format(timestamp.toDate()) : '-';
}
