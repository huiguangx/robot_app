import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_blockly/flutter_blockly.dart' hide Theme;
import 'package:provider/provider.dart';

import '../../../shared/utils/l10n_extension.dart';
import '../data/robot_blocks.dart';
import 'blocks_view_model.dart';

class BlocksScreen extends StatelessWidget {
  const BlocksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _BlocksBody();
  }
}

class _BlocksBody extends StatefulWidget {
  const _BlocksBody();

  @override
  State<_BlocksBody> createState() => _BlocksBodyState();
}

class _BlocksBodyState extends State<_BlocksBody> {
  bool _showJson = false;
  Map<String, dynamic>? _initialJson;
  Future<String>? _builtinBlocksScript;

  @override
  void initState() {
    super.initState();
    // Snapshot once: BlocklyEditorWidget rebuilds shouldn't re-seed the editor
    // mid-session, only when this screen is freshly mounted (e.g. after popping
    // back from another route).
    _initialJson = context.read<BlocksViewModel>().json;
    // flutter_blockly 1.6.0 bundles blockly_compressed.js but forgets
    // blocks_compressed.js, so Blockly's stock blocks (controls_if,
    // logic_compare, controls_repeat_ext, math_arithmetic, …) aren't
    // registered. Load it ourselves and feed it via `packages`, which is
    // appended after the official bundle but before our `script`.
    _builtinBlocksScript = rootBundle
        .loadString('packages/flutter_blockly/assets/blocks_compressed.js')
        .then((js) => '<script>$js</script>');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final vm = context.read<BlocksViewModel>();

    final config = BlocklyOptions.fromJson({
      'grid': {
        'spacing': 20,
        'length': 3,
        'colour': '#ccc',
        'snap': true,
      },
      'toolbox': RobotBlocks.toolbox(l10n),
      'trashcan': true,
      'zoom': {
        'controls': true,
        'wheel': true,
        'startScale': 1.0,
        'maxScale': 3,
        'minScale': 0.3,
        'scaleSpeed': 1.2,
      },
    });

    final defs = jsonEncode(RobotBlocks.definitions(l10n));
    final types = jsonEncode(
      RobotBlocks.definitions(l10n).map((b) => b['type']).toList(),
    );
    // BlocklyEditorWidget drops `script` into the page raw — `packages` already
    // gets <script> tags from html_render.dart's bundled assets, but `script`
    // does not. Without this wrapper the JSON definitions land as text in the
    // body and our custom block types never register.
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

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.blocksTitle),
        actions: [
          IconButton(
            tooltip: l10n.blocksJsonPreview,
            icon: Icon(_showJson ? Icons.code_off : Icons.code),
            onPressed: () => setState(() => _showJson = !_showJson),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<String>(
              future: _builtinBlocksScript,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text('blockly assets failed: ${snapshot.error}'),
                    ),
                  );
                }
                return BlocklyEditorWidget(
                  key: ValueKey(_initialJson),
                  workspaceConfiguration: config,
                  packages: snapshot.data,
                  script: injectScript,
                  initial: _initialJson,
                  onChange: (data) => vm.onWorkspaceChanged(data.json),
                  onError: (err) => debugPrint('[blockly] $err'),
                );
              },
            ),
          ),
          if (_showJson)
            _JsonPreviewPanel(onClose: () => setState(() => _showJson = false)),
        ],
      ),
    );
  }
}

class _JsonPreviewPanel extends StatelessWidget {
  const _JsonPreviewPanel({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<BlocksViewModel>();
    return _JsonPreview(
      json: vm.prettyJson,
      isEmpty: vm.isEmpty,
      onClose: onClose,
    );
  }
}

class _JsonPreview extends StatelessWidget {
  const _JsonPreview({
    required this.json,
    required this.isEmpty,
    required this.onClose,
  });

  final String json;
  final bool isEmpty;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final body = isEmpty ? '{}' : json;
    return Material(
      color: theme.colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.blocksJsonPreview,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                IconButton(
                  tooltip: MaterialLocalizations.of(context).copyButtonLabel,
                  icon: const Icon(Icons.copy, size: 18),
                  onPressed: () =>
                      Clipboard.setData(ClipboardData(text: body)),
                ),
                IconButton(
                  tooltip: MaterialLocalizations.of(context).closeButtonLabel,
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: onClose,
                ),
              ],
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 200),
              child: SingleChildScrollView(
                child: SelectableText(
                  body,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
