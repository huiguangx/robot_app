import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_blockly/flutter_blockly.dart' hide Theme;
import 'package:flutter_blockly/flutter_blockly.dart' as fb show Theme;
import 'package:provider/provider.dart';

import '../../../shared/utils/app_logger.dart';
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

    // Theme is built via the named constructor (not `Theme.fromJson`) because
    // flutter_blockly 1.6.0's fromJson doesn't recursively cast nested
    // `componentStyles` / `blockStyles` maps and crashes at runtime.
    //
    // Built-in blocks (controls_if, math_number, variables, …) reference
    // *named* styles like `logic_blocks` rather than raw hex colours. Without
    // those entries Zelos falls back to a dark-grey block. We define the full
    // Codemao-style palette here so every block — custom robot blocks AND the
    // stdlib ones — picks up the same look.
    BlocklyBlockStyle s(String primary, String secondary, String tertiary) =>
        BlocklyBlockStyle(
          colourPrimary: primary,
          colourSecondary: secondary,
          colourTertiary: tertiary,
          hat: '',
        );

    final theme = fb.Theme(
      name: 'codemao',
      base: fb.Theme(name: 'zelos'),
      blockStyles: {
        // Robot custom blocks.
        'robot_motion_blocks': s('#4C97FF', '#4280D7', '#3373CC'),
        'robot_turn_blocks': s('#FF8C1A', '#FF8000', '#DB6E00'),
        'robot_stop_blocks': s('#FF5C5C', '#E64545', '#CC3333'),
        'robot_wait_blocks': s('#9966FF', '#855CD6', '#774DCB'),
        // Built-in stdlib blocks.
        'logic_blocks': s('#FFAB19', '#EC9C13', '#CF8B17'),
        'loop_blocks': s('#59C059', '#46B946', '#389438'),
        'math_blocks': s('#59C059', '#46B946', '#389438'),
        'variable_blocks': s('#FF6680', '#FF4D6A', '#DC3A5B'),
        'variable_dynamic_blocks': s('#FF6680', '#FF4D6A', '#DC3A5B'),
        'procedure_blocks': s('#FF6680', '#FF4D6A', '#DC3A5B'),
        'text_blocks': s('#5CB1D6', '#47A8D1', '#2E8EB8'),
        'list_blocks': s('#9966FF', '#855CD6', '#774DCB'),
        'colour_blocks': s('#CF63CF', '#C94FC9', '#BD42BD'),
        'hat_blocks': s('#4C97FF', '#4280D7', '#3373CC'),
      },
      categoryStyles: {
        'robot_category': BlocklyCategoryStyle(colour: '#4C97FF'),
        'logic_category': BlocklyCategoryStyle(colour: '#FFAB19'),
        'loop_category': BlocklyCategoryStyle(colour: '#59C059'),
        'math_category': BlocklyCategoryStyle(colour: '#59C059'),
        'variable_category': BlocklyCategoryStyle(colour: '#FF6680'),
      },
      componentStyles: const BlocklyComponentStyle(
        workspaceBackgroundColour: '#F5F7FB',
        toolboxBackgroundColour: '#FFFFFF',
        toolboxForegroundColour: '#3D4F6B',
        flyoutBackgroundColour: '#EEF2F8',
        flyoutForegroundColour: '#3D4F6B',
        flyoutOpacity: 1,
        scrollbarColour: '#C4CCDA',
        insertionMarkerColour: '#FFC83D',
        insertionMarkerOpacity: 0.4,
        cursorColour: '#FFC83D',
      ),
      fontStyle: const BlocklyFontStyle(
        family: 'sans-serif',
        weight: 'bold',
        size: 14,
      ),
    );

    final config = BlocklyOptions(
      renderer: 'zelos',
      theme: theme,
      grid: GridOptions.fromJson(const {
        'spacing': 20,
        'length': 3,
        'colour': '#E4ECF7',
        'snap': true,
      }),
      toolbox: ToolboxInfo.fromJson(RobotBlocks.toolbox(l10n)),
      trashcan: true,
      zoom: ZoomOptions.fromJson(const {
        'controls': true,
        'wheel': true,
        'startScale': 1.0,
        'maxScale': 3,
        'minScale': 0.3,
        'scaleSpeed': 1.2,
      }),
    );

    final defs = jsonEncode(RobotBlocks.definitions(l10n));
    final types = jsonEncode(
      RobotBlocks.definitions(l10n).map((b) => b['type']).toList(),
    );
    // BlocklyEditorWidget drops `script` into the page raw — `packages` already
    // gets <script> tags from html_render.dart's bundled assets, but `script`
    // does not. Without this wrapper the JSON definitions land as text in the
    // body and our custom block types never register.
    //
    // The <style> block does two visual things on top of the Zelos theme:
    //
    // 1. Strokes the empty value slots — Zelos renders each as an SVG
    //    `.blocklyOutlinePath` and sets only its fill (= colourTertiary),
    //    never a stroke, so the holes read flat. A thin dark stroke gives
    //    them a defined edge ("分明感") on every block colour.
    //
    // 2. Lifts blocks off the workspace with a soft drop-shadow per-block
    //    so the editor reads less like a flat IDE and more like Scratch /
    //    编程猫 — slabs with depth instead of stickers.
    //    - Targets `g.blocklyDraggable > path.blocklyPath` (the main body
    //      path only), not the parent `<g>`, so nested child blocks don't
    //      get compounded filters.
    //    - Soft blur (3px) instead of a hard 1px hard offset so vertically
    //      stacked blocks don't show a banded seam between them — the soft
    //      shadow just deepens at contact and reads as layering.
    //    - Applied in both `.blocklyBlockCanvas` (workspace) and
    //      `.blocklyFlyout` (toolbox drawer) so blocks look 3D before they're
    //      even dragged out.
    //    - Filter colour is a cool blue-grey (#142846) instead of pure black
    //      to sit better against the cream/blue workspace background.
    final injectScript = '''
<style>
.blocklyOutlinePath {
  stroke: rgba(0, 0, 0, 0.28);
  stroke-width: 1.5px;
}
.blocklyBlockCanvas g.blocklyDraggable > path.blocklyPath,
.blocklyFlyout g.blocklyDraggable > path.blocklyPath {
  filter: drop-shadow(0 2px 3px rgba(20, 40, 70, 0.22));
}
</style>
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
                  onError: (err) => log.w('[blockly] $err', category: 'blocks'),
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
