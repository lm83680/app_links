import {
  AbilityAware,
  AbilityPluginBinding,
  FlutterPlugin,
  FlutterPluginBinding,
  MethodCall,
  MethodCallHandler,
  MethodChannel,
  MethodResult,
  NewWantListener,
} from '@ohos/flutter_ohos';
import { AbilityConstant, Want } from '@kit.AbilityKit';

const MESSAGES_CHANNEL: string = 'com.llfbandit.app_links/messages';

/** OHOS 端 App Links 插件实现。 */
export default class AppLinksPlugin implements FlutterPlugin, MethodCallHandler, AbilityAware, NewWantListener {
  private methodChannel: MethodChannel | null = null;
  private abilityBinding: AbilityPluginBinding | null = null;
  private initialLink: string | null = null;
  private latestLink: string | null = null;

  getUniqueClassName(): string {
    return 'AppLinksPlugin';
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    this.methodChannel = new MethodChannel(binding.getBinaryMessenger(), MESSAGES_CHANNEL);
    this.methodChannel.setMethodCallHandler(this);
  }

  onDetachedFromEngine(binding: FlutterPluginBinding): void {
    this.methodChannel?.setMethodCallHandler(null);
    this.methodChannel = null;
  }

  onAttachedToAbility(binding: AbilityPluginBinding): void {
    this.abilityBinding = binding;
    binding.addOnNewWantListener(this);
    this.handleWant(binding.getAbility().launchWant, false);
  }

  onDetachedFromAbility(): void {
    this.abilityBinding?.removeOnNewWantListener(this);
    this.abilityBinding = null;
  }

  onNewWant(want: Want, launchParams: AbilityConstant.LaunchParam): void {
    this.handleWant(want, true);
  }

  onMethodCall(call: MethodCall, result: MethodResult): void {
    switch (call.method) {
      case 'getInitialLink':
        result.success(this.initialLink);
        break;
      case 'getLatestLink':
        result.success(this.latestLink);
        break;
      default:
        result.notImplemented();
        break;
    }
  }

  private handleWant(want: Want | undefined, shouldNotify: boolean): boolean {
    const link = this.getUrl(want);
    if (!link) {
      return false;
    }

    if (this.initialLink === null) {
      this.initialLink = link;
    }
    this.latestLink = link;

    if (shouldNotify) {
      this.methodChannel?.invokeMethod('onLink', link);
    }

    return true;
  }

  private getUrl(want: Want | undefined): string | null {
    if (want?.uri && want.uri.length > 0) {
      return want.uri;
    }
    return null;
  }
}
