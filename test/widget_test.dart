import 'package:flutter_test/flutter_test.dart';
import 'package:labprep_app/main.dart';

void main() {
  testWidgets('LabPrep test', (WidgetTester tester) async {
    await tester.pumpWidget(const LabPrep());

    expect(find.text('Dilution Calculator'), findsOneWidget);
  });
}