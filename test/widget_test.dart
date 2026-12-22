import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shubham_portfolio/main.dart';

void main() {
  testWidgets('portfolio renders its primary content', (tester) async {
    await tester.pumpWidget(const ShubhamPortfolioApp());
    expect(find.text('Hi, I’m Shubham.'), findsOneWidget);
    expect(find.text('Selected work'), findsOneWidget);
  });

  testWidgets('compact layout exposes the navigation menu', (tester) async {
    await tester.view.setPhysicalSize(const Size(390, 844));
    await tester.view.setDevicePixelRatio(1);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const ShubhamPortfolioApp());
    expect(find.byTooltip('Navigate'), findsOneWidget);
  });
}
