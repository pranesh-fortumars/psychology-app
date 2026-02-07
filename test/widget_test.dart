
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:myapp/screens/login_screen.dart';
import 'package:myapp/services/auth_service.dart';
import 'package:myapp/widgets/custom_button.dart';

import 'widget_test.mocks.dart';

@GenerateMocks([AuthService])
void main() {
  testWidgets('Renders login screen', (WidgetTester tester) async {
    final mockAuthService = MockAuthService();

    // Build our app and trigger a frame.
    await tester.pumpWidget(MaterialApp(
      home: LoginScreen(authService: mockAuthService),
    ));

    // Verify that the login screen is rendered.
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.byType(CustomButton), findsOneWidget);
  });
}
