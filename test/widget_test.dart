import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/responsive/adaptive_scaffold.dart';
import 'package:dorm_app/core/responsive/breakpoints.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Breakpoints', () {
    test('mobile below 600, tablet from 600', () {
      expect(Breakpoints.of(599), ScreenType.mobile);
      expect(Breakpoints.of(600), ScreenType.tablet);
      expect(Breakpoints.of(1200), ScreenType.tablet);
    });
  });

  group('AdaptiveScaffold', () {
    Future<void> pumpAt(WidgetTester tester, Size size, {Widget? detail}) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      return tester.pumpWidget(MaterialApp(
        locale: const Locale('th'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: AdaptiveScaffold(
          master: const Text('master'),
          detail: detail,
        ),
      ));
    }

    testWidgets('mobile shows master only', (tester) async {
      await pumpAt(tester, const Size(400, 800), detail: const Text('detail'));
      expect(find.text('master'), findsOneWidget);
      expect(find.text('detail'), findsNothing);
    });

    testWidgets('tablet shows master and detail side by side', (tester) async {
      await pumpAt(tester, const Size(1000, 800), detail: const Text('detail'));
      expect(find.text('master'), findsOneWidget);
      expect(find.text('detail'), findsOneWidget);
    });

    testWidgets('tablet without selection shows placeholder', (tester) async {
      await pumpAt(tester, const Size(1000, 800));
      expect(find.text('เลือกรายการทางซ้ายเพื่อดูรายละเอียด'), findsOneWidget);
    });
  });
}
