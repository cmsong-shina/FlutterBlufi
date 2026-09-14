import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:blufi_plugin_example/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('shows provisioning controls', (tester) async {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
        const MethodChannel('blufi_plugin'), (call) async => 'iOS 26');
    messenger.setMockMethodCallHandler(
        const MethodChannel('blufi_plugin/state'), (call) async => null);
    await tester.pumpWidget(MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Plugin example app'), findsOneWidget);
    expect(find.text('Scan'), findsOneWidget);
    expect(find.text('Config Provision'), findsOneWidget);
  });
}
