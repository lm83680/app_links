# app_links

Android、iOS、OHOS 端 App Links / Universal Links / 自定义 URL Scheme 处理插件。

本实现参考 [llfbandit/app_links](https://github.com/llfbandit/app_links)，仅保留 Android、iOS、OHOS 三端。

## 用法

尽量在应用启动早期创建 `AppLinks`，以便读取冷启动链接。

```dart
final AppLinks appLinks = AppLinks();

final Uri? initialLink = await appLinks.getInitialLink();

final sub = appLinks.uriLinkStream.listen((Uri uri) {
  // 在这里处理页面跳转。
});
```

## API

- `getInitialLink()` / `getInitialLinkString()`：返回首次启动应用的链接。
- `getLatestLink()` / `getLatestLinkString()`：返回最近一次捕获到的链接。
- `uriLinkStream` / `stringLinkStream`：监听运行期间进入应用的新链接。

## 平台配置

Android 需要在宿主应用 `AndroidManifest.xml` 中为 Activity 配置 `intent-filter`。

iOS 需要在宿主应用配置 Associated Domains 或 URL Types。

OHOS 需要在宿主应用的 `module.json5` 中配置匹配目标链接的 `skills`。

## 记录

- 日期：2026-04-22
- 执行者：Codex
