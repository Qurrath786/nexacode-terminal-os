import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nexacode/widgets/language_picker.dart';
import 'package:nexacode/services/language_service.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await LanguageService.load('en');
  });

  testWidgets('LanguagePicker shows and switches language', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: LanguagePicker())),
    );

    // Verify dropdown exists
    expect(find.byType(DropdownButton<String>), findsOneWidget);

    // Tap to open dropdown
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();

    // Verify Hindi option is present
    expect(find.text('हिन्दी'), findsOneWidget);

    // Select 