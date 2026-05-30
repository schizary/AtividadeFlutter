import 'package:bank2/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Dashboard exibe título', (WidgetTester tester) async {
    await tester.pumpWidget(const BankApp());

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Contatos'), findsOneWidget);
    expect(find.text('Transferências'), findsOneWidget);
  });
}
