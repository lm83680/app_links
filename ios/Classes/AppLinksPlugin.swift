import Flutter
import UIKit

/// iOS 端 App Links 单例。
public final class AppLinksPlugin: NSObject, FlutterPlugin {
  private static let shared = AppLinksPlugin()
  private static let messagesChannelName = "com.llfbandit.app_links/messages"

  private var methodChannel: FlutterMethodChannel?
  private var initialLink: String?
  private var latestLink: String?

  public static func register(with registrar: FlutterPluginRegistrar) {
    #if DEBUG
      // 调试模式下规避部分 Flutter 工具链传入空 registrar messenger 的问题。
      let messenger = (registrar as? NSObject)?.value(forKey: "messenger")
      if messenger == nil {
        print("Flutter application in debug mode can only be launched from Flutter tooling.")
        return
      }
    #endif

    let channel = FlutterMethodChannel(name: messagesChannelName, binaryMessenger: registrar.messenger())
    let instance = AppLinksPlugin.shared
    instance.methodChannel = channel

    registrar.addMethodCallDelegate(instance, channel: channel)
    registrar.addApplicationDelegate(instance)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getInitialLink":
      result(initialLink)
    case "getLatestLink":
      result(latestLink)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  public func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [AnyHashable: Any] = [:]
  ) -> Bool {
    if let url = getLink(launchOptions: launchOptions) {
      handleLink(url: url, shouldNotify: false)
    }
    return false
  }

  public func application(
    _ application: UIApplication,
    continue userActivity: NSUserActivity,
    restorationHandler: @escaping ([Any]) -> Void
  ) -> Bool {
    guard let url = userActivity.webpageURL else {
      return false
    }

    handleLink(url: url, shouldNotify: true)
    return false
  }

  public func application(
    _ application: UIApplication,
    open url: URL,
    options: [UIApplication.OpenURLOptionsKey: Any] = [:]
  ) -> Bool {
    handleLink(url: url, shouldNotify: true)
    return false
  }

  private func handleLink(url: URL, shouldNotify: Bool) {
    let link = url.absoluteString

    if initialLink == nil {
      initialLink = link
    }
    latestLink = link

    if shouldNotify {
      methodChannel?.invokeMethod("onLink", arguments: link)
    }
  }

  private func getLink(launchOptions: [AnyHashable: Any]?) -> URL? {
    guard let options = launchOptions else {
      return nil
    }

    if let url = options[UIApplication.LaunchOptionsKey.url] as? URL {
      return url
    }

    if let activityDictionary = options[UIApplication.LaunchOptionsKey.userActivityDictionary] as? [AnyHashable: Any] {
      for key in activityDictionary.keys {
        if let userActivity = activityDictionary[key] as? NSUserActivity,
          let url = userActivity.webpageURL
        {
          return url
        }
      }
    }

    return nil
  }
}
