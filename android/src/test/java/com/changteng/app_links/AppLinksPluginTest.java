package com.changteng.app_links;

import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;

import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import org.junit.Test;

/** Android 原生方法调用测试。 */
public class AppLinksPluginTest {
  @Test
  public void onMethodCall_getInitialLink_returnsNullBeforeAnyIntent() {
    AppLinksPlugin plugin = new AppLinksPlugin();

    final MethodCall call = new MethodCall("getInitialLink", null);
    MethodChannel.Result mockResult = mock(MethodChannel.Result.class);
    plugin.onMethodCall(call, mockResult);

    verify(mockResult).success(null);
  }

  @Test
  public void onMethodCall_getLatestLink_returnsNullBeforeAnyIntent() {
    AppLinksPlugin plugin = new AppLinksPlugin();

    final MethodCall call = new MethodCall("getLatestLink", null);
    MethodChannel.Result mockResult = mock(MethodChannel.Result.class);
    plugin.onMethodCall(call, mockResult);

    verify(mockResult).success(null);
  }
}
