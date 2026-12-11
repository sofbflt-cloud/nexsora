import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nexora/main.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));
  testWidgets('shows Nexora home', (tester) async {
    await tester.pumpWidget(const NexoraApp());
    await tester.pumpAndSettle();
    expect(find.text('NEXORA'), findsOneWidget);
    expect(find.text('مساحة عملك، في مكان واحد'), findsOneWidget);
  });
}
