import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskai/main.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const AIGalleryApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
