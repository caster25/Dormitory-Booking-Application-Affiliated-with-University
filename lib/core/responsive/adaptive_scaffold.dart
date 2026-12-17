import 'package:dorm_app/core/responsive/breakpoints.dart';
import 'package:flutter/material.dart';

/// Layout กลางสำหรับ Master-Detail
///
/// - mobile: แสดงเฉพาะ [master] (ฝั่ง list) — ตอนเลือก item ให้ push หน้า detail เอง
///   (เช็คด้วย [AdaptiveScaffold.isSplit])
/// - tablet: แสดง [master] | [detail] คู่กัน ถ้ายังไม่ได้เลือกจะแสดง [emptyDetail]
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

  /// true เมื่อหน้าจอกว้างพอจะแสดง master และ detail พร้อมกัน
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
    return const Center(
      child: Text('เลือกรายการทางซ้ายเพื่อดูรายละเอียด'),
    );
  }
}
