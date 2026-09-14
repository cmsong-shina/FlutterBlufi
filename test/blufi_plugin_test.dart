import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:blufi_plugin/blufi_plugin.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const channel = MethodChannel('blufi_plugin');
  final calls = <MethodCall>[];

  setUp(() {
    calls.clear();
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return call.method == 'getPlatformVersion' ? 'iOS 26' : true;
    });
    messenger.setMockMethodCallHandler(
        const MethodChannel('blufi_plugin/state'), (call) async => null);
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(channel, null);
  });

  test('platform version keeps the existing channel contract', () async {
    expect(await BlufiPlugin.instance.platformVersion, 'iOS 26');
    expect(calls.single.method, 'getPlatformVersion');
  });

  test('provisioning forwards Wi-Fi credentials', () async {
    await BlufiPlugin.instance
        .configProvision(username: 'test-ssid', password: 'test-password');
    expect(calls.single.method, 'configProvision');
    expect(calls.single.arguments,
        {'username': 'test-ssid', 'password': 'test-password'});
  });
}
