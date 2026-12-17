import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/full_screen_image.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/admin/domain/entities/issue.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class IssueDetailPane extends StatelessWidget {
  const IssueDetailPane({required this.issue, super.key});

  final Issue issue;

  static Route<void> route(Issue issue) => MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: buildAppBar(title: context.l10n.issueDetailsTitle, context: context),
          body: IssueDetailPane(issue: issue),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final imageUrls = issue.imageUrls;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget.buildText(text: l10n.labelValue(l10n.issueLabel, issue.title)),
          const SizedBox(height: 10),
          TextWidget.buildText(text: l10n.labelValue(l10n.issueDescription, issue.description)),
          const SizedBox(height: 10),
          TextWidget.buildText(
              text: l10n.labelValue(
                  l10n.issueSubmittedBy, '${issue.fullname} (${issue.username})')),
          const SizedBox(height: 10),
          TextWidget.buildText(text: l10n.labelValue(l10n.labelRole, issue.role)),
          const SizedBox(height: 10),
          TextWidget.buildText(text: l10n.labelValue(l10n.labelUserId, issue.userId)),
          const SizedBox(height: 10),
          TextWidget.buildText(
              text: l10n.labelValue(
                  l10n.issueSubmittedOn, context.formatDateTime(issue.submittedAt))),
          const SizedBox(height: 20),
          TextWidget.buildText(text: '${l10n.issueAttachedImages}:'),
          const SizedBox(height: 10),
          if (imageUrls.isEmpty)
            Text(l10n.issueNoImages, style: TextStyle(fontSize: 16))
          else
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: List.generate(imageUrls.length, (index) {
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ImageGalleryViewer(
                          images: imageUrls, initialIndex: index),
                    ),
                  ),
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Image.network(
                      imageUrls[index],
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: progress.expectedTotalBytes != null
                                ? progress.cumulativeBytesLoaded /
                                    progress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) =>
                          Center(child: Text(context.l10n.imageLoadFailed)),
                    ),
                  ),
                );
              }),
            ),
        ],
      ),
    );
  }
}
