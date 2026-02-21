// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get annoymousName => '张三';

  @override
  String get counterAppBarTitle => '计数器';

  @override
  String greeting(String name) {
    return '你好，$name!';
  }

  @override
  String get login => '登录';

  @override
  String get welcomeTo => '欢迎来到';

  @override
  String get walkwing => 'WalkWing';

  @override
  String get continueWithLine => '使用 Line 继续';

  @override
  String get continueWithGoogle => '使用 Google 继续';

  @override
  String get continueWithApple => '使用 Apple 继续';

  @override
  String get signUp => '注册';

  @override
  String get failedToLogin => '登录失败';

  @override
  String get email => '邮箱';

  @override
  String get enterYourEmail => '请输入您的邮箱';

  @override
  String get password => '密码';

  @override
  String get enterYourPassword => '请输入您的密码';

  @override
  String get confirmPassword => '确认密码';

  @override
  String get enterYourPasswordAgain => '请再次输入您的密码';

  @override
  String get passwordsDoNotMatch => '密码不匹配';

  @override
  String get settings => '设置';

  @override
  String get changeLanguages => '更改语言';

  @override
  String get notifications => '通知';

  @override
  String get termsAndConditions => '条款与条件';

  @override
  String get cancel => '取消';

  @override
  String get success => '成功';

  @override
  String get empty => '空';

  @override
  String get badge => '徽章';

  @override
  String get registration => '注册';

  @override
  String get account => '账户';

  @override
  String get personal => '个人信息';

  @override
  String get review => '审核';

  @override
  String get back => '返回';

  @override
  String get next => '下一步';

  @override
  String get submit => '提交';

  @override
  String get submitting => '提交中...';

  @override
  String get username => '用户名';

  @override
  String get enterYourUsername => '请输入您的用户名';

  @override
  String get firstName => '名字';

  @override
  String get enterYourFirstName => '请输入您的名字';

  @override
  String get lastName => '姓氏';

  @override
  String get enterYourLastName => '请输入您的姓氏';

  @override
  String get phoneNumber => '电话号码';

  @override
  String get enterYourPhoneNumber => '请输入您的电话号码';

  @override
  String get country => '国家';

  @override
  String get searchCountry => '搜索国家';

  @override
  String get province => '省份';

  @override
  String get district => '地区';

  @override
  String get subdistrict => '子地区';

  @override
  String get zipCode => '邮政编码';

  @override
  String get address => '地址';

  @override
  String get enterYourFullAddress => '请输入您的完整地址';

  @override
  String get gender => '性别';

  @override
  String get selectGender => '选择性别';

  @override
  String get birthDate => '出生日期';

  @override
  String get birthDateMustBeInThePast => '出生日期必须是过去的日期';

  @override
  String get passwordMustHaveDigitUppercaseAndLowercase =>
      '密码必须包含数字、大写字母和小写字母。长度大于8个字符';

  @override
  String get successfullyRegistered => '注册成功';

  @override
  String get continueToOtpVerification => '继续OTP验证';

  @override
  String get failedToRegister => '注册失败';

  @override
  String get history => '历史记录';

  @override
  String get filterByDate => '按日期筛选';

  @override
  String get carbonPoints => '碳积分';

  @override
  String get received => '已收到';

  @override
  String get home => '首页';

  @override
  String get campaigns => '活动';

  @override
  String get challenges => '挑战';

  @override
  String get gashapons => '扭蛋';

  @override
  String get shops => '商店';

  @override
  String get failedToLoadProfileData => '加载个人资料数据失败';

  @override
  String get failedToCaptureImage => '拍摄图片失败';

  @override
  String get failedToSelectImage => '选择图片失败';

  @override
  String get profilePictureUpdatedSuccessfully => '头像更新成功';

  @override
  String get failedToUpdateProfilePicture => '更新头像失败';

  @override
  String get failedToUploadProfilePicture => '上传头像失败';

  @override
  String get profilePictureRemovedSuccessfully => '头像移除成功';

  @override
  String get failedToRemoveProfilePicture => '移除头像失败';

  @override
  String get passwordChangedSuccessfully => '密码更改成功';

  @override
  String get failedToChangePassword => '更改密码失败';

  @override
  String get displayBadgesUpdatedSuccessfully => '显示徽章更新成功';

  @override
  String get failedToUpdateDisplayBadges => '更新显示徽章失败';

  @override
  String get failedToLogout => '退出登录失败';

  @override
  String get formIsNotInitializedProperly => '表单未正确初始化';

  @override
  String get validationError => '验证错误';

  @override
  String get pleaseFixTheErrorsInTheFormBeforeSaving => '请在保存前修复表单中的错误';

  @override
  String get addressInformationUpdatedSuccessfully => '地址信息更新成功';

  @override
  String get failedToUpdateAddressInformation => '更新地址信息失败';

  @override
  String get anUnexpectedErrorOccurred => '发生意外错误';

  @override
  String get accountInformationUpdatedSuccessfully => '账户信息更新成功';

  @override
  String get failedToUpdateAccountInformation => '更新账户信息失败';

  @override
  String get failedToRequestToRedeemItem => '请求兑换物品失败';

  @override
  String get failedToRequestToShipItem => '请求发货物品失败';

  @override
  String get notificationsEnabledSuccessfully => '通知启用成功';

  @override
  String get notificationsDisabledSuccessfully => '通知禁用成功';

  @override
  String get thisLanguageWillBeAvailableSoon => '此语言即将推出';

  @override
  String get languageChangedSuccessfully => '语言更改成功';

  @override
  String get failedToChangeLanguage => '更改语言失败';

  @override
  String get selectTag => '选择标签';

  @override
  String get selectAvailableTag => '选择可用标签';

  @override
  String get tagName => '标签名称';

  @override
  String get save => '保存';

  @override
  String get failedToLoadAvailableTags => '加载可用标签失败';

  @override
  String get pleaseSelectATag => '请选择一个标签';

  @override
  String get tagUpdatedSuccessfully => '标签更新成功';

  @override
  String get failedToUpdateTag => '更新标签失败';

  @override
  String get requiredFieldMarker => ' *';

  @override
  String get pointsClaimed => '积分已领取!';

  @override
  String get congratulations => '恭喜!!';

  @override
  String get youveReceived => '您已获得';

  @override
  String get wwPoints => '\$WW 积分';

  @override
  String get backToHomepage => '返回首页';

  @override
  String get claimFailed => '领取失败';

  @override
  String welcomeUser(String username) {
    return '欢迎 $username';
  }

  @override
  String get otp => 'OTP';

  @override
  String get todaysSteps => '今日步数';

  @override
  String get canBeConvertedInto => '可转换为';

  @override
  String get steps => '步';

  @override
  String get didYouReceivedYourPointsToday => '您今天收到积分了吗?';

  @override
  String get claimYourPoints => '领取您的积分';

  @override
  String get missedADayClaimPastPoints => '错过了一天? 领取过去的积分';

  @override
  String get claimMissed => '补领';

  @override
  String get dailyCarbonReduction => '每日碳减排 (g)';

  @override
  String get caloriesBurnedToday => '今日燃烧卡路里 (Cal)';

  @override
  String get highlightChallenges => '重点挑战';

  @override
  String get challengeName => '挑战名称';

  @override
  String get dontMissOutClaimYourPoints => '不要错过! 领取您的积分,\n过去3天';

  @override
  String get stepWalked => '步行步数';

  @override
  String get claimed => '已领取';

  @override
  String get willReceived => '将获得';

  @override
  String get wwPoint => 'WW积分';

  @override
  String get cannotConvertToWwPoint => '无法转换为WW积分';

  @override
  String get profile => '个人资料';

  @override
  String get joinHistory => '参与历史';

  @override
  String get addBadge => '添加徽章';

  @override
  String get totalSteps => '总步数';

  @override
  String get accountInformation => '账户信息';

  @override
  String get name => '姓名';

  @override
  String get surname => '姓氏';

  @override
  String get addressInformation => '地址信息';

  @override
  String get addressLine1 => '地址行1';

  @override
  String get addressLine2 => '地址行2';

  @override
  String get city => '城市';

  @override
  String get stateProvince => '州/省';

  @override
  String get zipPostalCode => '邮政编码';

  @override
  String get logout => '退出登录';

  @override
  String get logoutConfirmation => '您确定要退出登录吗？';

  @override
  String get downloadCatalog => '下载目录';

  @override
  String get shop => '商店';

  @override
  String get whatAreYouLookingFor => '您在寻找什么?';

  @override
  String get error => '错误';

  @override
  String get retry => '重试';

  @override
  String get noFilteredShopsAvailable => '没有可用的筛选商店';

  @override
  String get claim => '领取';

  @override
  String get getCoins => '领取金币';

  @override
  String get intro => '介绍';

  @override
  String get video => '视频';

  @override
  String get continueButton => '继续';

  @override
  String get comingSoon => '即将推出';

  @override
  String get carbonPointsWithSymbol => '碳积分 (\$CC)';

  @override
  String get notificationsEnabled => '通知已启用';

  @override
  String get notificationsDisabled => '通知已禁用';

  @override
  String get enable => '启用';

  @override
  String get disable => '禁用';

  @override
  String get notificationsEnabledSuccess => '通知启用成功';

  @override
  String get notificationsDisabledSuccess => '通知禁用成功';

  @override
  String get failedToUpdateNotificationSettings => '无法更新通知设置';

  @override
  String get deleteAccount => '删除账户';

  @override
  String get deleteAccountTitle => '删除账户';

  @override
  String get deleteAccountWarning => '警告：此操作无法撤销。您的所有数据将被永久删除。';

  @override
  String get deleteAccountNow => '立即删除账户';

  @override
  String get failedToDeleteAccount => '删除账户失败';

  @override
  String get areYouSure => '您确定吗？';

  @override
  String get deleteAccountConfirmation => '您的账户将丢失且无法恢复！';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get contact => '联系';

  @override
  String get socialMedia => '社交媒体';

  @override
  String get url => '链接';

  @override
  String get copySuccess => '复制成功';

  @override
  String get close => '关闭';

  @override
  String get noDataAvailable => '暂无数据';

  @override
  String get welcome => '欢迎';

  @override
  String get to => '到';

  @override
  String get welcomeToWalkwing => '欢迎来到 WalkWing';

  @override
  String errorLoadingIntroductions(String error) {
    return '加载介绍时出错: $error';
  }

  @override
  String get healthPermissionRequired => '需要健康权限';

  @override
  String get healthPermissionDescription =>
      '为了让应用能够跟踪您的步数并提供最佳体验，我们需要访问您的健康数据的权限。请在设置中授予健康权限。';

  @override
  String get enableHealthPermission => '启用健康权限';

  @override
  String get enableHealthInstructions => '前往 设置 > 应用 > WalkWing > 启用健康权限';

  @override
  String get openHealthSettings => '打开健康设置';

  @override
  String get healthConnect => 'Health Connect';

  @override
  String get deviceNotSupported => '设备不支持';

  @override
  String get deviceNotSupportedDescription =>
      '您的设备不支持 Health Connect，而这是 WalkWing 应用中步数跟踪所必需的。';

  @override
  String get healthConnectInstallRequired => '需要安装 Health Connect';

  @override
  String get healthConnectInstallDescription =>
      'WalkWing 应用需要 Health Connect 作为中介，以便从您设备上的健康应用（如 Google Fit 或 Samsung Health）读取步数数据。';

  @override
  String get healthConnectInstallStep1 =>
      '确保您的设备上已安装类似 Google Fit 或 Samsung Health 的健康应用';

  @override
  String get healthConnectInstallStep2 =>
      '按下方的“安装 Health Connect”按钮，或前往 Google Play 商店下载并安装该应用';

  @override
  String get healthConnectInstallStep3 =>
      '打开 Health Connect 应用并授予 WalkWing 访问步数数据的权限';

  @override
  String get healthConnectInstallStep4 => '返回 WalkWing 应用';

  @override
  String get installHealthConnect => '安装 Health Connect';

  @override
  String get alreadyInstalledTryAgain => '我已安装，重试';

  @override
  String get androidHealthPermissionRequired => '需要 Android 健康权限';

  @override
  String get androidHealthPermissionDescription =>
      '即使您拥有 Google Fit，应用也必须通过 Health Connect 授予权限，才能读取数据。';

  @override
  String get androidHealthPermissionStep1 => '打开 Health Connect 应用';

  @override
  String get androidHealthPermissionStep2 => '前往 应用权限';

  @override
  String get androidHealthPermissionStep3 => '选择 Walkwing';

  @override
  String get androidHealthPermissionStep4 => '启用步数权限';

  @override
  String get iosHealthPermissionRequired => '需要 iOS 健康权限';

  @override
  String get iosHealthPermissionDescription => '应用必须获得 Apple Health 的授权';

  @override
  String get iosHealthPermissionStep1 => '打开健康应用';

  @override
  String get iosHealthPermissionStep2 => '前往 个人资料 > 应用';

  @override
  String get iosHealthPermissionStep3 => '选择 Walkwing';

  @override
  String get iosHealthPermissionStep4 => '启用步数权限';

  @override
  String get requestPermission => '请求权限';

  @override
  String get openSettings => '前往设置';

  @override
  String get healthConnectSetupSuccess => '连接成功！';

  @override
  String get healthConnectSetupSuccessDescription =>
      'WalkWing 应用现在可以读取您的步数数据。享受步行并赚取奖励吧！';

  @override
  String get getStarted => '开始使用';

  @override
  String get errorOccur => '发生错误';

  @override
  String get unknownError => '发生未知错误，请重试';

  @override
  String get forgotPassword => '忘记密码？';

  @override
  String get register => '注册';

  @override
  String get createAccount => '创建账户';

  @override
  String get orContinueWith => '或继续使用';

  @override
  String get orRegisterWith => '或注册使用';

  @override
  String get signInWithGoogle => '使用 Google 登录';

  @override
  String get signUpWithGoogle => '使用 Google 注册';

  @override
  String get signInWithApple => '使用 Apple 登录';

  @override
  String get signUpWithApple => '使用 Apple 注册';

  @override
  String get chooseAUsername => '选择用户名';

  @override
  String get createAPassword => '创建密码';

  @override
  String get confirmYourPassword => '确认密码';

  @override
  String get registrationSuccessfulPleaseLogin => '注册成功，请登录。';

  @override
  String get youMustAcceptTermsToContinue => '您必须同意条款才能继续';

  @override
  String get passwordValidationError =>
      '密码长度至少为 8 个字符，且必须包含至少一个小写字母、一个大写字母和一个数字';

  @override
  String get weak => '弱';

  @override
  String get fair => '中等';

  @override
  String get strong => '强';

  @override
  String get stepsToGoal => '步到达目标';

  @override
  String get availableToClaim => '可领取';

  @override
  String get coins => '硬币';

  @override
  String get wwCoins => 'WW 硬币';

  @override
  String get ccCoins => 'CC 硬币';

  @override
  String get caloriesLabel => '卡路里';

  @override
  String get co2eLabel => 'CO2e';

  @override
  String get campaignsHighlights => '热门活动';

  @override
  String get seeAll => '查看全部';

  @override
  String get challengesHighlights => '热门挑战';

  @override
  String get joinNow => '立即加入';

  @override
  String get exploreThailand => '探索泰国！';

  @override
  String get discoverAmazingDestinations => '发现令人惊叹的目的地';

  @override
  String get mission => '任务';

  @override
  String get trip => '旅行';

  @override
  String get coinHistory => '硬币记录';

  @override
  String get collectionBag => '收藏袋';

  @override
  String get statsHistory => '统计记录';

  @override
  String get coinAndStatsHistory => '金币历史与统计';

  @override
  String get transactionMintStep => '步行积累';

  @override
  String get transactionGashapon => '扭蛋机';

  @override
  String get transactionShop => '商店购买';

  @override
  String get transactionCampaign => '活动';

  @override
  String get transactionMission => '任务';

  @override
  String get transactionCoinList => '硬币列表';

  @override
  String get transactionSubtitleStep => '来自步行';

  @override
  String get transactionSubtitleSuccess => '交易成功';

  @override
  String get unclaimedItems => '未领取项目';

  @override
  String get daysAgo => '天前';

  @override
  String get claimBackRate => '可按 50% 比例补领';

  @override
  String get noTransactionHistory => '暂无交易记录';

  @override
  String get allPointsClaimed => '积分已全部领取！没有需要补领的项目。';

  @override
  String get reduceCarbon => '减少碳排放';

  @override
  String get burnCalories => '燃烧卡路里';

  @override
  String get week => '周';

  @override
  String get month => '月';

  @override
  String get noData => '暂无数据';

  @override
  String get accountSettings => '账户设置';

  @override
  String get language => '语言';

  @override
  String get selectLanguageYouPrefer => '选择您偏好的语言';

  @override
  String get pushNotifications => '推送通知';

  @override
  String get receiveNotificationsAboutActivities => '接收活动通知';

  @override
  String get privacyAndSecurity => '隐私与安全';

  @override
  String get locationTracking => '位置追踪';

  @override
  String get allowAccessToYourLocationForActivities => '允许访问您的位置以进行活动';

  @override
  String get termsAndConditionsPolicy => '条款和条件';

  @override
  String get privacyPolicyAndTermsOfUse => '隐私政策和使用条款';

  @override
  String get termsOfService => '服务条款';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get iAgreeToThe => '我同意';

  @override
  String get andText => '和';

  @override
  String get helpAndSupport => '帮助与支持';

  @override
  String get contactSupport => '联系支持';

  @override
  String get recommendApp => '推荐应用';

  @override
  String get dangerZone => '危险区域';

  @override
  String get deleteAccountAndAllDataPermanently => '永久删除账户和所有数据';

  @override
  String get searchByShopName => '按店铺名搜索...';

  @override
  String get selectLocation => '选择位置';

  @override
  String get shopWithUs => '和我们一起购物！';

  @override
  String get specialDiscountsForMembers => '会员专属折扣';

  @override
  String get noItemsAvailable => '暂无商品';

  @override
  String stockCount(int count) {
    return '库存: $count';
  }

  @override
  String get buy => '购买';

  @override
  String get confirmPurchase => '确认购买';

  @override
  String get wwPrice => 'WW 价格';

  @override
  String get ccPrice => 'CC 价格';

  @override
  String get currentBalance => '当前余额';

  @override
  String get balanceAfterPurchase => '购买后\n余额';

  @override
  String get balanceCarbonAfterPurchase => '购买后\n碳积分余额';

  @override
  String get confirm => '确认';

  @override
  String get insufficientBalance => '余额不足';

  @override
  String get purchaseSuccessful => '购买成功';

  @override
  String get purchaseComplete => '购买完成！';

  @override
  String get itemAddedSuccessfully => '您的商品已成功添加';

  @override
  String get done => '完成';

  @override
  String get free => '免费';

  @override
  String failedToPurchaseItem(String error) {
    return '购买商品失败: $error';
  }

  @override
  String get backpack => '背包';

  @override
  String get backpackShopItems => '商店兑换物品';

  @override
  String get backpackGashaponRewards => '扭蛋奖品';

  @override
  String get backpackSearchHint => '你在找什么？';

  @override
  String get backpackHowItWorks => '如何使用？';

  @override
  String get backpackRedeemMethod => '兑换方式';

  @override
  String get backpackShippingStatus => '物流状态';

  @override
  String get backpackFilterAll => '全部';

  @override
  String get backpackShopTab => '商店物品';

  @override
  String get backpackGashaponTab => '扭蛋';

  @override
  String get backpackErrorLoadingItems => '加载物品失败';

  @override
  String get backpackErrorLoadingRewards => '加载奖品失败';

  @override
  String get backpackRetry => '重试';

  @override
  String get backpackNoItemsFound => '未找到物品';

  @override
  String get backpackNoRewardsFound => '未找到奖品';

  @override
  String get backpackStatusRedeemed => '已领取';

  @override
  String get backpackStatusReadyToRedeem => '可领取';

  @override
  String get backpackDeliveryShipping => '快递配送';

  @override
  String get backpackDeliveryPickup => '到店自取';

  @override
  String backpackPurchasedAt(String date) {
    return '兑换于: $date';
  }

  @override
  String backpackPickupLocation(String location) {
    return '领取地点: $location';
  }

  @override
  String backpackRedeemedAt(String date) {
    return '领取于 $date';
  }

  @override
  String get backpackRedeemedLabel => '已领取';

  @override
  String backpackTrackingNo(String trackingNumber) {
    return '快递单号 $trackingNumber';
  }

  @override
  String get backpackEnterAddress => '填写收货地址';

  @override
  String get backpackRequestToShip => '申请配送奖品';

  @override
  String get backpackSelfRedeem => '自行领取';

  @override
  String get backpackShowQrCode => '显示 QR Code 领取';

  @override
  String get backpackRedeemCode => '领取码';

  @override
  String get backpackEnterAddressTitle => '请填写地址';

  @override
  String get backpackEnterAddressContent => '请先填写收货地址再申请配送奖品';

  @override
  String get backpackEnterAddressButton => '填写地址';

  @override
  String get backpackCancel => '取消';

  @override
  String get backpackConfirmShipping => '确认配送';

  @override
  String get backpackConfirmShippingContent => '您确定要申请配送此奖品吗？';

  @override
  String get backpackConfirm => '确认';

  @override
  String get backpackShippingSuccess => '配送申请成功';

  @override
  String get backpackConfirmRedeem => '确认领取';

  @override
  String get backpackRedeemConditionWarning => '请在继续之前阅读领取条件。';

  @override
  String get backpackBackToList => '返回列表';

  @override
  String get backpackUnknownLocation => '未知地点';

  @override
  String get backpackShowQrCodeInstruction => '向工作人员出示此 QR Code 以领取奖品';

  @override
  String get backpackClose => '关闭';

  @override
  String get backpackFailedToGenerateQr => '无法生成 QR Code';

  @override
  String get backpackNotAvailable => 'N/A';

  @override
  String get shippingStatusWaiting => '等待申请配送';

  @override
  String get shippingStatusInProgress => '配送中';

  @override
  String get shippingStatusCompleted => '配送完成';

  @override
  String get shippingStatusRequested => '已申请配送';

  @override
  String get redeemMethodSelf => '自行领取';

  @override
  String get redeemMethodStaff => '工作人员领取';

  @override
  String get redeemMethodShippable => '可配送物品';

  @override
  String get redeemMethodUnredeemable => '不可领取';

  @override
  String get saveFile => '保存文件';

  @override
  String get fileSavedSuccessfully => '文件已保存到下载';

  @override
  String get failedToSaveFile => '保存文件失败';

  @override
  String get challengeNotFound => '未找到挑战';

  @override
  String get highlights => '热门活动';

  @override
  String get all => '全部';

  @override
  String get missionWalk => '任务';

  @override
  String get tripWalk => '旅行';

  @override
  String get cityWalk => '城市';

  @override
  String get registrationDate => '注册日期';

  @override
  String get campaignDate => '活动开始日期';

  @override
  String get location => '地点';

  @override
  String get participants => '参与者';

  @override
  String get rewards => '奖励';

  @override
  String get aboutThisCampaign => '关于本活动';

  @override
  String get walkingRoute => '步行路线';

  @override
  String get followThisPathForBestExperience => '沿此路径获得最佳体验';

  @override
  String get completeMissionAlongTheRouteToEarnRewards => '完成沿途任务以获得奖励';

  @override
  String get stops => '停靠点';

  @override
  String get missions => '任务';

  @override
  String get required => '必需的';

  @override
  String rollAmount(int count) {
    return '$count 次抽奖';
  }

  @override
  String get organizedBy => '组织者';

  @override
  String get startingFrom => '开始于';

  @override
  String get registerDisabledBefore => '尚未开放注册';

  @override
  String get registerEnabled => '注册';

  @override
  String get buyTicket => '购买票券';

  @override
  String get registerExpired => '注册已关闭';

  @override
  String get joinedDisabledBefore => '活动尚未开始';

  @override
  String get joinedEnabled => '加入活动';

  @override
  String get joinedExpired => '活动已结束';

  @override
  String campaignStartsOn(String date) {
    return '活动开始于 $date';
  }

  @override
  String registrationOpensOn(String date) {
    return '注册开放于 $date';
  }

  @override
  String missionsCompleted(int completed, int total) {
    return '已完成 $completed 个任务，共 $total 个任务';
  }

  @override
  String get claimMyRewards => '领取我的奖励';

  @override
  String get viewMyRewards => '查看我的奖励';

  @override
  String get completedAllMissions => '您已完成所有任务';

  @override
  String get rolls => '抽奖次数';

  @override
  String remainingRolls(int count) {
    return '剩余抽奖次数: $count';
  }

  @override
  String get gashaponMachineTickets => '扭蛋机票券';

  @override
  String get goToGashapons => '前往扭蛋机';

  @override
  String get noMissionsAvailable => '当前没有可用的任务';

  @override
  String missionOf(int number, int total) {
    return '任务 $number / $total';
  }

  @override
  String get swipeToBrowseMissions => '滑动浏览上一/下一任务';

  @override
  String get missionTypeScanQr => '扫描二维码';

  @override
  String get missionTypeQuestion => '问题';

  @override
  String get missionRequiredLabel => '必需的';

  @override
  String get missionCompletedLabel => '已完成';

  @override
  String get typeYourAnswerHere => '在此输入您的答案...';

  @override
  String get unknownLocation => '未知地点';

  @override
  String get questionMission => '问题任务';

  @override
  String get yourAnswer => '您的答案';

  @override
  String get submitAnswer => '提交答案';

  @override
  String get scanQrCode => '扫描二维码';

  @override
  String get cameraPermission => '相机权限';

  @override
  String get cameraPermissionDescription => '要扫描二维码，应用需要访问您的相机。请在设置中授予相机权限。';

  @override
  String get cameraPermissionDenied => '相机访问被拒绝';

  @override
  String get positionQRCodeInFrame => '将二维码置于框内以扫描';

  @override
  String get qrCodeScannedSuccessfully => '二维码扫描成功';

  @override
  String get stopScanning => '停止扫描';

  @override
  String get startScanning => '开始扫描';

  @override
  String get locationPermissionRequired => '需要位置权限';

  @override
  String get locationPermissionDescription =>
      '为了验证您在此任务中的位置，应用需要访问您的位置。请在设置中授予位置权限。';

  @override
  String get locationPermissionDenied => '位置访问被拒绝';

  @override
  String get grantPermission => '授予权限';

  @override
  String get grantLocationPermission => '授予位置权限';

  @override
  String get missionCompleted => '任务完成!';

  @override
  String get answerQuestion => '回答问题';

  @override
  String get noCampaignsAvailable => '暂无可用活动';

  @override
  String get forgotPasswordTitle => '忘记密码';

  @override
  String get forgotPasswordDescription => '请输入您的电子邮件地址，我们将向您发送重置密码的说明。';

  @override
  String get sendResetLink => '发送重置链接';

  @override
  String get sendResetLinkSuccess => '如果该电子邮件有对应的账户，重置密码的链接已发送。';

  @override
  String get backToLogin => '返回登录';

  @override
  String get upcoming => '即将开始';

  @override
  String get inProgress => '进行中';

  @override
  String get expired => '已结束';

  @override
  String get totalWalkWingCoins => '累计 WalkWing 硬币';

  @override
  String get totalCarbonCoins => '累计 Carbon 硬币';

  @override
  String get todayCaloriesBurned => '今日燃烧卡路里';

  @override
  String get todayCarbonReduction => '今日减少碳排放';
}
