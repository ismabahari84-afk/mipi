import 'package:flutter_test/flutter_test.dart';
import 'package:mipi/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MipiApp());
    expect(find.byType(MipiApp), findsOneWidget);
  });
}
