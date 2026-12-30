import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobileapplicationapp/pages/login_page.dart';
import 'package:mobileapplicationapp/pages/register_page.dart';

void main() {
  testWidgets('register requires address and gender', (tester) async {
    tester.view.physicalSize = const Size(360, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: RegisterPage()));

    // Name, email, phone, address, password, confirm password.
    final values = [
      'Test User',
      'test@example.com',
      '9812345678',
      'Kathmandu',
      'secret1',
      'secret1',
    ];
    for (var i = 0; i < values.length; i++) {
      await tester.enterText(find.byType(TextFormField).at(i), values[i]);
    }
    await tester.pump();

    bool canSubmit() =>
        tester.widget<ElevatedButton>(find.byType(ElevatedButton)).enabled;

    expect(canSubmit(), isFalse);
    await tester.tap(find.byType(DropdownButtonFormField<Gender>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Female').last);
    await tester.pumpAndSettle();
    expect(canSubmit(), isTrue);

    await tester.enterText(find.byType(TextFormField).at(3), '');
    await tester.pump();
    expect(canSubmit(), isFalse);

    await tester.enterText(find.byType(TextFormField).at(3), 'Kathmandu');
    await tester.pump();
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
  });
}
