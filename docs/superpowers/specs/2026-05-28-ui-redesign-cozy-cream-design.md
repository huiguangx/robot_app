# 陪伴小人形机器人 App — UI 视觉重做设计

- 日期:2026-05-28
- 范围:除 `controller` 页外的 6 个页面 + 主题系统
- 状态:待实施

## 一、产品语境

- 产品形态:陪伴型小人形机器人配套 App
- 用户:家庭场景,全天候使用(白天 + 夜晚)
- 机器人形象代号:**小蛋**(可后续替换),圆滚滚布偶感
- 设计基调:**A · 软糯奶油**(温柔陪伴,而非工具/科技)

## 二、设计原则

1. **温柔不催人** — 圆角、留白、动效缓,不要尖锐边、扁平 Material 风。
2. **机器人是中间路线的"角色"** — 在情感时刻露脸(login / onboarding /
   bluetooth / wifi-setup / home),在干活页面隐身(blocks / controller)。
3. **双模式精心做** — 亮色像清晨厨房,暗色像深夜暖灯,**不是简单反色**。
4. **不动 controller 页** — 控制器保持现有深色科技感作为"工作模式",仅做最小
   协调(状态栏字号 / 返回箭头描边粗细对齐新系统)。

## 三、设计 Token(`lib/config/theme.dart`)

### 3.1 色板

亮色(Cream Mode):
- background `#FFF6EC`、surface `#FFE9D2`、surfaceVariant `#F5DEC3`
- primary `#E8945C` / onPrimary `#FFF6EC`
- secondary `#FF8B7B`(强调粉珊瑚,用于心情、活动指示)
- onBackground `#3A2A1F`(深棕),onSurfaceVariant `#8B5A2B`(焦糖)
- success `#7BAE6E`、error `#D85C4A`

暗色(Caramel Night):
- background `#1F1612`、surface `#2C1F18`、surfaceVariant `#3A2A1F`
- primary `#FFB874` / onPrimary `#1F1612`
- secondary `#FFA08C`
- onBackground `#FFE9D2`、onSurfaceVariant `#E8945C`
- success `#8FCB80`、error `#FF8068`

### 3.2 字体

- 中文:`PingFang SC`(系统已有,圆度足够)→ 不引入新字体,降工程成本
- 英文/数字:`Quicksand`(Google Font,圆体)— 通过 `google_fonts` 包引入
- 字号阶梯:Display 28 / Title 20 / Body 15 / Caption 12,字重 800/700/600/500
- 行高 1.1 / 1.2 / 1.4 / 1.5(标题紧、正文宽松)

### 3.3 形状

- `borderRadius` 默认 18,卡片 22,按钮 14,小标签 10
- 输入框 `OutlineInputBorder` 圆角 14,边框 1.5px
- 阴影统一 `BoxShadow(blurRadius: 16, offset: Offset(0,6), color: 棕色 12% alpha)`,**不用纯黑**

### 3.4 间距

8 / 12 / 16 / 24 / 32 / 48,优先 16 与 24。

### 3.5 动效

- 进入 280ms,退出 220ms,曲线 `Curves.easeOutCubic`
- 按钮按下 scale 0.96,150ms
- 不做炫技动画,所有过渡都"慢半拍"

## 四、共享组件(`lib/shared/widgets/`)

### 4.1 `MascotAvatar`

机器人立绘组件。三种尺寸:`small 56`(状态栏) / `medium 120`(home / 列表) /
`large 220`(onboarding / 蓝牙)。两种表情:`idle`(默认睁眼) / `happy`(配对成功)。
用 Flutter 自绘 `CustomPainter` 实现(参考现有 `joystick_pad.dart` 的写法),
不引入图片资源,免去 asset 管理。

### 4.2 `MoodCard`

通用卡片组件:大圆角 22,主表面色,可选标题 + 副文 + 子内容。替代当前所有
裸 `Card` / `Container` 用法。

### 4.3 `SoftButton`

主按钮组件:圆角 14,主色填充,深棕字。按下 scale 0.96。替代现有
`FilledButton` 直接调用,统一动效与触感。

### 4.4 `MoodTextField`

输入框样式预设:圆角 14,主表面色填充,无下划线。替代现有
`OutlineInputBorder` + `prefixIcon` 散写。

## 五、页面级改造

每页只列**改什么**,不写实现细节。具体留给 implementation plan。

### 5.1 `login_screen.dart`

- 顶部留白增加,`MascotAvatar(large)` 居中,机器人对你笑(idle 表情)
- 标题用 Display 28 + Quicksand 数字
- 手机号 / 验证码用 `MoodTextField`,主按钮用 `SoftButton`
- "跳过登录"做成低对比 TextButton,文字用焦糖色

### 5.2 `onboarding_screen.dart`

- 移除现有 `_RobotImage` 圆形容器(太硬)
- 直接放 `MascotAvatar(large)`,根据步骤切换表情/姿势
- `_HintCard` 替换为 `MoodCard`
- 步骤指示器从 "1 / 3" 文字改为三个圆点 `●○○`,选中色用主色
- 底部按钮 `SoftButton`,"跳过"做次按钮

### 5.3 `bluetooth_screen.dart`

- 移除 `Icons.bluetooth_*` 默认 Material 图标
- 改为 `MascotAvatar(large)` + 状态指示环(围绕机器人的环,扫描时旋转脉动)
- 文案重写偏拟人:"小蛋在找你..." / "找到了!" / "握手成功 🤝"
- 主按钮 `SoftButton`

### 5.4 `wifi_setup_screen.dart`

- 输入区:`MoodTextField` × 2,卡片化容器
- 加载态:`MascotAvatar(medium)` + 旋转的小奶油环,文案"小蛋在记 wifi..."
- 成功态:`MascotAvatar(happy)` + 主色脉动环
- 失败态:`MascotAvatar(idle)` + 焦糖色提示卡(不要用 `Icons.error_outline` 红色)

### 5.5 `home_screen.dart`(改造最大)

当前是 AppBar + 两个图标按钮一上一下。

新布局:
```
┌────────────────────────┐
│ ☀ 早安 / ☾ 晚安           │ ← 时段 chip
│ 小蛋,今天去散步吗?       │ ← Display 28
│ 已陪伴 142 天 · 电量 78%  │ ← Caption,焦糖色
│                        │
│   [  MascotAvatar  ]   │ ← medium 120
│                        │
│ ┌── 控制器卡 ──┐ ┌─ 积木 ─┐ │ ← 两张 MoodCard 并排
│ │ 🕹  控制    │ │ 🧩 积木 │ │
│ │ 现在动一下  │ │ 编故事 │ │
│ └─────────────┘ └────────┘ │
│                        │
│ ┌── 状态卡 ──────────┐│ ← 满宽 MoodCard
│ │ 模拟模式 · 暂未连接 │ │   显示 isSimulated 状态
│ └────────────────────┘│
└────────────────────────┘
```

- 移除 `AppBar`,`LanguageToggle` 移到右上小图标
- 时段问候根据本地时间切(早/午/晚)
- 控制器/积木卡片有 `onTap` + 按下动效
- 状态卡显示真/模拟连接状态(从 `RobotRepository` 读)

### 5.6 `blocks_screen.dart`

- AppBar 保留(WebView 上面需要明确的工具栏)但样式对齐新主题:浅奶油底,
  深棕字,`Icons.code` 用焦糖色
- `_JsonPreview` 面板改用 `surface` 色,圆角 18 顶部弧度
- 关闭/复制按钮换成 `Icons` + 焦糖色,不用纯灰

### 5.7 `controller_screen.dart`(最小改动)

- 保留 `#0E1014` 背景、joystick、ABXY 集群
- 仅调整:返回箭头描边粗细对齐新系统(从 `Icons.arrow_back` 换成新的描边样式)
- 状态栏字号 / 字重 对齐新系统
- 切换按钮的 tooltip 文案对齐新文案系统

## 六、实施顺序

按"主题系统先 → 共享组件 → 页面"分三层:

1. 改 `lib/config/theme.dart`:`AppTheme.light/dark` 用新色板,
   注入 `Quicksand` 字体,定义 `BorderRadiusToken` / `MoodColors` 扩展。
2. 在 `lib/shared/widgets/` 新建 `mascot_avatar.dart` /
   `mood_card.dart` / `soft_button.dart` / `mood_text_field.dart`。
3. 按 5.1 → 5.6 顺序改页面。controller 页(5.7)放最后做最小调整。

每步完成后跑 `flutter analyze` + 在 Linux 桌面 `flutter run` 跑一遍点过所有
页面验证。

## 七、不做(YAGNI)

- ❌ 自定义启动动画 / Splash 重做(留到后期)
- ❌ 复杂表情系统(只做 idle / happy 两种,后期可加 sad / sleeping)
- ❌ 动态壁纸 / 时段配色自动切换(暂用系统暗色判断)
- ❌ Lottie / Rive 接入(自绘够用,降依赖)
- ❌ 自定义启动图标(系统默认即可)
- ❌ 重写所有文案(只在 home / bluetooth / wifi-setup 三处加拟人语气)

## 八、风险

- **Quicksand 引入需要 `google_fonts` 包** — 首次启动会从 CDN 拉,需要测离线
  fallback;不行就改用系统字体。
- **`MascotAvatar` 自绘** — 圆滚滚机器人画法要试几次,可能需要先用 Figma
  画一版几何拆解,再翻成 `CustomPainter`。万一难看,降级用单张 SVG 或 PNG。
- **暗色模式** — 当前 `MaterialApp` 用 `theme` + `darkTheme` 跟系统,暂不
  做应用内手动切换;后续若需要可加 `ThemeController` 类似 `LocaleController`。
- **controller 页协调成本** — 现有深色风跟新系统冲突明显,可能"小调整"也
  会显得突兀。如果落地时发现差太大,降级方案是 controller 页保持 100% 现状
  不动。
