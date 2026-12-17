import 'package:dorm_app/core/l10n/dorm_labels.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/dormitory/presentation/views/dorm_detail_page.dart';
import 'package:flutter/material.dart';

void openDormDetail(BuildContext context, String dormId) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => DormallDetailScreen(dormId: dormId)),
  );
}

class DormGrid extends StatelessWidget {
  const DormGrid({super.key, required this.dorms});

  /// Each entry is a (document id, data) pair.
  final List<MapEntry<String, Map<String, dynamic>>> dorms;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.65,
      ),
      itemCount: dorms.length,
      itemBuilder: (context, index) =>
          DormCard(dormId: dorms[index].key, dorm: dorms[index].value),
    );
  }
}

class DormCard extends StatelessWidget {
  const DormCard({super.key, required this.dormId, required this.dorm});

  final String dormId;
  final Map<String, dynamic> dorm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final images = List<String>.from(dorm['imageUrl'] ?? const []);

    return InkWell(
      onTap: () => openDormDetail(context, dormId),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 9,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(10)),
              child: SizedBox(
                height: 111,
                width: double.infinity,
                child: images.isEmpty
                    ? const ColoredBox(
                        color: Colors.black12,
                        child: Icon(Icons.image_not_supported))
                    : Image.network(images.first, fit: BoxFit.cover),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget.buildText(
                        text: l10n.dormTitle(dorm), fontSize: 16),
                    const SizedBox(height: 5),
                    TextWidget.buildText(
                        text: l10n.labelValue(l10n.labelAvailableRooms,
                            l10n.unitRooms(dorm['availableRooms'] ?? 0))),
                    const SizedBox(height: 5),
                    TextWidget.buildText(
                        text: l10n.labelValue(l10n.labelTotalRooms,
                            l10n.unitRooms(dorm['totalRooms'] ?? 0))),
                    const SizedBox(height: 5),
                    TextWidget.buildText(
                        text: l10n.labelValue(l10n.labelPrice,
                            l10n.unitBaht(context.formatNumber(dorm['price']))),
                        color: ColorsApp.red),
                    const SizedBox(height: 5),
                    TextWidget.buildText(text: l10n.ratingText(dorm['rating'])),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
