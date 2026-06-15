import '../../../shared/utils/base_view_model.dart';

enum MoveDirection { up, down, left, right }

/// 旧版 4 圆环动作按钮 — 当前 Figma 已弃用，保留 enum 仅供 l10n 复用，
/// VM 不再持有 flashing 状态。后续接入 RPC 时再决定是否真的删掉。
enum ActionButton { eStop, horn, light, photo }

/// 顶栏的三个 capture tab：画面 / 收音 / 对讲。
enum CaptureTab { video, audio, intercom }

/// 顶部中央的运行模式：远控（手柄） / 守护（看护）。
enum ControlMode { remote, guard }

/// Pure-UI controller state.
///
/// 没有后端：摇杆 / D-pad / mode / tab 切换都只更新本地状态，让 UI 能动。
/// 真正的 RPC（连续 rocker 流 + 单次按钮 RPC）等 WebSocket transport
/// 落地后再补。
class ControllerViewModel extends BaseViewModel {
  // 左摇杆方向（4 向 bucket）。
  MoveDirection? _activeDir;
  // 右侧 D-pad 当前按下的方向 — 与摇杆相互独立，可同时按。
  MoveDirection? _dpadDir;

  CaptureTab _captureTab = CaptureTab.video;
  ControlMode _mode = ControlMode.remote;
  bool _cameraOn = true;
  bool _micOn = true;

  MoveDirection? get activeDir => _activeDir;
  MoveDirection? get dpadDir => _dpadDir;
  CaptureTab get captureTab => _captureTab;
  ControlMode get mode => _mode;
  bool get cameraOn => _cameraOn;
  bool get micOn => _micOn;

  /// 没接到机器人之前永远算模拟模式。
  bool get isSimulated => true;

  /// 占位：UI 上要展示的链路延迟，单位 ms。后端接入后从 stats 拿真实值。
  int get latencyMs => 188;

  // --- 摇杆 -------------------------------------------------------------
  void onStickMove(MoveDirection? bucket) {
    if (_activeDir == bucket) return;
    _activeDir = bucket;
    notifyListeners();
  }

  void onStickRelease() {
    if (_activeDir == null) return;
    _activeDir = null;
    notifyListeners();
  }

  // --- D-pad ------------------------------------------------------------
  void onDpadDown(MoveDirection dir) {
    if (_dpadDir == dir) return;
    _dpadDir = dir;
    notifyListeners();
  }

  void onDpadUp() {
    if (_dpadDir == null) return;
    _dpadDir = null;
    notifyListeners();
  }

  // --- 顶栏 -------------------------------------------------------------
  void selectTab(CaptureTab t) {
    if (_captureTab == t) return;
    _captureTab = t;
    notifyListeners();
  }

  void selectMode(ControlMode m) {
    if (_mode == m) return;
    _mode = m;
    notifyListeners();
  }

  void toggleCamera() {
    _cameraOn = !_cameraOn;
    notifyListeners();
  }

  void toggleMic() {
    _micOn = !_micOn;
    notifyListeners();
  }
}
