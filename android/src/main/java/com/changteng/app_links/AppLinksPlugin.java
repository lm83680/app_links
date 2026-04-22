package com.changteng.app_links;

import static android.content.Intent.ACTION_SEND;
import static android.content.Intent.ACTION_SENDTO;
import static android.content.Intent.ACTION_SEND_MULTIPLE;

import android.content.Intent;

import androidx.annotation.NonNull;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;
import io.flutter.plugin.common.PluginRegistry.NewIntentListener;

/** Android 端 App Links 插件实现。 */
public class AppLinksPlugin implements FlutterPlugin, MethodCallHandler, ActivityAware, NewIntentListener {
  private static final String MESSAGES_CHANNEL = "com.llfbandit.app_links/messages";

  private MethodChannel methodChannel;
  private ActivityPluginBinding activityBinding;
  private String initialLink;
  private String latestLink;

  @Override
  public void onAttachedToEngine(@NonNull FlutterPluginBinding flutterPluginBinding) {
    methodChannel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), MESSAGES_CHANNEL);
    methodChannel.setMethodCallHandler(this);
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    methodChannel.setMethodCallHandler(null);
    methodChannel = null;
  }

  @Override
  public void onAttachedToActivity(@NonNull ActivityPluginBinding binding) {
    activityBinding = binding;
    binding.addOnNewIntentListener(this);
    handleIntent(binding.getActivity().getIntent(), false);
  }

  @Override
  public void onReattachedToActivityForConfigChanges(@NonNull ActivityPluginBinding binding) {
    activityBinding = binding;
    binding.addOnNewIntentListener(this);
  }

  @Override
  public void onDetachedFromActivityForConfigChanges() {
    onDetachedFromActivity();
  }

  @Override
  public void onDetachedFromActivity() {
    if (activityBinding != null) {
      activityBinding.removeOnNewIntentListener(this);
    }
    activityBinding = null;
  }

  @Override
  public boolean onNewIntent(@NonNull Intent intent) {
    return handleIntent(intent, true);
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
    switch (call.method) {
      case "getInitialLink":
        result.success(initialLink);
        break;
      case "getLatestLink":
        result.success(latestLink);
        break;
      default:
        result.notImplemented();
        break;
    }
  }

  private boolean handleIntent(Intent intent, boolean shouldNotify) {
    if (intent == null || isHistoryIntent(intent)) {
      return false;
    }

    String link = getUrl(intent);
    if (link == null) {
      return false;
    }

    if (initialLink == null) {
      initialLink = link;
    }
    latestLink = link;

    if (shouldNotify && methodChannel != null) {
      methodChannel.invokeMethod("onLink", link);
    }

    return true;
  }

  private boolean isHistoryIntent(Intent intent) {
    int flag = Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY;
    return (intent.getFlags() & flag) == flag;
  }

  private String getUrl(Intent intent) {
    String action = intent.getAction();
    if (ACTION_SEND.equals(action) || ACTION_SEND_MULTIPLE.equals(action) || ACTION_SENDTO.equals(action)) {
      return null;
    }

    return intent.getDataString();
  }
}
