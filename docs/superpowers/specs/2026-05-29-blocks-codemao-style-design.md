# 动作编排页 — 编程猫风格设计

- 日期:2026-05-29
- 范围:`lib/features/blocks/` 下两个文件,完全不动外壳与 app 主题
- 状态:待实施

## 一、目标

把 `BlocksScreen` 里的 Blockly 编辑器从默认 IDE 风换成"编程猫"那种孩子
想玩的拟态卡通风:积木圆胖、配色高饱和、底色淡蓝灰、字体粗一点。

App 主体仍是 cozy-cream 主题,JSON 预览面板照旧。改的只是 WebView 里
那块 Blockly 编辑区的 JSON 配置 + 几个 hue 常量。

## 二、设计原则

1. **零 JS 改动** — 不碰 `injectScript`、`_builtinBlocksScript`、
   `BlocklyEditorWidget.script`/`packages`。前两次 postmortem
   (`blockly-custom-blocks-frozen`、`controller-landscape-back-flicker`)
   就是 JS 拼接出错导致的崩,这次绕开。
2. **只动 JSON 配置 + 颜色常量** — 改坏了 Blockly 会回退到默认主题,
   不会破坏自定义块注册。
3. **跟 app 主题分两层** — 编辑器是"玩"区,Flutter 外壳(AppBar、
   JSON 预览)是"开发者偷看"区,各自风格不打架。
4. **不引入新依赖** — `flutter_blockly` 已经支持 zelos renderer 和
   `theme` 字段。

## 三、改动点

### 3.1 `lib/features/blocks/ui/blocks_screen.dart`

只改 `BlocklyOptions.fromJson({...})` 这一块(当前第 55-72 行):

新增两个顶层字段:
- `'renderer': 'zelos'` — Scratch 那套圆胖渲染器
- `'theme': { ... }` — 自定义主题对象,见 3.2

`grid.colour` 从 `'#ccc'` 改为 `'#E4ECF7'`,跟新底色搭。

其他字段(`toolbox` / `trashcan` / `zoom`)保留。

### 3.2 自定义 theme(写在 `BlocklyOptions` 内联里)

```dart
'theme': {
  'base': 'zelos',
  'componentStyles': {
    'workspaceBackgroundColour': '#F5F7FB',
    'toolboxBackgroundColour':   '#FFFFFF',
    'toolboxForegroundColour':   '#3D4F6B',
    'flyoutBackgroundColour':    '#EEF2F8',
    'flyoutForegroundColour':    '#3D4F6B',
    'flyoutOpacity':             1,
    'scrollbarColour':           '#C4CCDA',
    'insertionMarkerColour':     '#FFC83D',
    'insertionMarkerOpacity':    0.4,
    'cursorColour':              '#FFC83D',
  },
  'fontStyle': {
    'family': 'sans-serif',
    'weight': 'bold',
    'size': 14,
  },
},
```

### 3.3 `lib/features/blocks/data/robot_blocks.dart`

四个颜色常量从 hue 数字改成 hex 字符串(Blockly 的 `colour` 字段两种
都吃):

```dart
static const _colorMove = '#4C97FF'; // 运动蓝
static const _colorTurn = '#FF8C1A'; // 转向橙
static const _colorStop = '#FF5C5C'; // 停止珊瑚红
static const _colorTime = '#9966FF'; // 等待紫
```

类型标注从 `int` → `String`,`'colour': _colorMove` 用法不变。

工具箱内的分类 `colour` 字段(当前 `'210'`、`'120'`、`'230'`、`'330'`)
同步换成 hex,避免 hue/hex 混用看起来色不一致:

- 机器人(robot):`'#4C97FF'`
- 逻辑(logic):`'#FFAB19'`
- 循环(loops):`'#59C059'`
- 数学(math):`'#9966FF'`
- 变量(variables):`'#FF6680'`

## 四、不做(YAGNI)

- ❌ 改自定义块注册逻辑或 `injectScript`
- ❌ 引入图片/SVG 积木 icon(zelos 自带的胶囊形状够"想玩")
- ❌ 给积木加自定义阴影或动效(Blockly 主题不暴露这些字段,硬改要碰 CSS)
- ❌ 改 `_JsonPreview` 面板风格(它跟 app 主题走,不归这次)
- ❌ 改 AppBar / `Scaffold` 外壳(用户明确说不动外壳)
- ❌ 引入新字体或 google_fonts
- ❌ 加暗色模式适配(Blockly 主题暂只做亮色一套,与现有现状一致)

## 五、风险与回退

- **主题字段名写错** — Blockly 静默忽略,回退到 zelos 默认主题。不会
  崩,不会影响自定义块。
- **zelos 渲染器形状变化** — 棱角 → 圆胖,但 `previousStatement` /
  `nextStatement` 接口不变,现有 6 个自定义块照跑。
- **回退方案** — 删掉 `'renderer'` 和 `'theme'` 两行,hue 常量改回
  数字,一分钟回到当前状态。

## 六、验证

1. `flutter analyze` 无新增 warning/error
2. `flutter run -d linux` 进入 `/blocks` 页:
   - 编辑器底色淡蓝灰
   - 积木圆胖、颜色高饱和
   - 工具箱左侧分类色块跟积木对得上
   - 拖一个 `robot_move_forward` 出来,数值能改,接口能拼
   - JSON 预览面板按右上 `<>` 切换,内容正常
3. 切到控制器/积木来回 5 次,编辑器不闪、不白屏
