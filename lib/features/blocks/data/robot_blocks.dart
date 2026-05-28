import '../../../l10n/app_localizations.dart';

/// Blockly toolbox + custom block definitions for robot action authoring.
///
/// All block defs follow Blockly's JSON DSL: https://developers.google.com/blockly/guides/create-custom-blocks/define-blocks
///
/// `%1` placeholders in the `message0` field are wired to the `args0` slots.
/// Block colors loosely match the action-button palette in the controller.
abstract final class RobotBlocks {
  static const _colorMove = 210; // blue
  static const _colorTurn = 30; // orange
  static const _colorStop = 0; // red
  static const _colorTime = 160; // teal

  /// Custom block JSON definitions. Pass to `BlocklyOptions.blocks`.
  static List<Map<String, dynamic>> definitions(AppLocalizations l10n) => [
        {
          'type': 'robot_move_forward',
          'message0': l10n.blockMoveForward,
          'args0': [
            {
              'type': 'field_number',
              'name': 'DURATION_MS',
              'value': 1000,
              'min': 0,
            },
          ],
          'previousStatement': null,
          'nextStatement': null,
          'colour': _colorMove,
        },
        {
          'type': 'robot_move_backward',
          'message0': l10n.blockMoveBackward,
          'args0': [
            {
              'type': 'field_number',
              'name': 'DURATION_MS',
              'value': 1000,
              'min': 0,
            },
          ],
          'previousStatement': null,
          'nextStatement': null,
          'colour': _colorMove,
        },
        {
          'type': 'robot_turn_left',
          'message0': l10n.blockTurnLeft,
          'args0': [
            {
              'type': 'field_number',
              'name': 'DEG',
              'value': 90,
              'min': 0,
              'max': 360,
            },
          ],
          'previousStatement': null,
          'nextStatement': null,
          'colour': _colorTurn,
        },
        {
          'type': 'robot_turn_right',
          'message0': l10n.blockTurnRight,
          'args0': [
            {
              'type': 'field_number',
              'name': 'DEG',
              'value': 90,
              'min': 0,
              'max': 360,
            },
          ],
          'previousStatement': null,
          'nextStatement': null,
          'colour': _colorTurn,
        },
        {
          'type': 'robot_stop',
          'message0': l10n.blockStop,
          'previousStatement': null,
          'nextStatement': null,
          'colour': _colorStop,
        },
        {
          'type': 'robot_wait',
          'message0': l10n.blockWait,
          'args0': [
            {
              'type': 'field_number',
              'name': 'DURATION_MS',
              'value': 500,
              'min': 0,
            },
          ],
          'previousStatement': null,
          'nextStatement': null,
          'colour': _colorTime,
        },
      ];

  /// Toolbox JSON. Robot category first, then Blockly's built-in logic / loops
  /// / math / variables so power users can express conditionals + counters.
  static Map<String, dynamic> toolbox(AppLocalizations l10n) => {
        'kind': 'categoryToolbox',
        'contents': [
          {
            'kind': 'category',
            'name': l10n.blockCatRobot,
            'colour': '210',
            'contents': [
              {'kind': 'block', 'type': 'robot_move_forward'},
              {'kind': 'block', 'type': 'robot_move_backward'},
              {'kind': 'block', 'type': 'robot_turn_left'},
              {'kind': 'block', 'type': 'robot_turn_right'},
              {'kind': 'block', 'type': 'robot_stop'},
              {'kind': 'block', 'type': 'robot_wait'},
            ],
          },
          {
            'kind': 'category',
            'name': l10n.blockCatLogic,
            'colour': '210',
            'contents': [
              {'kind': 'block', 'type': 'controls_if'},
              {'kind': 'block', 'type': 'logic_compare'},
              {'kind': 'block', 'type': 'logic_operation'},
              {'kind': 'block', 'type': 'logic_negate'},
              {'kind': 'block', 'type': 'logic_boolean'},
            ],
          },
          {
            'kind': 'category',
            'name': l10n.blockCatLoops,
            'colour': '120',
            'contents': [
              {'kind': 'block', 'type': 'controls_repeat_ext'},
              {'kind': 'block', 'type': 'controls_whileUntil'},
              {'kind': 'block', 'type': 'controls_for'},
            ],
          },
          {
            'kind': 'category',
            'name': l10n.blockCatMath,
            'colour': '230',
            'contents': [
              {'kind': 'block', 'type': 'math_number'},
              {'kind': 'block', 'type': 'math_arithmetic'},
              {'kind': 'block', 'type': 'math_random_int'},
            ],
          },
          {
            'kind': 'category',
            'name': l10n.blockCatVariables,
            'colour': '330',
            'custom': 'VARIABLE',
          },
        ],
      };
}
