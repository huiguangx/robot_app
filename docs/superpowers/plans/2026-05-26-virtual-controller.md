# 虚拟手柄重做 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the hand-rolled D-pad + ABXY controller with `flutter_joystick`-backed single joystick + 4 hand-written business action buttons (E-Stop, Horn, Light, Photo), keeping the existing discrete proto unchanged.

**Architecture:** Joystick comes from `flutter_joystick` with fully custom `base` / `stick` widgets. Buttons are hand-written `CustomPaint` plastic caps. `ControllerViewModel` keeps the same shape (extends `BaseViewModel`, takes optional `RobotRepository`), but its enums and methods change: `DPadDirection` → `MoveDirection`, `FaceButton` → `ActionButton`, `pressDir/releaseDir/tapFace` → `onStickMove/onStickRelease/tapAction`. The joystick's continuous `(x, y)` is bucketed to one of four `MoveDirection`s and mapped to existing `CommandType` values; release sends `STOP`.

**Tech Stack:** Flutter 3.x, Dart 3, `flutter_joystick: ^0.2.2`, `provider`, generated gRPC. Project is **not** a git repo, so we use `flutter analyze` + `flutter test` as the per-task checkpoint instead of commits.

**Spec:** `docs/superpowers/specs/2026-05-26-virtual-controller-design.md`

---

## File Structure

### Create
- `lib/features/controller/ui/widgets/joystick_pad.dart` — `flutter_joystick` wrapper + custom `base`/`stick` `CustomPaint` widgets + bucketing logic
- `lib/features/controller/ui/widgets/joystick_icon.dart` — static, non-interactive joystick visual for home tile
- `lib/features/controller/ui/widgets/action_button.dart` — single round plastic-cap button (`CustomPaint`)
- `lib/features/controller/ui/widgets/action_button_cluster.dart` — layout: E-Stop on top (1.4× size), 3 buttons below

### Modify
- `pubspec.yaml` — add `flutter_joystick: ^0.2.2`
- `lib/l10n/app_en.arb` / `lib/l10n/app_zh.arb` — add `actionEStop`, `actionHorn`, `actionLight`, `actionPhoto`
- `lib/features/controller/ui/controller_view_model.dart` — replace enums + methods (in-place rewrite)
- `lib/features/controller/ui/controller_screen.dart` — swap `DPad`/`FaceButtonCluster` → `JoystickPad`/`ActionButtonCluster`; status-bar text reads `MoveDirection` instead of `DPadDirection`
- `lib/features/home/ui/home_screen.dart` — swap `DPadIcon` → `JoystickIcon`
- `test/widget_test.dart` — append vm + screen tests

### Delete
- `lib/features/controller/ui/widgets/d_pad.dart`
- `lib/features/controller/ui/widgets/face_buttons.dart`

---

## Conventions for every task

- **Checkpoint command** at the end of every task: `flutter analyze && flutter test`. Expected: zero errors / all green.
- Code style: keep `Color` literals as `0xFFRRGGBB`, use `withValues(alpha: …)` (the project already uses this), `const` constructors where possible.
- All public widgets `extends StatelessWidget` unless they own animation state.
- L10n: access via `context.l10n.actionXxx` (the existing extension in `shared/utils/l10n_extension.dart`).

---

### Task 1: Add dependency + l10n keys

**Files:**
- Modify: `pubspec.yaml`
- Modify: `lib/l10n/app_en.arb`
- Modify: `lib/l10n/app_zh.arb`

- [ ] **Step 1: Add `flutter_joystick` to dependencies**

In `pubspec.yaml`, under `dependencies:` (between `protobuf: ^6.0.0` and the dev section), add:

```yaml
  flutter_joystick: ^0.2.2
```

- [ ] **Step 2: Run `flutter pub get`**

```bash
flutter pub get
```

Expected: resolves successfully, `flutter_joystick 0.2.2` (or compatible) added.

- [ ] **Step 3: Add EN action button strings**

Append to `lib/l10n/app_en.arb` (before the closing `}`):

```json
  ,
  "actionEStop": "E-Stop",
  "actionHorn": "Horn",
  "actionLight": "Light",
  "actionPhoto": "Photo"
```

- [ ] **Step 4: Add ZH action button strings**

Append to `lib/l10n/app_zh.arb` (before the closing `}`):

```json
  ,
  "actionEStop": "急停",
  "actionHorn": "喇叭",
  "actionLight": "灯光",
  "actionPhoto": "拍照"
```

- [ ] **Step 5: Trigger l10n regeneration**

```bash
flutter pub get
```

(Project's `pubspec.yaml` has `generate: true` and `l10n.yaml` is configured, so the generated `app_localizations*.dart` files refresh on `pub get` / build.)

Expected: `lib/l10n/app_localizations.dart` now contains `String get actionEStop` etc. Verify with:

```bash
grep -c "actionEStop" lib/l10n/app_localizations.dart
```

Expected output: `>= 1`.

- [ ] **Step 6: Checkpoint**

```bash
flutter analyze
```

Expected: **No issues found.** (We haven't used the new strings yet, but they shouldn't cause warnings.)

---

### Task 2: Rewrite `ControllerViewModel` (TDD)

**Files:**
- Modify: `lib/features/controller/ui/controller_view_model.dart`
- Modify: `test/widget_test.dart`

- [ ] **Step 1: Write failing vm tests**

Append to `test/widget_test.dart` (above existing `testWidgets` is fine, but at the end keeps things linear):

```dart
import 'package:my_app/data/repositories/robot_repository.dart';
import 'package:my_app/features/controller/ui/controller_view_model.dart';
import 'package:my_app/generated/robot.pb.dart';
import 'package:my_app/generated/robot.pbenum.dart';
import 'package:my_app/data/services/rpc_result.dart';

class _FakeRepo implements RobotRepository {
  final List<({CommandType type, List<double> params})> sent = [];

  @override
  Future<RpcResult<CommandResponse>> sendCommand({
    required CommandType type,
    List<double> parameters = const [],
  }) async {
    sent.add((type: type, params: List.of(parameters)));
    return RpcSuccess(CommandResponse(accepted: true));
  }

  @override
  noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  group('ControllerViewModel', () {
    test('stick into right bucket sends TURN_RIGHT', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.onStickMove(MoveDirection.right);
      expect(repo.sent.single.type, CommandType.TURN_RIGHT);
      expect(vm.activeDir, MoveDirection.right);
    });

    test('same bucket twice sends only once', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.onStickMove(MoveDirection.up);
      vm.onStickMove(MoveDirection.up);
      expect(repo.sent.length, 1);
      expect(repo.sent.single.type, CommandType.MOVE_FORWARD);
    });

    test('null bucket after a move sends STOP once', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.onStickMove(MoveDirection.left);
      vm.onStickMove(null);
      expect(repo.sent.map((e) => e.type),
          [CommandType.TURN_LEFT, CommandType.STOP]);
      expect(vm.activeDir, isNull);
    });

    test('null bucket while idle sends nothing', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.onStickMove(null);
      expect(repo.sent, isEmpty);
    });

    test('onStickRelease sends STOP', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.onStickMove(MoveDirection.down);
      vm.onStickRelease();
      expect(repo.sent.last.type, CommandType.STOP);
      expect(vm.activeDir, isNull);
    });

    test('tapAction(eStop) sends STOP, not CUSTOM_ACTION', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.tapAction(ActionButton.eStop);
      expect(repo.sent.single.type, CommandType.STOP);
      expect(repo.sent.single.params, isEmpty);
    });

    test('tapAction(horn/light/photo) sends CUSTOM_ACTION with correct index', () {
      final repo = _FakeRepo();
      final vm = ControllerViewModel(repository: repo);
      vm.tapAction(ActionButton.horn);
      vm.tapAction(ActionButton.light);
      vm.tapAction(ActionButton.photo);
      expect(repo.sent.map((e) => e.type),
          List.filled(3, CommandType.CUSTOM_ACTION));
      expect(repo.sent.map((e) => e.params.single).toList(),
          [0.0, 1.0, 2.0]);
    });

    test('null repository tolerates all calls', () {
      final vm = ControllerViewModel();
      vm.onStickMove(MoveDirection.up);
      vm.onStickMove(null);
      vm.onStickRelease();
      vm.tapAction(ActionButton.eStop);
      vm.tapAction(ActionButton.horn);
      expect(vm.isSimulated, isTrue);
    });
  });
}
```

- [ ] **Step 2: Run tests, watch them fail**

```bash
flutter test
```

Expected: compile errors referencing missing `MoveDirection`, `ActionButton`, `onStickMove`, `onStickRelease`, `tapAction`. Good — that's the failing baseline.

- [ ] **Step 3: Rewrite the view model**

Replace the entire contents of `lib/features/controller/ui/controller_view_model.dart` with:

```dart
import '../../../data/repositories/robot_repository.dart';
import '../../../generated/robot.pbenum.dart';
import '../../../shared/utils/base_view_model.dart';

enum MoveDirection { up, down, left, right }

enum ActionButton { eStop, horn, light, photo }

enum ControllerLayout { landscape, portrait }

class ControllerViewModel extends BaseViewModel {
  final RobotRepository? _repository;

  ControllerLayout _layout = ControllerLayout.landscape;
  MoveDirection? _activeDir;
  ActionButton? _flashing;

  ControllerViewModel({RobotRepository? repository})
      : _repository = repository;

  ControllerLayout get layout => _layout;
  MoveDirection? get activeDir => _activeDir;
  ActionButton? get flashing => _flashing;
  bool get isSimulated => _repository == null;

  void toggleLayout() {
    _layout = _layout == ControllerLayout.landscape
        ? ControllerLayout.portrait
        : ControllerLayout.landscape;
    notifyListeners();
  }

  void onStickMove(MoveDirection? bucket) {
    if (_activeDir == bucket) return;
    _activeDir = bucket;
    notifyListeners();
    if (bucket == null) {
      _repository?.sendCommand(type: CommandType.STOP);
    } else {
      _repository?.sendCommand(type: _dirToCommand(bucket));
    }
  }

  void onStickRelease() {
    if (_activeDir == null) return;
    _activeDir = null;
    notifyListeners();
    _repository?.sendCommand(type: CommandType.STOP);
  }

  void tapAction(ActionButton b) {
    _flashing = b;
    notifyListeners();
    if (b == ActionButton.eStop) {
      _repository?.sendCommand(type: CommandType.STOP);
    } else {
      _repository?.sendCommand(
        type: CommandType.CUSTOM_ACTION,
        parameters: [_actionIndex(b).toDouble()],
      );
    }
    Future.delayed(const Duration(milliseconds: 180), () {
      if (_flashing == b) {
        _flashing = null;
        notifyListeners();
      }
    });
  }

  CommandType _dirToCommand(MoveDirection dir) => switch (dir) {
        MoveDirection.up => CommandType.MOVE_FORWARD,
        MoveDirection.down => CommandType.MOVE_BACKWARD,
        MoveDirection.left => CommandType.TURN_LEFT,
        MoveDirection.right => CommandType.TURN_RIGHT,
      };

  int _actionIndex(ActionButton b) => switch (b) {
        ActionButton.eStop => -1, // unused (eStop handled above)
        ActionButton.horn => 0,
        ActionButton.light => 1,
        ActionButton.photo => 2,
      };
}
```

- [ ] **Step 4: Run vm tests**

```bash
flutter test --plain-name "ControllerViewModel"
```

Expected: all 8 tests pass.

- [ ] **Step 5: Checkpoint**

```bash
flutter analyze
```

Expected: errors only in `controller_screen.dart` and `home_screen.dart` (they still import the old enums / call old methods). That's expected and fixed in later tasks. **Do not** fix them yet — keep tasks atomic.

If `flutter analyze` complains in any other file, stop and investigate.

---

### Task 3: Build `JoystickPad`

**Files:**
- Create: `lib/features/controller/ui/widgets/joystick_pad.dart`

- [ ] **Step 1: Create the file**

Create `lib/features/controller/ui/widgets/joystick_pad.dart`:

```dart
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_joystick/flutter_joystick.dart';

import '../controller_view_model.dart';

const double _deadZone = 0.25;

MoveDirection? bucketFromStick(double x, double y) {
  final r = math.sqrt(x * x + y * y);
  if (r < _deadZone) return null;
  if (x.abs() > y.abs()) {
    return x > 0 ? MoveDirection.right : MoveDirection.left;
  }
  // flutter_joystick: y positive = downward on screen
  return y > 0 ? MoveDirection.down : MoveDirection.up;
}

class JoystickPad extends StatelessWidget {
  const JoystickPad({
    super.key,
    required this.size,
    required this.activeDir,
    required this.onMove,
    required this.onRelease,
  });

  final double size;
  final MoveDirection? activeDir;
  final ValueChanged<MoveDirection?> onMove;
  final VoidCallback onRelease;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      width: size,
      height: size,
      child: Joystick(
        period: const Duration(milliseconds: 50),
        base: JoystickBaseWidget(size: size, active: activeDir, isDark: isDark),
        stick: JoystickStickWidget(size: size * 0.36, isDark: isDark),
        listener: (d) => onMove(bucketFromStick(d.x, d.y)),
        onStickDragEnd: onRelease,
      ),
    );
  }
}

class JoystickBaseWidget extends StatelessWidget {
  const JoystickBaseWidget({
    super.key,
    required this.size,
    required this.active,
    required this.isDark,
  });

  final double size;
  final MoveDirection? active;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: JoystickBasePainter(active: active, isDark: isDark),
      ),
    );
  }
}

class JoystickStickWidget extends StatelessWidget {
  const JoystickStickWidget({
    super.key,
    required this.size,
    required this.isDark,
  });

  final double size;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: JoystickStickPainter(isDark: isDark)),
    );
  }
}

class JoystickBasePainter extends CustomPainter {
  JoystickBasePainter({required this.active, required this.isDark});

  final MoveDirection? active;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;

    // Outer dish.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: isDark
              ? const [Color(0xFF2A2C33), Color(0xFF15161B)]
              : const [Color(0xFFF2F3F7), Color(0xFFC9CCD4)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );

    // Subtle outer ring.
    canvas.drawCircle(
      c,
      r - 1.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = isDark
            ? Colors.white.withValues(alpha: 0.06)
            : Colors.white.withValues(alpha: 0.6),
    );

    // Inner well — hint that this is recessed.
    canvas.drawCircle(
      c,
      r * 0.66,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.black.withValues(alpha: 0.25),
    );

    // Direction tick triangles, centered around inner well edge.
    final tickRadius = r * 0.86;
    final accent = const Color(0xFF6CC4FF);
    void tick(MoveDirection dir, double angleRad) {
      final isActive = active == dir;
      final glyph = Paint()
        ..style = PaintingStyle.fill
        ..color = isActive
            ? accent.withValues(alpha: 0.85)
            : Colors.white.withValues(alpha: 0.18);
      canvas.save();
      canvas.translate(
        c.dx + tickRadius * math.cos(angleRad),
        c.dy + tickRadius * math.sin(angleRad),
      );
      canvas.rotate(angleRad + math.pi / 2);
      final t = r * 0.06;
      final p = Path()
        ..moveTo(0, -t)
        ..lineTo(t, t * 0.8)
        ..lineTo(-t, t * 0.8)
        ..close();
      canvas.drawPath(p, glyph);
      canvas.restore();
    }

    tick(MoveDirection.up, -math.pi / 2);
    tick(MoveDirection.right, 0);
    tick(MoveDirection.down, math.pi / 2);
    tick(MoveDirection.left, math.pi);
  }

  @override
  bool shouldRepaint(covariant JoystickBasePainter old) =>
      old.active != active || old.isDark != isDark;
}

class JoystickStickPainter extends CustomPainter {
  JoystickStickPainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;

    // Drop shadow.
    canvas.drawCircle(
      c.translate(0, 3),
      r,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.45)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );

    // Main cap.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? const [Color(0xFF4A4E5A), Color(0xFF1E2026)]
              : const [Color(0xFF5A5F6E), Color(0xFF2C2F38)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );

    // Top gloss.
    canvas.drawArc(
      Rect.fromCircle(center: c.translate(0, -r * 0.18), radius: r * 0.78),
      3.7,
      1.7,
      false,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.32)
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.18
        ..strokeCap = StrokeCap.round,
    );

    // Inner ring.
    canvas.drawCircle(
      c,
      r - 1,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.black.withValues(alpha: 0.4),
    );

    // Center pip.
    canvas.drawCircle(
      c,
      r * 0.18,
      Paint()..color = Colors.white.withValues(alpha: 0.08),
    );
  }

  @override
  bool shouldRepaint(covariant JoystickStickPainter old) =>
      old.isDark != isDark;
}
```

- [ ] **Step 2: Add bucketing tests**

Append to `test/widget_test.dart` inside the existing `void main()` block (or as a sibling `group` at the same level — duplicate the `import` for `joystick_pad.dart` at the top of the file):

```dart
import 'package:my_app/features/controller/ui/widgets/joystick_pad.dart';
```

And inside `main()`:

```dart
group('bucketFromStick', () {
  test('center is null', () => expect(bucketFromStick(0, 0), isNull));
  test('inside dead zone is null',
      () => expect(bucketFromStick(0.2, 0.0), isNull));
  test('right', () => expect(bucketFromStick(0.9, 0.0), MoveDirection.right));
  test('left', () => expect(bucketFromStick(-0.9, 0.0), MoveDirection.left));
  test('up (negative y)',
      () => expect(bucketFromStick(0.0, -0.9), MoveDirection.up));
  test('down (positive y)',
      () => expect(bucketFromStick(0.0, 0.9), MoveDirection.down));
  test('diagonal favors larger axis',
      () => expect(bucketFromStick(0.7, 0.5), MoveDirection.right));
});
```

- [ ] **Step 3: Run tests**

```bash
flutter test --plain-name "bucketFromStick"
```

Expected: 7 tests pass.

- [ ] **Step 4: Checkpoint**

```bash
flutter analyze
```

Expected: same outstanding errors in `controller_screen.dart` / `home_screen.dart` only.

---

### Task 4: Build `ActionButton`

**Files:**
- Create: `lib/features/controller/ui/widgets/action_button.dart`

- [ ] **Step 1: Create the file**

Create `lib/features/controller/ui/widgets/action_button.dart`:

```dart
import 'package:flutter/material.dart';

class ActionButtonWidget extends StatelessWidget {
  const ActionButtonWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.size,
    required this.pressed,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final Color color;
  final double size;
  final bool pressed;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => onPressed(),
        child: AnimatedScale(
          scale: pressed ? 0.92 : 1.0,
          duration: const Duration(milliseconds: 90),
          child: SizedBox(
            width: size,
            height: size,
            child: CustomPaint(
              painter: _ActionButtonPainter(color: color, pressed: pressed),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, color: Colors.white, size: size * 0.40),
                    if (size >= 64) ...[
                      const SizedBox(height: 2),
                      Text(
                        label,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: size * 0.13,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionButtonPainter extends CustomPainter {
  _ActionButtonPainter({required this.color, required this.pressed});

  final Color color;
  final bool pressed;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;

    canvas.drawCircle(
      c.translate(0, 2.5),
      r,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );

    final hsl = HSLColor.fromColor(color);
    final top =
        hsl.withLightness((hsl.lightness + 0.18).clamp(0.0, 1.0)).toColor();
    final bot =
        hsl.withLightness((hsl.lightness - 0.12).clamp(0.0, 1.0)).toColor();
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [top, bot],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );

    canvas.drawArc(
      Rect.fromCircle(center: c.translate(0, -r * 0.18), radius: r * 0.78),
      3.7,
      1.7,
      false,
      Paint()
        ..color = Colors.white.withValues(alpha: pressed ? 0.18 : 0.32)
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.18
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawCircle(
      c,
      r - 1,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.black.withValues(alpha: 0.25),
    );
  }

  @override
  bool shouldRepaint(covariant _ActionButtonPainter old) =>
      old.color != color || old.pressed != pressed;
}
```

- [ ] **Step 2: Checkpoint**

```bash
flutter analyze
```

Expected: same outstanding errors in `controller_screen.dart` / `home_screen.dart` only.

---

### Task 5: Build `ActionButtonCluster`

**Files:**
- Create: `lib/features/controller/ui/widgets/action_button_cluster.dart`

- [ ] **Step 1: Create the file**

Create `lib/features/controller/ui/widgets/action_button_cluster.dart`:

```dart
import 'package:flutter/material.dart';

import '../../../../shared/utils/l10n_extension.dart';
import '../controller_view_model.dart';
import 'action_button.dart';

class ActionButtonCluster extends StatelessWidget {
  const ActionButtonCluster({
    super.key,
    required this.size,
    required this.flashing,
    required this.onTap,
  });

  final double size;
  final ActionButton? flashing;
  final ValueChanged<ActionButton> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final small = size * 0.27;
    final big = size * 0.38;

    String label(ActionButton b) => switch (b) {
          ActionButton.eStop => l10n.actionEStop,
          ActionButton.horn => l10n.actionHorn,
          ActionButton.light => l10n.actionLight,
          ActionButton.photo => l10n.actionPhoto,
        };

    IconData icon(ActionButton b) => switch (b) {
          ActionButton.eStop => Icons.stop_circle,
          ActionButton.horn => Icons.volume_up,
          ActionButton.light => Icons.flashlight_on,
          ActionButton.photo => Icons.photo_camera,
        };

    Color color(ActionButton b) => switch (b) {
          ActionButton.eStop => const Color(0xFFE8443B),
          ActionButton.horn => const Color(0xFF6E7A8A),
          ActionButton.light => const Color(0xFFEFC72E),
          ActionButton.photo => const Color(0xFF3CCB4E),
        };

    Widget button(ActionButton b, double s) => ActionButtonWidget(
          icon: icon(b),
          label: label(b),
          color: color(b),
          size: s,
          pressed: flashing == b,
          onPressed: () => onTap(b),
        );

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _DishPainter(isDark: isDark))),
          // E-Stop on top, centered horizontally.
          Align(
            alignment: const Alignment(0, -0.55),
            child: button(ActionButton.eStop, big),
          ),
          // Three secondary buttons in a row below.
          Align(
            alignment: const Alignment(-0.78, 0.55),
            child: button(ActionButton.horn, small),
          ),
          Align(
            alignment: const Alignment(0, 0.55),
            child: button(ActionButton.light, small),
          ),
          Align(
            alignment: const Alignment(0.78, 0.55),
            child: button(ActionButton.photo, small),
          ),
        ],
      ),
    );
  }
}

class _DishPainter extends CustomPainter {
  _DishPainter({required this.isDark});
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: isDark
              ? const [Color(0xFF2A2C33), Color(0xFF15161B)]
              : const [Color(0xFFF2F3F7), Color(0xFFC9CCD4)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    canvas.drawCircle(
      c,
      r - 1.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = isDark
            ? Colors.white.withValues(alpha: 0.06)
            : Colors.white.withValues(alpha: 0.6),
    );
  }

  @override
  bool shouldRepaint(covariant _DishPainter old) => old.isDark != isDark;
}
```

- [ ] **Step 2: Checkpoint**

```bash
flutter analyze
```

Expected: same outstanding errors in `controller_screen.dart` / `home_screen.dart` only.

---

### Task 6: Build `JoystickIcon` (static, for home tile)

**Files:**
- Create: `lib/features/controller/ui/widgets/joystick_icon.dart`

- [ ] **Step 1: Create the file**

Create `lib/features/controller/ui/widgets/joystick_icon.dart`:

```dart
import 'package:flutter/material.dart';

import 'joystick_pad.dart';

/// Static, non-interactive joystick visual for the home tile.
class JoystickIcon extends StatelessWidget {
  const JoystickIcon({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final stickSize = size * 0.36;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CustomPaint(
              painter: JoystickBasePainter(active: null, isDark: isDark),
            ),
          ),
          SizedBox(
            width: stickSize,
            height: stickSize,
            child: CustomPaint(
              painter: JoystickStickPainter(isDark: isDark),
            ),
          ),
        ],
      ),
    );
  }
}
```

- [ ] **Step 2: Checkpoint**

```bash
flutter analyze
```

Expected: same outstanding errors in `controller_screen.dart` / `home_screen.dart` only.

---

### Task 7: Wire `ControllerScreen` to new widgets

**Files:**
- Modify: `lib/features/controller/ui/controller_screen.dart`

- [ ] **Step 1: Update imports**

In `lib/features/controller/ui/controller_screen.dart`, replace:

```dart
import 'widgets/d_pad.dart';
import 'widgets/face_buttons.dart';
```

with:

```dart
import 'widgets/action_button_cluster.dart';
import 'widgets/joystick_pad.dart';
```

- [ ] **Step 2: Update `_StatusBar` direction text**

In `_StatusBar.build`, replace the `switch` over `vm.activeDir`:

```dart
final dirText = switch (vm.activeDir) {
  MoveDirection.up => l10n.dirUp,
  MoveDirection.down => l10n.dirDown,
  MoveDirection.left => l10n.dirLeft,
  MoveDirection.right => l10n.dirRight,
  null => l10n.controllerStatusIdle,
};
```

(Only the enum name changes; cases are the same.)

- [ ] **Step 3: Replace `DPad` and `FaceButtonCluster` in `_LandscapeLayout`**

Inside `_LandscapeLayout.build`, the `Row` children become:

```dart
JoystickPad(
  size: pad,
  activeDir: vm.activeDir,
  onMove: vm.onStickMove,
  onRelease: vm.onStickRelease,
),
ActionButtonCluster(
  size: pad,
  flashing: vm.flashing,
  onTap: vm.tapAction,
),
```

- [ ] **Step 4: Same replacement in `_PortraitLayout`**

Identical Row children block in `_PortraitLayout.build`.

- [ ] **Step 5: Run analyze**

```bash
flutter analyze
```

Expected: only `home_screen.dart` errors remain (its `import '../../controller/ui/widgets/d_pad.dart';` and `DPadIcon` reference). No errors in `controller_screen.dart`.

- [ ] **Step 6: Run tests**

```bash
flutter test
```

Expected: vm tests + bucket tests + the existing `App renders login screen` test all pass. (The screen-level test doesn't exist yet; it's added in Task 9.)

---

### Task 8: Wire `HomeScreen` to `JoystickIcon` and delete old files

**Files:**
- Modify: `lib/features/home/ui/home_screen.dart`
- Delete: `lib/features/controller/ui/widgets/d_pad.dart`
- Delete: `lib/features/controller/ui/widgets/face_buttons.dart`

- [ ] **Step 1: Update home import + tile**

In `lib/features/home/ui/home_screen.dart`:

Replace import:

```dart
import '../../controller/ui/widgets/d_pad.dart';
```

with:

```dart
import '../../controller/ui/widgets/joystick_icon.dart';
```

Replace `DPadIcon(size: 120)` with `JoystickIcon(size: 120)` (the `Padding` and surrounding widgets stay the same).

- [ ] **Step 2: Verify nothing else imports the doomed files**

```bash
grep -rn "widgets/d_pad\|widgets/face_buttons\|DPadIcon\|FaceButtonCluster\|class DPad\b" lib/ test/
```

Expected output: empty. If anything matches, fix it before deleting.

- [ ] **Step 3: Delete old widget files**

```bash
rm lib/features/controller/ui/widgets/d_pad.dart \
   lib/features/controller/ui/widgets/face_buttons.dart
```

- [ ] **Step 4: Checkpoint**

```bash
flutter analyze && flutter test
```

Expected: **No issues found.** All tests pass.

---

### Task 9: Screen-level smoke test + manual run

**Files:**
- Modify: `test/widget_test.dart`

- [x] **Step 1: Add a screen smoke test**

Append inside `void main()` of `test/widget_test.dart`:

```dart
testWidgets('ControllerScreen renders joystick + action cluster', (tester) async {
  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => LocaleController(),
      child: const MyApp(),
    ),
  );
  await tester.pumpAndSettle();

  // Navigate via go_router to /controller.
  // We pump a fresh app rooted at the controller screen instead, since
  // login is gated. Easier path: instantiate ControllerScreen directly.
});
```

Then replace that placeholder body with a direct mount of the screen — final form:

```dart
testWidgets('ControllerScreen renders joystick + action cluster', (tester) async {
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const ControllerScreen(),
    ),
  );
  await tester.pumpAndSettle();

  expect(find.byType(JoystickPad), findsOneWidget);
  expect(find.byType(ActionButtonCluster), findsOneWidget);
});
```

Add the necessary imports at the top of `test/widget_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:my_app/features/controller/ui/controller_screen.dart';
import 'package:my_app/features/controller/ui/widgets/action_button_cluster.dart';
import 'package:my_app/features/controller/ui/widgets/joystick_pad.dart';
import 'package:my_app/l10n/app_localizations.dart';
```

- [x] **Step 2: Run all tests**

```bash
flutter test
```

Expected: every test passes (vm group, bucket group, original login test, new screen test).

- [x] **Step 3: Final analyze**

```bash
flutter analyze
```

Expected: **No issues found.**

- [ ] **Step 4: Manual smoke**

Run the app on a device or emulator:

```bash
flutter run
```

Walk through:

1. App opens at `/login`. Skip to home.
2. Home tile shows the new `JoystickIcon`. Tap it.
3. Controller screen loads in landscape. You see the joystick (left) and action cluster (right) on a dark backdrop.
4. Drag the stick: status bar text updates `Up/Down/Left/Right`; release returns to `Idle`. With the gRPC backend stubbed, the chip stays yellow ("Simulated") and no errors appear.
5. Tap each of the four buttons: each briefly scales down and back, then releases. E-Stop is the prominent red button on top.
6. Tap rotate icon: switches to portrait, both widgets still render, behavior unchanged.

If anything visually breaks, iterate on the painters (sizes/colors) — these are tuning, not architecture.

---

## Self-review

**Spec coverage**

- 单摇杆 + 4 业务按钮（急停 / 喇叭 / 灯光 / 拍照）：Tasks 3, 4, 5 ✅
- 急停发 `STOP`、其他发 `CUSTOM_ACTION + [0/1/2]`：Task 2 vm + tests ✅
- 摇杆桶 + 死区 + 松手 STOP：Task 2 vm + Task 3 `bucketFromStick` + tests ✅
- 删 `d_pad.dart` / `face_buttons.dart`、新增 4 widget：Tasks 3-6, 8 ✅
- 首页 `DPadIcon` → `JoystickIcon`：Task 8 ✅
- 横竖屏切换保留：Task 7 (`_LandscapeLayout` / `_PortraitLayout` 都改) ✅
- l10n EN/ZH 4 个新键：Task 1 ✅
- proto 不动：no proto file in plan ✅
- `repository == null` 模拟模式兼容：Task 2 vm test "null repository tolerates all calls" ✅

**Placeholder scan**: none — every code step shows full code; every command has expected output.

**Type consistency**: `MoveDirection`, `ActionButton`, `onStickMove`, `onStickRelease`, `tapAction`, `JoystickPad`, `ActionButtonCluster`, `ActionButtonWidget`, `JoystickIcon`, `JoystickBasePainter`, `JoystickStickPainter`, `bucketFromStick` — same names everywhere.

**Edge cases handled in tests**: idle + null bucket (no-op), same bucket repeat (dedup), bucket → null (STOP), release (STOP), eStop ≠ CUSTOM_ACTION, null repository tolerated.
