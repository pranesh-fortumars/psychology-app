import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:clarity_mind/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Renders login screen', (WidgetTester tester) async {
    app.main();
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsOneWidget);
  });
}
