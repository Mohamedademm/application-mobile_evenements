import 'package:event_admin_app/shared/widgets/badges/status_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('StatusBadge renders its label', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: StatusBadge(label: 'En cours', color: Colors.green),
        ),
      ),
    );

    expect(find.text('En cours'), findsOneWidget);
  });
}
