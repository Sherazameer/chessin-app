import 'package:flutter_test/flutter_test.dart';
import 'package:chess_app/main.dart';

void main() {
  testWidgets('Login page renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome back you\'ve been missed!'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Not a member?'), findsOneWidget);
    expect(find.text('Register now'), findsOneWidget);
  });

  testWidgets('Empty login shows validation error', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Sign In'));
    await tester.pump();

    expect(find.text('Please enter username and password'), findsOneWidget);
  });
}