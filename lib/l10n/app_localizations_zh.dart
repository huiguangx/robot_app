// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '机器人控制器';

  @override
  String get loginTitle => '手机号登录';

  @override
  String get loginSubtitle => '未注册的手机号将自动创建账号';

  @override
  String get phoneHint => '请输入手机号';

  @override
  String get codeHint => '验证码';

  @override
  String get sendCode => '获取验证码';

  @override
  String codeCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get loginButton => '登录';

  @override
  String get skipLogin => '跳过登录';

  @override
  String get homeReady => '就绪';

  @override
  String get languageLabel => '中';

  @override
  String get onboardingStep1Title => '认识你的机器人';

  @override
  String get onboardingStep1Hint => '将机器人放在平整表面并开机。';

  @override
  String get onboardingStep2Title => '准备连接';

  @override
  String get onboardingStep2Hint => '请确保手机已开启蓝牙。';

  @override
  String get onboardingNext => '下一步';

  @override
  String get onboardingStart => '开始连接';

  @override
  String get onboardingSkip => '跳过';

  @override
  String stepIndicator(int current, int total) {
    return '$current/$total';
  }

  @override
  String get bluetoothTitle => '连接机器人';

  @override
  String get bluetoothScanning => '正在搜索附近的机器人…';

  @override
  String get bluetoothFound => '已发现机器人';

  @override
  String get bluetoothPair => '配对';

  @override
  String get bluetoothPairing => '配对中…';

  @override
  String get bluetoothPaired => '配对成功';

  @override
  String get bluetoothPowerOn => '上电';

  @override
  String get bluetoothPoweringOn => '上电中…';

  @override
  String get bluetoothPoweredOn => '机器人已上电';

  @override
  String get bluetoothScanningHint => '把它放在你身边,我在认它...';

  @override
  String get bluetoothFoundHint => '看到你的小伙伴了 ✨';

  @override
  String get bluetoothPairingHint => '正在握手,稍等一下下';

  @override
  String get bluetoothPairedHint => '我们已经认识彼此了';

  @override
  String get bluetoothPoweringOnHint => '唤醒中,它正在伸懒腰...';

  @override
  String get bluetoothPoweredOnHint => '醒啦,接下来配个网吧';

  @override
  String get homeGreetingMorning => '早安';

  @override
  String get homeGreetingAfternoon => '下午好';

  @override
  String get homeGreetingEvening => '晚上好';

  @override
  String get homeMascotPrompt => '今天想玩点什么?';

  @override
  String get homeStatusOnline => '已连接';

  @override
  String get homeStatusSimulated => '模拟模式 · 暂未连接';

  @override
  String get homeCardController => '操控';

  @override
  String get homeCardControllerHint => '现在动一下';

  @override
  String get homeCardBlocks => '积木';

  @override
  String get homeCardBlocksHint => '编一段动作';

  @override
  String get wifiSendingHint => '正在把 wifi 念给小蛋听...';

  @override
  String get wifiSuccessHint => '我已经记住啦';

  @override
  String get wifiRetry => '再试一次';

  @override
  String get bluetoothContinue => '配置网络';

  @override
  String get wifiTitle => '配置 Wi-Fi';

  @override
  String get wifiSubtitle => '向机器人发送 Wi-Fi 凭据';

  @override
  String get wifiSsidHint => 'Wi-Fi 名称 (SSID)';

  @override
  String get wifiPasswordHint => 'Wi-Fi 密码';

  @override
  String get wifiSubmit => '发送到机器人';

  @override
  String get wifiSending => '正在发送到机器人…';

  @override
  String get wifiSuccess => '机器人已上线';

  @override
  String get wifiFinish => '进入应用';

  @override
  String get wifiSkip => '跳过配网';

  @override
  String get controllerTitle => '控制器';

  @override
  String get controllerRotate => '切换方向';

  @override
  String get controllerSubtitle => '按住方向键操控';

  @override
  String get controllerStatusIdle => '待机';

  @override
  String get controllerStatusOffline => '模拟模式';

  @override
  String get dirUp => '上';

  @override
  String get dirDown => '下';

  @override
  String get dirLeft => '左';

  @override
  String get dirRight => '右';

  @override
  String get actionEStop => '急停';

  @override
  String get actionHorn => '喇叭';

  @override
  String get actionLight => '灯光';

  @override
  String get actionPhoto => '拍照';

  @override
  String get controllerTabVideo => '画面';

  @override
  String get controllerTabAudio => '收音';

  @override
  String get controllerTabIntercom => '对讲';

  @override
  String get controllerModeRemote => '远控';

  @override
  String get controllerModeGuard => '守护';

  @override
  String controllerLatency(int ms) {
    return '延迟:${ms}ms';
  }

  @override
  String get controllerNetwork => '网络状态';

  @override
  String get controllerBattery => '电量';

  @override
  String get controllerTtsHint => '输入TTS';

  @override
  String get controllerHoldToTalk => '按住说话';

  @override
  String get controllerCamera => '切换相机';

  @override
  String get controllerMicrophone => '切换麦克风';

  @override
  String get controllerThumbnail => '近期画面';

  @override
  String get controllerEmoji => '表情';

  @override
  String get controllerTitlePortrait => '运动控制';

  @override
  String get controllerOpenVideo => '打开画面';

  @override
  String get controllerCloseVideo => '关闭画面';

  @override
  String get controllerStand => '站';

  @override
  String get controllerCrouch => '蹲';

  @override
  String get controllerTurnLeft => '左转';

  @override
  String get controllerTurnRight => '右转';

  @override
  String get controllerStow => '收纳';

  @override
  String get controllerEStop => '急停';

  @override
  String get controllerActionLibrary => '动作库';

  @override
  String get controllerRotateScreen => '旋转屏幕';

  @override
  String get blocksTitle => '动作编排';

  @override
  String get blocksClear => '清空';

  @override
  String get blocksRun => '运行';

  @override
  String get blocksJsonPreview => 'JSON 预览';

  @override
  String get blockCatRobot => '机器人';

  @override
  String get blockCatLogic => '逻辑';

  @override
  String get blockCatLoops => '循环';

  @override
  String get blockCatMath => '数学';

  @override
  String get blockCatVariables => '变量';

  @override
  String get blockMoveForward => '前进 %1 毫秒';

  @override
  String get blockMoveBackward => '后退 %1 毫秒';

  @override
  String get blockTurnLeft => '左转 %1 度';

  @override
  String get blockTurnRight => '右转 %1 度';

  @override
  String get blockStop => '停止';

  @override
  String get blockWait => '等待 %1 毫秒';

  @override
  String get tabHome => '首页';

  @override
  String get tabExplore => '探索';

  @override
  String get tabProfile => '我的';

  @override
  String get homeRobotName => 'Jona的机器人';

  @override
  String homeRobotEndurance(int minutes) {
    return '可续航:${minutes}min';
  }

  @override
  String get homeMessages => '消息';

  @override
  String get homeAvatarPlaceholder => '虚拟形象';

  @override
  String get homeAvatarGreeting => 'Hi~你好';

  @override
  String get homeGrowthCompanion => '成长陪伴';

  @override
  String get homeRemoteGuard => '远程守护';

  @override
  String get homeMotionControl => '运动控制';

  @override
  String get homeMoreComing => '更多功能敬请期待~';

  @override
  String homeBatteryShort(int percent) {
    return '$percent';
  }

  @override
  String get exploreTitle => '探索';

  @override
  String get exploreSectionCommunity => '社区';

  @override
  String get exploreSectionTutorial => '教学';

  @override
  String get exploreSectionMore => '更多功能';

  @override
  String get exploreFeatureManualTeach => '手动示教';

  @override
  String get exploreFeatureCodeCat => '编程猫';

  @override
  String get exploreFeatureMusic => '音乐播放器';

  @override
  String get exploreFeatureAbc => 'ABC';

  @override
  String get exploreFeatureAlbum => '我的相册';

  @override
  String get profileComingSoon => '我的 · 即将到来';
}
