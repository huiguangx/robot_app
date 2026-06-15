import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Robot Controller'**
  String get appTitle;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Phone Login'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unregistered numbers will create an account automatically'**
  String get loginSubtitle;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get phoneHint;

  /// No description provided for @codeHint.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get codeHint;

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Get code'**
  String get sendCode;

  /// No description provided for @codeCountdown.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String codeCountdown(int seconds);

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get loginButton;

  /// No description provided for @skipLogin.
  ///
  /// In en, this message translates to:
  /// **'Skip login'**
  String get skipLogin;

  /// No description provided for @homeReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get homeReady;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'EN'**
  String get languageLabel;

  /// No description provided for @onboardingStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Meet your robot'**
  String get onboardingStep1Title;

  /// No description provided for @onboardingStep1Hint.
  ///
  /// In en, this message translates to:
  /// **'Place the robot on a flat surface and power it on.'**
  String get onboardingStep1Hint;

  /// No description provided for @onboardingStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Prepare to connect'**
  String get onboardingStep2Title;

  /// No description provided for @onboardingStep2Hint.
  ///
  /// In en, this message translates to:
  /// **'Make sure Bluetooth is enabled on your phone.'**
  String get onboardingStep2Hint;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Start connecting'**
  String get onboardingStart;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @stepIndicator.
  ///
  /// In en, this message translates to:
  /// **'{current}/{total}'**
  String stepIndicator(int current, int total);

  /// No description provided for @bluetoothTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect to Robot'**
  String get bluetoothTitle;

  /// No description provided for @bluetoothScanning.
  ///
  /// In en, this message translates to:
  /// **'Searching for nearby robots…'**
  String get bluetoothScanning;

  /// No description provided for @bluetoothFound.
  ///
  /// In en, this message translates to:
  /// **'Robot found'**
  String get bluetoothFound;

  /// No description provided for @bluetoothPair.
  ///
  /// In en, this message translates to:
  /// **'Pair'**
  String get bluetoothPair;

  /// No description provided for @bluetoothPairing.
  ///
  /// In en, this message translates to:
  /// **'Pairing…'**
  String get bluetoothPairing;

  /// No description provided for @bluetoothPaired.
  ///
  /// In en, this message translates to:
  /// **'Paired successfully'**
  String get bluetoothPaired;

  /// No description provided for @bluetoothPowerOn.
  ///
  /// In en, this message translates to:
  /// **'Power on robot'**
  String get bluetoothPowerOn;

  /// No description provided for @bluetoothPoweringOn.
  ///
  /// In en, this message translates to:
  /// **'Powering on…'**
  String get bluetoothPoweringOn;

  /// No description provided for @bluetoothPoweredOn.
  ///
  /// In en, this message translates to:
  /// **'Robot powered on'**
  String get bluetoothPoweredOn;

  /// No description provided for @bluetoothScanningHint.
  ///
  /// In en, this message translates to:
  /// **'Bring it close — I\'m listening for its hello'**
  String get bluetoothScanningHint;

  /// No description provided for @bluetoothFoundHint.
  ///
  /// In en, this message translates to:
  /// **'There you are ✨'**
  String get bluetoothFoundHint;

  /// No description provided for @bluetoothPairingHint.
  ///
  /// In en, this message translates to:
  /// **'Shaking hands, hold on a sec'**
  String get bluetoothPairingHint;

  /// No description provided for @bluetoothPairedHint.
  ///
  /// In en, this message translates to:
  /// **'We know each other now'**
  String get bluetoothPairedHint;

  /// No description provided for @bluetoothPoweringOnHint.
  ///
  /// In en, this message translates to:
  /// **'Waking up — it\'s stretching'**
  String get bluetoothPoweringOnHint;

  /// No description provided for @bluetoothPoweredOnHint.
  ///
  /// In en, this message translates to:
  /// **'Awake! Let\'s set up wi-fi next'**
  String get bluetoothPoweredOnHint;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGreetingMorning;

  /// No description provided for @homeGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGreetingAfternoon;

  /// No description provided for @homeGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGreetingEvening;

  /// No description provided for @homeMascotPrompt.
  ///
  /// In en, this message translates to:
  /// **'What feels fun today?'**
  String get homeMascotPrompt;

  /// No description provided for @homeStatusOnline.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get homeStatusOnline;

  /// No description provided for @homeStatusSimulated.
  ///
  /// In en, this message translates to:
  /// **'Simulated · not connected'**
  String get homeStatusSimulated;

  /// No description provided for @homeCardController.
  ///
  /// In en, this message translates to:
  /// **'Drive'**
  String get homeCardController;

  /// No description provided for @homeCardControllerHint.
  ///
  /// In en, this message translates to:
  /// **'Move it now'**
  String get homeCardControllerHint;

  /// No description provided for @homeCardBlocks.
  ///
  /// In en, this message translates to:
  /// **'Blocks'**
  String get homeCardBlocks;

  /// No description provided for @homeCardBlocksHint.
  ///
  /// In en, this message translates to:
  /// **'Plan some moves'**
  String get homeCardBlocksHint;

  /// No description provided for @wifiSendingHint.
  ///
  /// In en, this message translates to:
  /// **'Whispering wi-fi to your friend...'**
  String get wifiSendingHint;

  /// No description provided for @wifiSuccessHint.
  ///
  /// In en, this message translates to:
  /// **'Got it, all set'**
  String get wifiSuccessHint;

  /// No description provided for @wifiRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get wifiRetry;

  /// No description provided for @bluetoothContinue.
  ///
  /// In en, this message translates to:
  /// **'Configure Wi-Fi'**
  String get bluetoothContinue;

  /// No description provided for @wifiTitle.
  ///
  /// In en, this message translates to:
  /// **'Configure Wi-Fi'**
  String get wifiTitle;

  /// No description provided for @wifiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send Wi-Fi credentials to your robot'**
  String get wifiSubtitle;

  /// No description provided for @wifiSsidHint.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi name (SSID)'**
  String get wifiSsidHint;

  /// No description provided for @wifiPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi password'**
  String get wifiPasswordHint;

  /// No description provided for @wifiSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send to robot'**
  String get wifiSubmit;

  /// No description provided for @wifiSending.
  ///
  /// In en, this message translates to:
  /// **'Sending to robot…'**
  String get wifiSending;

  /// No description provided for @wifiSuccess.
  ///
  /// In en, this message translates to:
  /// **'Robot is online'**
  String get wifiSuccess;

  /// No description provided for @wifiFinish.
  ///
  /// In en, this message translates to:
  /// **'Enter app'**
  String get wifiFinish;

  /// No description provided for @wifiSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip Wi-Fi setup'**
  String get wifiSkip;

  /// No description provided for @controllerTitle.
  ///
  /// In en, this message translates to:
  /// **'Controller'**
  String get controllerTitle;

  /// No description provided for @controllerRotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get controllerRotate;

  /// No description provided for @controllerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap and hold to drive'**
  String get controllerSubtitle;

  /// No description provided for @controllerStatusIdle.
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get controllerStatusIdle;

  /// No description provided for @controllerStatusOffline.
  ///
  /// In en, this message translates to:
  /// **'Simulated'**
  String get controllerStatusOffline;

  /// No description provided for @dirUp.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get dirUp;

  /// No description provided for @dirDown.
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get dirDown;

  /// No description provided for @dirLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get dirLeft;

  /// No description provided for @dirRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get dirRight;

  /// No description provided for @actionEStop.
  ///
  /// In en, this message translates to:
  /// **'E-Stop'**
  String get actionEStop;

  /// No description provided for @actionHorn.
  ///
  /// In en, this message translates to:
  /// **'Horn'**
  String get actionHorn;

  /// No description provided for @actionLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get actionLight;

  /// No description provided for @actionPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get actionPhoto;

  /// No description provided for @controllerTabVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get controllerTabVideo;

  /// No description provided for @controllerTabAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get controllerTabAudio;

  /// No description provided for @controllerTabIntercom.
  ///
  /// In en, this message translates to:
  /// **'Talk'**
  String get controllerTabIntercom;

  /// No description provided for @controllerModeRemote.
  ///
  /// In en, this message translates to:
  /// **'Drive'**
  String get controllerModeRemote;

  /// No description provided for @controllerModeGuard.
  ///
  /// In en, this message translates to:
  /// **'Guard'**
  String get controllerModeGuard;

  /// No description provided for @controllerLatency.
  ///
  /// In en, this message translates to:
  /// **'Latency:{ms}ms'**
  String controllerLatency(int ms);

  /// No description provided for @controllerNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get controllerNetwork;

  /// No description provided for @controllerBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get controllerBattery;

  /// No description provided for @controllerTtsHint.
  ///
  /// In en, this message translates to:
  /// **'Type TTS'**
  String get controllerTtsHint;

  /// No description provided for @controllerHoldToTalk.
  ///
  /// In en, this message translates to:
  /// **'Hold to talk'**
  String get controllerHoldToTalk;

  /// No description provided for @controllerCamera.
  ///
  /// In en, this message translates to:
  /// **'Switch camera'**
  String get controllerCamera;

  /// No description provided for @controllerMicrophone.
  ///
  /// In en, this message translates to:
  /// **'Switch mic'**
  String get controllerMicrophone;

  /// No description provided for @controllerThumbnail.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get controllerThumbnail;

  /// No description provided for @controllerEmoji.
  ///
  /// In en, this message translates to:
  /// **'Emoji'**
  String get controllerEmoji;

  /// No description provided for @controllerTitlePortrait.
  ///
  /// In en, this message translates to:
  /// **'Motion Control'**
  String get controllerTitlePortrait;

  /// No description provided for @controllerOpenVideo.
  ///
  /// In en, this message translates to:
  /// **'Open video'**
  String get controllerOpenVideo;

  /// No description provided for @controllerCloseVideo.
  ///
  /// In en, this message translates to:
  /// **'Close video'**
  String get controllerCloseVideo;

  /// No description provided for @controllerStand.
  ///
  /// In en, this message translates to:
  /// **'Stand'**
  String get controllerStand;

  /// No description provided for @controllerCrouch.
  ///
  /// In en, this message translates to:
  /// **'Crouch'**
  String get controllerCrouch;

  /// No description provided for @controllerTurnLeft.
  ///
  /// In en, this message translates to:
  /// **'Turn left'**
  String get controllerTurnLeft;

  /// No description provided for @controllerTurnRight.
  ///
  /// In en, this message translates to:
  /// **'Turn right'**
  String get controllerTurnRight;

  /// No description provided for @controllerStow.
  ///
  /// In en, this message translates to:
  /// **'Stow'**
  String get controllerStow;

  /// No description provided for @controllerEStop.
  ///
  /// In en, this message translates to:
  /// **'E-Stop'**
  String get controllerEStop;

  /// No description provided for @controllerActionLibrary.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get controllerActionLibrary;

  /// No description provided for @controllerRotateScreen.
  ///
  /// In en, this message translates to:
  /// **'Rotate screen'**
  String get controllerRotateScreen;

  /// No description provided for @blocksTitle.
  ///
  /// In en, this message translates to:
  /// **'Action Editor'**
  String get blocksTitle;

  /// No description provided for @blocksClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get blocksClear;

  /// No description provided for @blocksRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get blocksRun;

  /// No description provided for @blocksJsonPreview.
  ///
  /// In en, this message translates to:
  /// **'JSON preview'**
  String get blocksJsonPreview;

  /// No description provided for @blockCatRobot.
  ///
  /// In en, this message translates to:
  /// **'Robot'**
  String get blockCatRobot;

  /// No description provided for @blockCatLogic.
  ///
  /// In en, this message translates to:
  /// **'Logic'**
  String get blockCatLogic;

  /// No description provided for @blockCatLoops.
  ///
  /// In en, this message translates to:
  /// **'Loops'**
  String get blockCatLoops;

  /// No description provided for @blockCatMath.
  ///
  /// In en, this message translates to:
  /// **'Math'**
  String get blockCatMath;

  /// No description provided for @blockCatVariables.
  ///
  /// In en, this message translates to:
  /// **'Variables'**
  String get blockCatVariables;

  /// No description provided for @blockMoveForward.
  ///
  /// In en, this message translates to:
  /// **'Move forward %1 ms'**
  String get blockMoveForward;

  /// No description provided for @blockMoveBackward.
  ///
  /// In en, this message translates to:
  /// **'Move backward %1 ms'**
  String get blockMoveBackward;

  /// No description provided for @blockTurnLeft.
  ///
  /// In en, this message translates to:
  /// **'Turn left %1°'**
  String get blockTurnLeft;

  /// No description provided for @blockTurnRight.
  ///
  /// In en, this message translates to:
  /// **'Turn right %1°'**
  String get blockTurnRight;

  /// No description provided for @blockStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get blockStop;

  /// No description provided for @blockWait.
  ///
  /// In en, this message translates to:
  /// **'Wait %1 ms'**
  String get blockWait;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get tabExplore;

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get tabProfile;

  /// No description provided for @homeRobotName.
  ///
  /// In en, this message translates to:
  /// **'Jona\'s robot'**
  String get homeRobotName;

  /// No description provided for @homeRobotEndurance.
  ///
  /// In en, this message translates to:
  /// **'{minutes}min left'**
  String homeRobotEndurance(int minutes);

  /// No description provided for @homeMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get homeMessages;

  /// No description provided for @homeAvatarPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Avatar'**
  String get homeAvatarPlaceholder;

  /// No description provided for @homeAvatarGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hi~'**
  String get homeAvatarGreeting;

  /// No description provided for @homeGrowthCompanion.
  ///
  /// In en, this message translates to:
  /// **'Growth companion'**
  String get homeGrowthCompanion;

  /// No description provided for @homeRemoteGuard.
  ///
  /// In en, this message translates to:
  /// **'Remote guard'**
  String get homeRemoteGuard;

  /// No description provided for @homeMotionControl.
  ///
  /// In en, this message translates to:
  /// **'Motion control'**
  String get homeMotionControl;

  /// No description provided for @homeMoreComing.
  ///
  /// In en, this message translates to:
  /// **'More coming soon~'**
  String get homeMoreComing;

  /// No description provided for @homeBatteryShort.
  ///
  /// In en, this message translates to:
  /// **'{percent}'**
  String homeBatteryShort(int percent);

  /// No description provided for @exploreTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get exploreTitle;

  /// No description provided for @exploreSectionCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get exploreSectionCommunity;

  /// No description provided for @exploreSectionTutorial.
  ///
  /// In en, this message translates to:
  /// **'Tutorials'**
  String get exploreSectionTutorial;

  /// No description provided for @exploreSectionMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get exploreSectionMore;

  /// No description provided for @exploreFeatureManualTeach.
  ///
  /// In en, this message translates to:
  /// **'Manual teach'**
  String get exploreFeatureManualTeach;

  /// No description provided for @exploreFeatureCodeCat.
  ///
  /// In en, this message translates to:
  /// **'CodeCat'**
  String get exploreFeatureCodeCat;

  /// No description provided for @exploreFeatureMusic.
  ///
  /// In en, this message translates to:
  /// **'Music player'**
  String get exploreFeatureMusic;

  /// No description provided for @exploreFeatureAbc.
  ///
  /// In en, this message translates to:
  /// **'ABC'**
  String get exploreFeatureAbc;

  /// No description provided for @exploreFeatureAlbum.
  ///
  /// In en, this message translates to:
  /// **'My album'**
  String get exploreFeatureAlbum;

  /// No description provided for @profileComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Profile · coming soon'**
  String get profileComingSoon;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
