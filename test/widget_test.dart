import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:veggiemart/main.dart';
import 'package:veggiemart/src/state/veggie_store.dart';

void main() {
  testWidgets('VeggieMart renders marketplace shell', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => VeggieStore(),
        child: const VeggieMartApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('VeggieMart'), findsWidgets);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
