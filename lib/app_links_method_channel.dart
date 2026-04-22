import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'app_links_platform_interface.dart';

class MethodChannelAppLinks extends AppLinksPlatform {
  static const String _messagesChannelName = 'com.llfbandit.app_links/messages';

  MethodChannelAppLinks() {
    methodChannel.setMethodCallHandler(_handleMethodCall);
  }

  @visibleForTesting
  final MethodChannel methodChannel = const MethodChannel(_messagesChannelName);

  final StreamController<String> _linkStreamController = StreamController<String>.broadcast();

  @override
  Future<String?> getInitialLinkString() {
    return methodChannel.invokeMethod<String>('getInitialLink');
  }

  @override
  Future<String?> getLatestLinkString() {
    return methodChannel.invokeMethod<String>('getLatestLink');
  }

  @override
  Stream<String> get stringLinkStream => _linkStreamController.stream;

  Future<void> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case 'onLink':
        final Object? arguments = call.arguments;
        if (arguments is String && arguments.isNotEmpty) {
          _linkStreamController.add(arguments);
        }
        return;
      default:
        throw PlatformException(
          code: 'Unimplemented',
          details: 'Method ${call.method} is not implemented.',
        );
    }
  }
}
