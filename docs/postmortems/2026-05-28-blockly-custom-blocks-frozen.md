# Blockly 自定义机器人动作 tab 一点就卡死

- 日期：2026-05-28
- 涉及模块：`lib/features/blocks/`（visual action editor，基于 `flutter_blockly ^1.6.0`）
- 严重程度：功能完全不可用（自定义动作那一类无法展开）
- 修复 commit base：`41fda1d Add blocks (visual action editor) feature`

## 一、现象

打开"积木编辑器"页面（`/blocks` 路由）后：

- 内置的 Logic / Loops / Math / Variables 几个分类都正常，可以拖出来用。
- 唯一一个自定义分类"机器人"（包含 `robot_move_forward`、`robot_turn_left` 等
  自定义 block）一旦点击 tab，**整个 Blockly workspace 就卡住没反应**，没有
  任何可见错误提示。

## 二、根本原因

在 `flutter_blockly` 1.6.0 里，`BlocklyEditorWidget` 渲染 WebView 用的 HTML 模板
（`lib/src/html/html_render.dart`）是这样的：

```html
<body>
  ${editor ?? ''}
  ${packages ?? ''}
  ${script ?? ''}
</body>
```

注意这三个槽位是**纯字符串拼接**，模板**不会**自动给 `script` 加 `<script>`
标签。

我们这边把自定义 block 的注册逻辑通过 `script:` 参数传进去：

```dart
// 出问题的版本
final injectScript = '''
Blockly.defineBlocksWithJsonArray($defs);
for (const t of $types) { ... }
''';

return BlocklyEditorWidget(
  ...
  packages: snapshot.data,   // 这一份是 '<script>...</script>'，正确
  script: injectScript,      // 这一份是裸 JS，错的
  ...
);
```

结果 `injectScript` 直接以**纯文本**形式落到 `<body>` 里，浏览器引擎根本不会
执行它 → `Blockly.defineBlocksWithJsonArray(...)` 从未运行 → `robot_move_forward`
等自定义 type 在 Blockly 注册表里**根本不存在**。

为什么只有"机器人"分类卡，其他分类不卡？

- Blockly 的 toolbox 渲染是**惰性**的：分类标签先画出来，分类里的 block
  只有用户**点开 flyout 时**才被实例化。
- Logic / Loops / Math 用的全是 built-in 的 block 类型，那一份注册脚本走的是
  `packages` 槽位（已经被正确包成 `<script>blocks_compressed.js</script>`），
  所以好用。
- 一点"机器人"分类 → Blockly 试图实例化 `robot_move_forward` → 注册表里查不到
  → 内部抛异常 → flyout 阻塞，外面看上去就是"整个 Blockly 卡死"。

## 三、修复

`lib/features/blocks/ui/blocks_screen.dart`，把 `injectScript` 用 `<script>`
标签自己包一下，与 `_builtinBlocksScript` 那一份保持一致：

```dart
final injectScript = '''
<script>
Blockly.defineBlocksWithJsonArray($defs);
for (const t of $types) {
  for (const gen of [
    Blockly.Dart, Blockly.JavaScript, Blockly.Python, Blockly.PHP, Blockly.Lua
  ]) {
    if (gen && gen.forBlock) gen.forBlock[t] = () => '';
  }
}
</script>
''';
```

一行级别的改动，不改任何接口。

## 四、验证

- `flutter analyze lib/features/blocks/ui/blocks_screen.dart` → No issues。
- 手动验证：自定义"机器人"分类可以正常展开，能拖出 6 个自定义 block；内置
  Logic / Loops / Math / Variables 分类未受影响。

## 五、为什么之前没发现

- 初版功能合入时（commit `41fda1d`）走的可能是 `packages` 这一条路或者用
  `BlocklyOptions.blocks`，后来改成 `script:` 注入但没注意 packages 和 script
  这两个槽位约定不同。
- "卡死"是 JS runtime 层的异常，没有冒到 Flutter 的 `onError` 回调里——
  flutter_blockly 1.6.0 的 `onError` 只接 Dart 端 `loadString` / `runJavaScript`
  抛出的错，**不接** WebView 内部抛的运行时异常。所以没人看到任何报错日志。
- 测试覆盖只到 view model 层（JSON 序列化），UI / WebView 行为没自动化。

## 六、要带走的经验

1. **第三方插件的 HTML 模板槽位约定要看一遍**——`packages` 和 `script`
   长得对称，但一个会自动加 `<script>` 一个不会。这种隐式约定不看源码看不出。
2. **toolbox 是惰性加载的**——单个分类卡死时，先怀疑是不是某个 block 类型
   没注册，而不是 Blockly 本身有 bug。
3. **WebView runtime error 不会自动冒到 Flutter 端**——以后做 WebView 桥接
   时，最好在注入脚本里加 `window.onerror = (e) => FlutterWebView.postMessage(...)`，
   把 JS 异常显式转发给 Dart 侧。
4. **修复定位流程**（systematic debugging）：
   - 先沿 `BlocklyEditorWidget` → `BlocklyEditor.htmlRender` →
     `html_render.dart` 把数据流追到模板拼装那一步。
   - 对比已知能用的 `packages` 和坏的 `script`，差异点只有 `<script>` 包装。
   - 一行改动，单变量验证。

## 七、参考

- `flutter_blockly` 1.6.0 模板：`lib/src/html/html_render.dart`
- 注册自定义 block 的官方文档：
  https://developers.google.com/blockly/guides/create-custom-blocks/define-blocks
