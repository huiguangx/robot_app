import 'dart:convert';

import '../../../shared/utils/base_view_model.dart';

class BlocksViewModel extends BaseViewModel {
  Map<String, dynamic>? _json;
  String _pretty = '';

  /// Latest workspace state, formatted JSON for the on-screen preview.
  String get prettyJson => _pretty;

  /// Raw JSON map — used when wiring up gRPC dispatch later.
  Map<String, dynamic>? get json => _json;

  bool get isEmpty => _json == null ||
      (_json!['blocks'] is Map &&
          ((_json!['blocks'] as Map)['blocks'] as List?)?.isEmpty == true);

  void onWorkspaceChanged(Map<String, dynamic>? json) {
    _json = json;
    _pretty = json == null
        ? ''
        : const JsonEncoder.withIndent('  ').convert(json);
    notifyListeners();
  }

  /// Clear the workspace state (called when leaving the blocks screen)
  void clear() {
    _json = null;
    _pretty = '';
    notifyListeners();
  }
}
