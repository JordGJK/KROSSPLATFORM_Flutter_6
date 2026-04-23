import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bazove/main.dart'; // <--- ЗАМІНИ НА НАЗВУ СВОГО ПРОЄКТУ

void main() {
  test('validates correct email format', () {
    expect(validateEmail('test@example.com'), true);
    expect(validateEmail('wrong@'), false);
  });

  test('validates password length', () {
    expect(validatePassword('123456'), true);
    expect(validatePassword('123'), false);
  });

  testWidgets('Widget test: Login process', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.enterText(find.byType(TextField).at(0), 'user@mail.com');
    await tester.enterText(find.byType(TextField).at(1), '123456');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();
    expect(find.text('Login successful!'), findsOneWidget);
  });
}
