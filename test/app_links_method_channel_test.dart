import 'package:app_links/app_links_method_channel.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final MethodChannelAppLinks platform = MethodChannelAppLinks();
  const MethodChannel channel = MethodChannel('com.llfbandit.app_links/messages');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async {
        switch (methodCall.method) {
          case 'getInitialLink':
            return 'scheme://initial';
          case 'getLatestLink':
            return 'scheme://latest';
          default:
            return null;
        }
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  test('getInitialLinkString returns native initial link', () async {
    expect(await platform.getInitialLinkString(), 'scheme://initial');
  });

  test('getLatestLinkString returns native latest link', () async {
    expect(await platform.getLatestLinkString(), 'scheme://latest');
  });
}
