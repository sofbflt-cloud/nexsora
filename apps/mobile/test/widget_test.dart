import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:nexora/main.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
  });

  testWidgets('shows Nexora home', (tester) async {
    await tester.pumpWidget(const NexoraApp());
    await tester.pumpAndSettle();
    expect(find.text('NEXORA'), findsOneWidget);
    expect(find.text('مساحة عملك، في مكان واحد'), findsOneWidget);
  });
}
