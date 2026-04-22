import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'app_links_method_channel.dart';

abstract class AppLinksPlatform extends PlatformInterface {
  AppLinksPlatform() : super(token: _token);

  static final Object _token = Object();

  static AppLinksPlatform _instance = MethodChannelAppLinks();

  static AppLinksPlatform get instance => _instance;

  static set instance(AppLinksPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<Uri?> getInitialLink() async {
    final String? link = await getInitialLinkString();
    return link == null ? null : Uri.parse(link);
  }

  Future<String?> getInitialLinkString() {
    throw UnimplementedError('getInitialLinkString() has not been implemented.');
  }

  Future<Uri?> getLatestLink() async {
    final String? link = await getLatestLinkString();
    return link == null ? null : Uri.parse(link);
  }

  Future<String?> getLatestLinkString() {
    throw UnimplementedError('getLatestLinkString() has not been implemented.');
  }

  Stream<String> get stringLinkStream {
    throw UnimplementedError('stringLinkStream has not been implemented.');
  }

  Stream<Uri> get uriLinkStream => stringLinkStream.map(Uri.parse);
}
