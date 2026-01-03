import 'package:flutter_test/flutter_test.dart';
import 'package:elearning/main.dart';

void main() {
  testWidgets('Splash screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const LearnerApp());

    // Verify that the splash screen text appears.
    expect(find.text('Learner App'), findsOneWidget);
  });
}
