import 'package:flutter_test/flutter_test.dart';
import 'package:student_management_interface/main.dart'; // Ensure this matches your project name

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const StudentManagementApp(),
    ); // Changed from MyApp to StudentManagementApp
  });
}
