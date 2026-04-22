import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:app_links/app_links_method_channel.dart';
import 'package:app_links/app_links_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockAppLinksPlatform with MockPlatformInterfaceMixin implements AppLinksPlatform {
  final StreamController<String> controller = StreamController<String>.broadcast();

  @override
  Future<Uri?> getInitialLink() async => Uri.parse('scheme://initial');

  @override
  Future<String?> getInitialLinkString() async => 'scheme://initial';

  @override
  Future<Uri?> getLatestLink() async => Uri.parse('scheme://latest');

  @override
  Future<String?> getLatestLinkString() async => 'scheme://latest';

  @override
  Stream<String> get stringLinkStream => controller.stream;

  @override
  Stream<Uri> get uriLinkStream => stringLinkStream.map(Uri.parse);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final AppLinksPlatform initialPlatform = AppLinksPlatform.instance;

  tearDown(() {
    AppLinksPlatform.instance = initialPlatform;
  });

  test('$MethodChannelAppLinks is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelAppLinks>());
  });

  test('getInitialLinkString and getLatestLinkString delegate to platform', () async {
    final MockAppLinksPlatform fakePlatform = MockAppLinksPlatform();
    AppLinksPlatform.instance = fakePlatform;

    final AppLinks appLinks = AppLinks();

    expect(await appLinks.getInitialLinkString(), 'scheme://initial');
    expect(await appLinks.getLatestLinkString(), 'scheme://latest');
    await fakePlatform.controller.close();
  });

  test('uriLinkStream parses string links from platform stream', () async {
    final MockAppLinksPlatform fakePlatform = MockAppLinksPlatform();
    AppLinksPlatform.instance = fakePlatform;

    final AppLinks appLinks = AppLinks();
    final Future<Uri> nextLink = appLinks.uriLinkStream.first;

    fakePlatform.controller.add('scheme://host/path');

    expect(await nextLink, Uri.parse('scheme://host/path'));
    await fakePlatform.controller.close();
  });
}
