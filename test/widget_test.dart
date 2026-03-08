import 'package:flutter_test/flutter_test.dart';
import 'package:bodydrop/app.dart';

void main() {
  testWidgets('App loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const BusinessDashboardApp());
    expect(find.text('Dashboard'), findsOneWidget);
  });
}