import 'dart:async';

import 'app_links_platform_interface.dart';

/// App Links 入口类。
///
/// 请尽早创建实例，以便冷启动时的初始链接可被原生侧记录并查询。
class AppLinks {
  static final AppLinks _instance = AppLinks._();

  factory AppLinks() => _instance;

  AppLinks._();

  StreamController<String>? _stringStreamController;
  StreamController<Uri>? _uriStreamController;

  Future<Uri?> getInitialLink() => AppLinksPlatform.instance.getInitialLink();

  Future<String?> getInitialLinkString() => AppLinksPlatform.instance.getInitialLinkString();

  Future<Uri?> getLatestLink() => AppLinksPlatform.instance.getLatestLink();

  Future<String?> getLatestLinkString() => AppLinksPlatform.instance.getLatestLinkString();

  Stream<String> get stringLinkStream {
    if (_stringStreamController == null) {
      _stringStreamController = StreamController<String>.broadcast();
      _initController<String>(
        _stringStreamController!,
        AppLinksPlatform.instance.stringLinkStream,
        onCancel: () => _stringStreamController = null,
      );
    }

    return _stringStreamController!.stream;
  }

  Stream<Uri> get uriLinkStream {
    if (_uriStreamController == null) {
      _uriStreamController = StreamController<Uri>.broadcast();
      _initController<Uri>(
        _uriStreamController!,
        AppLinksPlatform.instance.uriLinkStream,
        onCancel: () => _uriStreamController = null,
      );
    }

    return _uriStreamController!.stream;
  }

  void _initController<T>(
    StreamController<T> controller,
    Stream<T> stream, {
    required void Function() onCancel,
  }) {
    final StreamSubscription<T> subscription = stream.listen(
      controller.add,
      onError: controller.addError,
    );

    controller.onCancel = () async {
      await subscription.cancel();
      await controller.close();
      onCancel();
    };
  }
}
