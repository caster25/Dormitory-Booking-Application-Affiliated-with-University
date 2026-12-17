import 'package:dorm_app/core/l10n/dorm_labels.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/dormitory/presentation/widgets/dorm_card.dart';
import 'package:flutter/material.dart';

/// Full-width dormitory card with a favourite toggle.
class DormListCard extends StatelessWidget {
  const DormListCard({
    super.key,
    required this.dormId,
    required this.dorm,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  final String dormId;
  final Map<String, dynamic> dorm;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final images = List<String>.from(dorm['imageUrl'] ?? const []);
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 241, 229, 255),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Card(
        margin: const EdgeInsets.all(1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
              child: SizedBox(
                height: 180,
                width: double.infinity,
                child: images.isEmpty
                    ? const Icon(Icons.image_not_supported, size: 100)
                    : PageView(
                        children: [
                          for (final url in images)
                            Image.network(
                              url,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const Icon(
                                  Icons.image_not_supported,
                                  size: 100),
                            ),
                        ],
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget.buildText(text: l10n.dormTitle(dorm), fontSize: 18),
                  const SizedBox(height: 4),
                  TextWidget.buildText(
                    text: l10n.labelValue(
                        l10n.labelPrice,
                        dorm['price'] == null
                            ? l10n.notSpecified
                            : l10n.unitBahtPerTerm(
                                context.formatNumber(dorm['price']))),
                    color: ColorsApp.red,
                  ),
                  TextWidget.buildText(text: l10n.ratingText(dorm['rating'])),
                  const SizedBox(height: 4),
                  TextWidget.buildText(
                      text: l10n.labelValue(l10n.labelAvailableRooms,
                          l10n.unitRooms(dorm['availableRooms'] ?? 0))),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        onPressed: () => openDormDetail(context, dormId),
                        child: TextWidget.buildText(text: l10n.viewDetails),
                      ),
                      IconButton(
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.pink : Colors.grey,
                        ),
                        onPressed: onToggleFavorite,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
