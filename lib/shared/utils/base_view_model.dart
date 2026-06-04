import 'package:flutter/foundation.dart';

/// Base for all feature view-models.
///
/// Beyond the shared `isLoading` / `error` slots, this guards against the
/// "used after disposed" crash: a VM created by a page-level
/// `ChangeNotifierProvider` is disposed when the user leaves the route, but
/// an in-flight `await` (timer, network, simulated delay) may still fire a
/// [notifyListeners] afterwards. The override below makes that a no-op instead
/// of throwing, and [disposed] lets subclasses bail out of post-await work.
abstract class BaseViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  bool _disposed = false;

  bool get isLoading => _isLoading;
  String? get error => _error;

  /// True once [dispose] has run. Check this before continuing work after an
  /// `await` if the continuation does more than just [notifyListeners].
  bool get disposed => _disposed;

  @protected
  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  @protected
  void setError(String? value) {
    _error = value;
    notifyListeners();
  }

  /// Swallow notifications that arrive after disposal (late async callbacks).
  @override
  void notifyListeners() {
    if (_disposed) return;
    super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
