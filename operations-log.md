# Operations Log

- 2026-04-22 Codex：使用 `flutter create --template=plugin --platforms=android,ios,ohos` 创建三端插件骨架。
- 2026-04-22 Codex：参考 `https://github.com/llfbandit/app_links` 的核心生命周期处理，改造为 Android/iOS/OHOS 三端实现。
- 2026-04-22 Codex：统一使用 `com.llfbandit.app_links/messages` MethodChannel，方法包括 `getInitialLink`、`getLatestLink` 与 `onLink`。
- 2026-04-22 Codex：执行格式化、单元测试、静态分析、Android debug 构建、iOS debug 无签名构建和 OHOS debug 构建尝试。
