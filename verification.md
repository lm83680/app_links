# Verification

- 日期：2026-04-22
- 执行者：Codex

## 结果

- `flutter pub get`：通过。
- `dart format --line-length 160 .`：通过。
- `flutter test`：通过。
- `flutter analyze .`：通过。
- `example/flutter test`：通过。
- `example/android ./gradlew testDebugUnitTest`：通过。
- `example/flutter build apk --debug`：通过。
- `example/flutter build ios --debug --no-codesign`：通过。
- `example/flutter build hap --debug`：未完成，原因是本机 OHOS 调试签名未配置；构建已进入 Hvigor/ArkTS 阶段。

## 风险

- OHOS 端当前从 `Want.uri` 提取链接，宿主应用必须在 `module.json5` 中配置正确的 `skills`。
- iOS 端使用 Flutter 当前工具链可用的 ApplicationDelegate 回调；如宿主应用自定义 SceneDelegate，需要在宿主侧转发 URL 回调。
