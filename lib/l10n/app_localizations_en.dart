// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Robot Controller';

  @override
  String get loginTitle => 'Phone Login';

  @override
  String get loginSubtitle =>
      'Unregistered numbers will create an account automatically';

  @override
  String get phoneHint => 'Enter phone number';

  @override
  String get codeHint => 'Verification code';

  @override
  String get sendCode => 'Get code';

  @override
  String codeCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get loginButton => 'Log in';

  @override
  String get skipLogin => 'Skip login';

  @override
  String get homeReady => 'Ready';

  @override
  String get languageLabel => 'EN';

  @override
  String get onboardingStep1Title => 'Meet your robot';

  @override
  String get onboardingStep1Hint =>
      'Place the robot on a flat surface and power it on.';

  @override
  String get onboardingStep2Title => 'Prepare to connect';

  @override
  String get onboardingStep2Hint =>
      'Make sure Bluetooth is enabled on your phone.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Start connecting';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String stepIndicator(int current, int total) {
    return '$current/$total';
  }

  @override
  String get bluetoothTitle => 'Connect to Robot';

  @override
  String get bluetoothScanning => 'Searching for nearby robots…';

  @override
  String get bluetoothFound => 'Robot found';

  @override
  String get bluetoothPair => 'Pair';

  @override
  String get bluetoothPairing => 'Pairing…';

  @override
  String get bluetoothPaired => 'Paired successfully';

  @override
  String get bluetoothPowerOn => 'Power on robot';

  @override
  String get bluetoothPoweringOn => 'Powering on…';

  @override
  String get bluetoothPoweredOn => 'Robot powered on';

  @override
  String get bluetoothContinue => 'Configure Wi-Fi';

  @override
  String get wifiTitle => 'Configure Wi-Fi';

  @override
  String get wifiSubtitle => 'Send Wi-Fi credentials to your robot';

  @override
  String get wifiSsidHint => 'Wi-Fi name (SSID)';

  @override
  String get wifiPasswordHint => 'Wi-Fi password';

  @override
  String get wifiSubmit => 'Send to robot';

  @override
  String get wifiSending => 'Sending to robot…';

  @override
  String get wifiSuccess => 'Robot is online';

  @override
  String get wifiFinish => 'Enter app';

  @override
  String get wifiSkip => 'Skip Wi-Fi setup';

  @override
  String get controllerTitle => 'Controller';

  @override
  String get controllerRotate => 'Rotate';

  @override
  String get controllerSubtitle => 'Tap and hold to drive';

  @override
  String get controllerStatusIdle => 'Idle';

  @override
  String get controllerStatusOffline => 'Simulated';

  @override
  String get dirUp => 'Up';

  @override
  String get dirDown => 'Down';

  @override
  String get dirLeft => 'Left';

  @override
  String get dirRight => 'Right';

  @override
  String get actionEStop => 'E-Stop';

  @override
  String get actionHorn => 'Horn';

  @override
  String get actionLight => 'Light';

  @override
  String get actionPhoto => 'Photo';

  @override
  String get blocksTitle => 'Action Editor';

  @override
  String get blocksClear => 'Clear';

  @override
  String get blocksRun => 'Run';

  @override
  String get blocksJsonPreview => 'JSON preview';

  @override
  String get blockCatRobot => 'Robot';

  @override
  String get blockCatLogic => 'Logic';

  @override
  String get blockCatLoops => 'Loops';

  @override
  String get blockCatMath => 'Math';

  @override
  String get blockCatVariables => 'Variables';

  @override
  String get blockMoveForward => 'Move forward %1 ms';

  @override
  String get blockMoveBackward => 'Move backward %1 ms';

  @override
  String get blockTurnLeft => 'Turn left %1°';

  @override
  String get blockTurnRight => 'Turn right %1°';

  @override
  String get blockStop => 'Stop';

  @override
  String get blockWait => 'Wait %1 ms';
}
