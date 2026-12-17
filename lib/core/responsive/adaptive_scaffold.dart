import 'package:dorm_app/core/responsive/breakpoints.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class AdaptiveScaffold extends StatelessWidget {
  const AdaptiveScaffold({
    super.key,
    required this.master,
    this.detail,
    this.appBar,
    this.masterWidth = 360,
    this.emptyDetail = const _EmptyDetail(),
  });

  final Widget master;
  final Widget? detail;
  final PreferredSizeWidget? appBar;
  final double masterWidth;
  final Widget emptyDetail;

  static bool isSplit(BuildContext context) => Breakpoints.isTablet(context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (Breakpoints.of(constraints.maxWidth) == ScreenType.mobile) {
            return master;
          }
          return Row(
            children: [
              SizedBox(width: masterWidth, child: master),
              const VerticalDivider(width: 1),
              Expanded(child: detail ?? emptyDetail),
            ],
          );
        },
      ),
    );
  }
}

class _EmptyDetail extends StatelessWidget {
  const _EmptyDetail();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(context.l10n.selectItemHint),
    );
  }
}
