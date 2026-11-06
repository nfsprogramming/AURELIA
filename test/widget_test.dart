import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:aurelia/app_state.dart';
import 'package:aurelia/main.dart';

void main() {
  testWidgets('AureliaApp launches and renders welcome screen',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final state = AppState();
    await state.load();

    await tester.pumpWidget(AureliaApp(state: state));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Slow coffee,'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
  });
}
