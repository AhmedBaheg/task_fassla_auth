import 'package:flutter_application_1/core/di/injection.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('LoginView renders smoke test', (WidgetTester tester) async {
    configureDependencies();

    await tester.pumpWidget(const MyApp());

    expect(find.text('تسجيل الدخول'), findsWidgets);
  });
}
