// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Linksy';

  @override
  String get onboardingWelcome => 'Linksy へようこそ';

  @override
  String get onboardingChooseLanguage => '言語を選択';

  @override
  String get onboardingLanguageHint => 'あとから設定で変更できます。';

  @override
  String get onboardingContinue => '続ける';

  @override
  String get onboardingSetUpTitle => 'Linksy の設定';

  @override
  String get onboardingSetUpSubtitle =>
      'Linksy にできることを選んでください。許可するまで、このスマートフォンから何も送信されません。';

  @override
  String get onboardingNotifications => '通知';

  @override
  String get onboardingNotificationsDetail =>
      'ファイルの受信や、コンピュータが画面・カメラ・マイクを使っているときにお知らせします。停止ボタン付きです。';

  @override
  String get onboardingCamera => 'カメラ';

  @override
  String get onboardingCameraDetail =>
      'ペアリング用の QR コードを読み取ります。許可すると、コンピュータのウェブカメラとしても使えます。';

  @override
  String get onboardingAway => '外出先から';

  @override
  String get onboardingAwayDetail =>
      '同じ Wi-Fi にいないときも、インターネット経由でコンピュータにつながります。エンドツーエンドで暗号化されます。';

  @override
  String get onboardingBackground => 'バックグラウンドで実行';

  @override
  String get onboardingBackgroundDetail =>
      'Linksy を閉じても、ファイルや通話の機能が動き続けます。控えめな通知が表示されます。';

  @override
  String get onboardingFolder => 'フォルダをコンピュータと共有';

  @override
  String get onboardingFolderDetail => '選んだフォルダを、コンピュータのファイルアプリから開けます。';

  @override
  String get onboardingPhotos => '写真のバックアップフォルダ';

  @override
  String get onboardingPhotosDetail =>
      'カメラのフォルダを選ぶと、新しい写真をコンピュータにバックアップできます。コンピュータごとにオンにします。';

  @override
  String get onboardingLocate => 'コンピュータからこのスマートフォンの位置を確認';

  @override
  String get onboardingLocateDetail =>
      'コンピュータがこのスマートフォンの場所を一度だけ確認できます。何も保存されません。';

  @override
  String get onboardingAllow => '許可';

  @override
  String get onboardingAllowed => '許可済み';

  @override
  String get onboardingChooseFolder => '選択';

  @override
  String onboardingFolderChosen(String folder) {
    return '「$folder」';
  }

  @override
  String get onboardingAnytime => 'これらはいつでも設定でオン・オフを切り替えられます。';

  @override
  String get onboardingStart => 'Linksy を使い始める';

  @override
  String get onboardingBack => '戻る';

  @override
  String get settingsLanguage => '言語';

  @override
  String get languageDone => '完了';

  @override
  String get ctlClipboardFileTooBig => 'クリップボードに入れられるファイルは 10 MB までです。';

  @override
  String get ctlClipboardCopyFailed => 'クリップボードにコピーできませんでした';

  @override
  String get ctlLocateOff => 'このスマートフォンの Linksy で位置の確認がオフになっています';

  @override
  String get ctlTextsOff => 'このスマホのLinksyではSMSがオフです';

  @override
  String get ctlYourComputer => 'お使いのコンピュータ';

  @override
  String get ctlAnd => 'と';

  @override
  String ctlKeepingLocked(String names) {
    return '離れると $names をロックします';
  }

  @override
  String get ctlStayingConnected => 'コンピュータとの接続を維持しています';

  @override
  String ctlTransferRequest(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name が $count 個のファイルを送ろうとしています',
      one: '$name がファイルを送ろうとしています',
    );
    return '$_temp0';
  }

  @override
  String get ctlClipboardEmpty => 'クリップボードが空です。';

  @override
  String get ctlClipboardTooMuch => 'クリップボードのテキストが多すぎて送信できません。';

  @override
  String get ctlPing => '呼び出し';

  @override
  String ctlPingFrom(String name) {
    return '$name から';
  }

  @override
  String get ctlTextTooMuch => 'テキストが多すぎて送信できません。';

  @override
  String get ctlDeclined => '拒否しました';

  @override
  String get ctlScreenPermission => '画面を共有するには、Android の画面キャプチャの許可が必要です。';

  @override
  String get ctlCameraPermission => 'ウェブカメラとして使うには、Linksy にカメラの許可が必要です。';

  @override
  String get ctlMicrophonePermission => 'マイクとして使うには、Linksy にマイクの許可が必要です。';

  @override
  String get ctlTerminalTitle => 'ターミナル';

  @override
  String get errorThatDevice => 'そのデバイス';

  @override
  String get errorOtherDevice => '相手のデバイス';

  @override
  String get errorComputerOnCable => 'ケーブルでつないだコンピュータ';

  @override
  String errorDeviceAt(String address) {
    return '$address のデバイス';
  }

  @override
  String errorUnreachable(String name) {
    return '$name に接続できません。電源が入っていて、このネットワークにつながっているか確認してください。';
  }

  @override
  String errorDeclined(String name) {
    return '$name が拒否しました。';
  }

  @override
  String errorTimeout(String name) {
    return '$name から時間内に応答がありませんでした。';
  }

  @override
  String errorNotPaired(String name) {
    return '$name とのペアリングが解除されています。共有するにはもう一度ペアリングしてください。';
  }

  @override
  String errorUnsupported(String name) {
    return '$name はまだこの機能に対応していません。';
  }

  @override
  String errorNotFromAway(String name) {
    return '$name では、この操作は同じネットワーク上でのみ許可されています。持ち主がこのスマートフォンに「外出先からすべて許可」を設定できます。';
  }

  @override
  String get errorInvalid => 'うまくいきませんでした。';

  @override
  String get errorSomethingWrong => '問題が発生しました。';

  @override
  String errorSomethingWrongDetail(String detail) {
    return '問題が発生しました: $detail';
  }

  @override
  String get terminalRefusedComputer => 'コンピュータ';

  @override
  String get terminalRefusedCode => 'コードが違います。';

  @override
  String terminalRefusedCodeTries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'コードが違います。残り $count 回です。',
      one: 'コードが違います。残り 1 回です。',
    );
    return '$_temp0';
  }

  @override
  String terminalRefusedLocked(String name) {
    return '間違ったコードが多すぎます。$name でターミナルのロックを解除してください。';
  }

  @override
  String terminalRefusedOff(String name) {
    return '$name でこのスマートフォンのページを開き、ターミナルを許可してください。';
  }

  @override
  String terminalRefusedAway(String name) {
    return '$name では、「外出先からすべて許可」がオンでない限り、ターミナルは同じネットワーク上でのみ使えます。';
  }

  @override
  String terminalRefusedUnsupported(String name) {
    return '$name ではターミナルを開けません。';
  }

  @override
  String terminalRefusedLimit(String name) {
    return '$name では、このスマートフォンのターミナルがすでに 8 個動いています。先にどれかを閉じてください。';
  }

  @override
  String terminalRefusedDeclined(String name) {
    return '$name で許可されませんでした。';
  }

  @override
  String modelDescription(String os, String kind) {
    return '$os $kind';
  }

  @override
  String get modelKindDesktop => 'デスクトップ';

  @override
  String get modelKindLaptop => 'ノートパソコン';

  @override
  String get modelKindPhone => 'スマートフォン';

  @override
  String get modelKindTablet => 'タブレット';

  @override
  String get modelOsUnknown => '不明';

  @override
  String get deviceNothingOfKind => 'この種類の項目はまだありません。';

  @override
  String deviceBattery(int level) {
    return '$level%';
  }

  @override
  String deviceBatteryCharging(int level) {
    return '$level%、充電中';
  }

  @override
  String deviceReachableUntil(String day) {
    return '$day まで外出先から接続可能';
  }

  @override
  String get deviceLocksWhenLeave => 'このスマートフォンを持って離れるとロックされます';

  @override
  String get deviceBack => '戻る';

  @override
  String get deviceMore => 'その他';

  @override
  String deviceShortId(String id) {
    return 'ID $id';
  }

  @override
  String get deviceChangePicture => '画像を変更';

  @override
  String get deviceAddPicture => '画像を追加';

  @override
  String get deviceRemovePicture => '画像を削除';

  @override
  String get deviceForgetThis => 'このデバイスの登録を解除';

  @override
  String deviceForgetTitle(String name) {
    return '$name の登録を解除しますか？';
  }

  @override
  String get deviceForgetBody =>
      '共有するには、もう一度ペアリングが必要になります。このスマートフォン上のアクティビティも消去されます。';

  @override
  String get deviceForget => '解除';

  @override
  String get deviceCancel => 'キャンセル';

  @override
  String get deviceSendFiles => 'ファイルを送信';

  @override
  String get deviceSendFilesCaption => '写真、書類、なんでも';

  @override
  String get deviceClipboard => 'クリップボード';

  @override
  String get deviceClipboardCaption => 'コピーした内容を送信';

  @override
  String get devicePing => '呼び出し';

  @override
  String get devicePingCaption => 'チャイムを鳴らす';

  @override
  String get deviceRemote => 'リモコン';

  @override
  String get deviceRemoteCaption => 'タッチパッドとスライド';

  @override
  String get deviceRinging => '鳴らしています…';

  @override
  String get deviceFindIt => '探す';

  @override
  String get deviceTapToStop => 'タップして停止';

  @override
  String get deviceFindItCaption => '大きな音で鳴らす';

  @override
  String get devicePrevious => '前へ';

  @override
  String get devicePause => '一時停止';

  @override
  String get devicePlay => '再生';

  @override
  String get deviceNext => '次へ';

  @override
  String deviceAllowOn(String name) {
    return '$name で許可してください…';
  }

  @override
  String get deviceSeeScreen => '画面を見る';

  @override
  String get deviceSeeScreenCaption => 'ここで見る、またはタッチで操作する';

  @override
  String get deviceWatch => '見る';

  @override
  String get deviceControl => '操作';

  @override
  String get deviceTerminal => 'ターミナル';

  @override
  String deviceTerminalShell(String name) {
    return '$name のシェル。コードで保護されています';
  }

  @override
  String deviceTerminalsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のターミナルが開いています',
      one: '1 個のターミナルが開いています',
    );
    return '$_temp0';
  }

  @override
  String get deviceFilterAll => 'すべて';

  @override
  String get deviceFilterFiles => 'ファイル';

  @override
  String get deviceFilterClipboard => 'クリップボード';

  @override
  String get deviceFilterLinks => 'リンク';

  @override
  String get deviceFilterShowAll => 'すべてを表示';

  @override
  String get deviceFilterShowFiles => 'ファイルを表示';

  @override
  String get deviceFilterShowClipboard => 'クリップボードを表示';

  @override
  String get deviceFilterShowLinks => 'リンクを表示';

  @override
  String get deviceActivity => 'アクティビティ';

  @override
  String deviceReadyWhenAsks(String name) {
    return '$name からの要求を待機中';
  }

  @override
  String get deviceWebcam => 'ウェブカメラ';

  @override
  String get deviceInUseNow => '使用中';

  @override
  String get deviceControls => 'コントロール';

  @override
  String get deviceMicrophone => 'マイク';

  @override
  String get deviceStop => '停止';

  @override
  String get deviceSecondDisplay => 'セカンドディスプレイ';

  @override
  String get deviceShowingNow => '表示中';

  @override
  String deviceReadySize(int width, int height) {
    return '待機中 · $width × $height';
  }

  @override
  String get devicePhoneAs => 'このスマートフォンを使う';

  @override
  String deviceStartedOn(String name) {
    return '$name から開始します';
  }

  @override
  String get deviceFasterOverUsb => 'USB ケーブルなら、より速く安定します。';

  @override
  String get deviceBackUpPhotos => '写真をバックアップ';

  @override
  String devicePhotosGoTo(String name) {
    return '新しい写真は $name のピクチャフォルダに保存されます';
  }

  @override
  String devicePhotosDeclined(String name) {
    return '$name は写真を受け付けていません。そちらで「スマートフォンから写真を取り込む」をオンにしてください。';
  }

  @override
  String devicePhotosFrom(String folder) {
    return '$folder から';
  }

  @override
  String get devicePhotosFromCamera => 'カメラのフォルダから';

  @override
  String devicePhotosLast(String time) {
    return '最終 $time';
  }

  @override
  String get deviceGetClipboard => 'クリップボードを受け取る';

  @override
  String deviceGetClipboardDetail(String name) {
    return '接続中、$name でコピーしたテキストがここに届きます';
  }

  @override
  String get deviceSyncClipboard => 'クリップボードを同期';

  @override
  String deviceSyncClipboardOn(String name) {
    return '$name でオンになっています。$name でコピーしたテキストはここに届きます。ここでコピーした内容は、Linksy を開いたとき、またはクイック設定の「クリップボードを送信」をタップしたときに送られます。';
  }

  @override
  String deviceSyncClipboardOff(String name) {
    return 'オフです。$name の Linksy で、このスマホのページの「設定」からオンにしてください。';
  }

  @override
  String get deviceAwayAll => '外出先からすべて許可';

  @override
  String get deviceAwayAllOn => '外出先からも: この画面、ウェブカメラ、マイク、ファイル';

  @override
  String get deviceAwayAllOff => '外出先から: クリップボード、リンク、ファイル、呼び出し、写真、コントロール';

  @override
  String get deviceNothingShared => 'まだ何も共有していません';

  @override
  String deviceNothingSharedBody(String name) {
    return 'このスマートフォンと $name の間のファイル、クリップボードのテキスト、呼び出しがここに並びます。';
  }

  @override
  String activityItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件',
      one: '1 件',
    );
    return '$_temp0';
  }

  @override
  String activityQuoted(String text) {
    return '「$text」';
  }

  @override
  String get activityClipboardText => 'クリップボードのテキスト';

  @override
  String get activityPing => '呼び出し';

  @override
  String get activityYourScreen => 'あなたの画面';

  @override
  String get activityYourCamera => 'あなたのカメラ';

  @override
  String get activitySecondDisplay => 'セカンドディスプレイ';

  @override
  String get activityLink => 'リンク';

  @override
  String get activityRangThisPhone => 'このスマートフォンを鳴らしました';

  @override
  String get activityRangIt => '相手を鳴らしました';

  @override
  String get activityTouchpadKeyboard => 'タッチパッドとキーボード';

  @override
  String get activityItsScreen => '相手の画面';

  @override
  String get activityYourMicrophone => 'あなたのマイク';

  @override
  String get activityWhereThisPhone => 'このスマートフォンの場所';

  @override
  String get activityWatchingNow => '表示中';

  @override
  String get activityWatched => '表示しました';

  @override
  String get activityInUseWebcam => 'ウェブカメラとして使用中';

  @override
  String get activityUsedWebcam => 'ウェブカメラとして使用しました';

  @override
  String get activityBeingControlled => '操作されています';

  @override
  String get activityWatchedControlled => '表示・操作されました';

  @override
  String get activityWatchedFromPhone => 'このスマートフォンで表示しました';

  @override
  String get activityInUseNow => '使用中';

  @override
  String get activityWasTouchpad => 'このスマートフォンをタッチパッドとして使用しました';

  @override
  String get activityWasSecondDisplay => 'このスマートフォンをセカンドディスプレイとして使用しました';

  @override
  String get activityLinkReceived => 'リンクを受信しました';

  @override
  String get activityOpenedOnComputer => 'コンピュータで開きました';

  @override
  String get activityInUseMicrophone => 'マイクとして使用中';

  @override
  String get activityUsedMicrophone => 'マイクとして使用しました';

  @override
  String get activityNotTold => '伝えませんでした';

  @override
  String get activityToldWhere => 'このスマートフォンの場所を伝えました';

  @override
  String get activityAskedToFind => 'このスマートフォンを探す要求がありました';

  @override
  String get activityToFindIt => '探すため';

  @override
  String get activityDeclined => '拒否';

  @override
  String get activityFailed => '失敗';

  @override
  String get activityInProgress => '進行中';

  @override
  String get activityReconnecting => '接続が切れました。戻りしだい続けます';

  @override
  String get activityCopiedHere => 'ここにコピー済み';

  @override
  String get activityReceived => '受信済み';

  @override
  String get activitySent => '送信済み';

  @override
  String get activityStop => '停止';

  @override
  String get activityCancel => 'キャンセル';

  @override
  String get activityCopyAgain => 'もう一度コピー';

  @override
  String get activityCopied => 'コピーしました';

  @override
  String get activityCopyLink => 'リンクをコピー';

  @override
  String get activityLinkCopied => 'リンクをコピーしました';

  @override
  String get activityNoAppForLink => 'このリンクを開けるアプリがありません。';

  @override
  String activityFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のファイル',
      one: '1 個のファイル',
    );
    return '$_temp0';
  }

  @override
  String activityFileMissing(String name) {
    return '$name はもう見つかりません。';
  }

  @override
  String activityNoAppForFile(String name) {
    return 'このスマートフォンには $name を開けるアプリがありません。';
  }

  @override
  String get activityWaitingForYou => 'あなたの承認を待っています…';

  @override
  String get activityWaitingForDevice => 'デバイスの承認を待っています…';

  @override
  String activityWaitingFor(String name) {
    return '$name の承認を待っています…';
  }

  @override
  String activityProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get homeSettings => '設定';

  @override
  String get homeYourDevices => 'あなたのデバイス';

  @override
  String get homeNearbyNotPaired => '近くにある未ペアリングのデバイス';

  @override
  String get homeAddDevice => 'デバイスを追加';

  @override
  String homeVisible(String name) {
    return '$name はこの Wi-Fi で表示されています';
  }

  @override
  String get homeUpdateTitle => '接続を続けるには Linksy をアップデートしてください';

  @override
  String get homeUpdateBody => 'お使いのコンピュータは、このアプリより新しい Linksy を使っています。';

  @override
  String get homeGetUpdate => 'アップデートを入手';

  @override
  String get homeSendFiles => 'ファイルを送信';

  @override
  String get homePair => 'ペアリング';

  @override
  String get homeStepOpen => 'コンピュータで Linksy を開きます';

  @override
  String get homeStepChoose => '「デバイスを追加」を選びます';

  @override
  String get homeStepScan => 'このスマートフォンで読み取ります';

  @override
  String get homeConnectTitle => '最初のデバイスを\n接続しましょう';

  @override
  String get homeConnectSubtitle => 'Wi-Fi で直接つながります。アカウントもクラウドも不要です。';

  @override
  String get pairingAddDevice => 'デバイスを追加';

  @override
  String get pairingAddDeviceHint => '相手のデバイスで Linksy を開き、「デバイスを追加」を選んでください。';

  @override
  String get pairingScanQr => 'QR コードを読み取る';

  @override
  String get pairingScanQrCaption => '最速。入力は不要です。';

  @override
  String get pairingByAddress => 'アドレスでペアリング';

  @override
  String get pairingByAddressCaption => '相手のデバイスが見つからないときに。';

  @override
  String pairingWith(String name) {
    return '$name とペアリングしています…';
  }

  @override
  String get pairingWithOtherDevice => '相手のデバイスとペアリングしています…';

  @override
  String get pairingAddressHint => '相手のデバイスの Linksy の環境設定に表示されています。';

  @override
  String pairingPortHint(String port) {
    return '別のポートを追加しない限り、ポートは $port です。';
  }

  @override
  String get pairingPair => 'ペアリング';

  @override
  String pairingWantsToPair(String name) {
    return '$name がペアリングを求めています';
  }

  @override
  String pairingPairWith(String name) {
    return '$name とペアリング';
  }

  @override
  String get pairingCodeHint => '両方の画面にこのコードが表示されているはずです。';

  @override
  String pairingCodeLabel(String code) {
    return 'コード $code';
  }

  @override
  String get pairingCodesMatch => 'コードが一致';

  @override
  String get scanNeedsCamera =>
      'ペアリングコードを読み取るには、Linksy にカメラが必要です。許可するか、アドレスでペアリングしてください。';

  @override
  String get scanCameraUnavailable => 'カメラを使用できません。';

  @override
  String get scanFlashlight => 'ライト';

  @override
  String get scanTitle => 'コードを読み取る';

  @override
  String get scanWrongCode =>
      'Linksy のコードではありません。コンピュータで Linksy →「QR コードでペアリング」を開いてください。';

  @override
  String get scanHint => 'コンピュータで Linksy を開き、「デバイスを追加」を選んでください。';

  @override
  String get shareSheetPutOnClipboard => 'クリップボードに入れる';

  @override
  String shareSheetSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のファイルを送信',
      one: '1 個のファイルを送信',
    );
    return '$_temp0';
  }

  @override
  String get shareSheetOpenOnComputer => 'コンピュータで開く';

  @override
  String get shareSheetSendToClipboard => 'クリップボードに送信';

  @override
  String get shareSheetNoClipboardFiles =>
      'クリップボードでファイルを受け取れるコンピュータがまだありません。そちらの Linksy をアップデートしてください。';

  @override
  String get shareSheetNoComputers => 'まずコンピュータとペアリングすると、どのアプリからでも共有できます。';

  @override
  String get shareSheetSendFileInstead => 'ファイルとして送信';

  @override
  String get shareSheetClipboardInstead => 'コンピュータのクリップボードに入れる';

  @override
  String get shareSheetOpenLinkInstead => 'リンクを開く';

  @override
  String get shareSheetSendAsTextInstead => 'テキストとしてクリップボードに送信';

  @override
  String shareSheetPuttingOnClipboard(String name) {
    return '$name のクリップボードに入れています';
  }

  @override
  String get shareSheetPuttingOnClipboardUnnamed => 'コンピュータのクリップボードに入れています';

  @override
  String shareSheetOpened(String name) {
    return '$name で開きました';
  }

  @override
  String get shareSheetOpenedUnnamed => 'コンピュータで開きました';

  @override
  String shareSheetSentToClipboard(String name) {
    return '$name のクリップボードに送信しました';
  }

  @override
  String get shareSheetSentToClipboardUnnamed => 'コンピュータのクリップボードに送信しました';

  @override
  String shareSheetSentALink(String name) {
    return '$name からリンクが届きました';
  }

  @override
  String get shareSheetOpen => '開く';

  @override
  String get shareSheetCopyLink => 'リンクをコピー';

  @override
  String get shareSheetLinkCopied => 'リンクをコピーしました';

  @override
  String incomingSendingYou(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のファイル',
      one: '1 個のファイル',
    );
    return '$name が $_temp0を送ろうとしています';
  }

  @override
  String incomingTotal(String size) {
    return '合計 $size';
  }

  @override
  String incomingMore(int count) {
    return 'ほか $count 個';
  }

  @override
  String get incomingAccept => '受け取る';

  @override
  String get appInvalidPairingLink => 'このペアリングリンクは無効です。';

  @override
  String appPairingFailed(String reason) {
    return 'ペアリングに失敗しました: $reason';
  }

  @override
  String appCouldntPair(String name, String reason) {
    return '$name とペアリングできませんでした: $reason';
  }

  @override
  String appPairedWith(String name) {
    return '$name とペアリングしました';
  }

  @override
  String appNotification(String name, String text) {
    return '$name: $text';
  }

  @override
  String appCopiedText(String name) {
    return '$name からテキストをコピーしました';
  }

  @override
  String appCopiedFile(String file, String name) {
    return '$name から $file をコピーしました';
  }

  @override
  String get appCouldntStart => 'Linksy を起動できませんでした';

  @override
  String get commonDismiss => '閉じる';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonDecline => '拒否';

  @override
  String get commonClose => '閉じる';

  @override
  String get commonNotNow => '今はしない';

  @override
  String get commonConnected => '接続中';

  @override
  String get commonNearby => '近く';

  @override
  String get commonNotNearby => '近くにありません';

  @override
  String get commonUsbCable => 'USB ケーブル';

  @override
  String get commonAwayFromHome => '外出先';

  @override
  String get commonSameWifi => '同じ Wi-Fi';

  @override
  String get commonConnectedByUsb => 'USB で接続中';

  @override
  String get commonConnectedAway => '外出先から接続中';

  @override
  String commonBattery(int level) {
    return 'バッテリー $level パーセント';
  }

  @override
  String commonBatteryCharging(int level) {
    return 'バッテリー $level パーセント、充電中';
  }

  @override
  String formatBytesSmall(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count バイト',
    );
    return '$_temp0';
  }

  @override
  String formatSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り $count 秒',
      one: '残り 1 秒',
    );
    return '$_temp0';
  }

  @override
  String formatMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り $count 分',
      one: '残り 1 分',
    );
    return '$_temp0';
  }

  @override
  String formatHoursLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り約 $count 時間',
      one: '残り約 1 時間',
    );
    return '$_temp0';
  }

  @override
  String get formatToday => '今日';

  @override
  String get formatYesterday => '昨日';

  @override
  String get formatPhone => 'スマートフォン';

  @override
  String get settingsBack => '戻る';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsSearch => '設定を検索';

  @override
  String settingsNothingMatches(String query) {
    return '「$query」に一致する設定はありません';
  }

  @override
  String get settingsRecommended => 'おすすめ';

  @override
  String get settingsReceiving => '受信';

  @override
  String get settingsFiles => 'ファイル';

  @override
  String get settingsSaveLocation => '保存先';

  @override
  String settingsSaveLocationUse(String path) {
    return '$path を使う';
  }

  @override
  String get settingsSaveLocationPath => 'ダウンロード › Linksy';

  @override
  String get settingsAcceptFromMyDevices => '自分のデバイスから自動で受信';

  @override
  String get settingsAcceptFromMyDevicesCaption =>
      'ペアリング済みのデバイスからのファイルは確認なしで届きます。';

  @override
  String get settingsConnection => '接続';

  @override
  String get settingsWays => 'パソコンとのつながり方';

  @override
  String get settingsStayConnected => '接続を維持';

  @override
  String get settingsStayConnectedCaption =>
      '近くのデバイスとすばやく共有できます。バッテリーの消費が増えます。';

  @override
  String get settingsKeepRunning => 'バックグラウンドで実行';

  @override
  String get settingsKeepRunningCaption =>
      'Linksy を閉じても、ファイル、写真のバックアップ、通話の機能が動き続けます。控えめな通知が表示されます。';

  @override
  String get settingsStartAtBoot => 'スマートフォンの起動時に開始';

  @override
  String get settingsStartAtBootCaption =>
      '再起動後、Linksy を開かなくてもコンピューターからこのスマートフォンが見えます。控えめな通知が表示されます。';

  @override
  String get settingsAwayFromHome => '外出先から';

  @override
  String get settingsAwayFromHomeCaption =>
      '同じネットワークにいないときも、最後に同じネットワークにいてから 1 週間はインターネット経由でコンピュータにつながります。エンドツーエンドで暗号化されます。';

  @override
  String get settingsRelay => 'リレーサーバー';

  @override
  String get settingsRelayDefault => 'Linksy のリレー';

  @override
  String get settingsRelayCaption =>
      '自分で運用するリレーのアドレス（例: https://relay.example.com）。空のままなら Linksy のリレーを使います。すべてのデバイスに同じリレーを設定してください。';

  @override
  String get settingsWithYourComputers => 'コンピュータとの連携';

  @override
  String get settingsPauseMusic => '通話中は音楽を一時停止';

  @override
  String get settingsPauseMusicCaption => '着信中や通話中はコンピュータの再生を一時停止し、終わると再開します。';

  @override
  String get settingsBrowseFiles => 'コンピュータからファイルを閲覧';

  @override
  String get settingsFilesFolder => '選んだフォルダ';

  @override
  String get settingsFilesAll => 'すべてのファイル';

  @override
  String get settingsFilesAllCaption => 'パソコンからこのスマホのすべてのファイルを開けます。';

  @override
  String get settingsFilesAllAllow =>
      'Android の設定で Linksy に「すべてのファイルへのアクセス」を許可してください。';

  @override
  String get settingsBrowseFilesChoose =>
      'コンピュータのファイルアプリから開けるフォルダ（Documents など）を選んでください（Android では Download は選べません）。';

  @override
  String settingsSharesFolder(String folder) {
    return '「$folder」を共有中。タップして別のフォルダを選択します。';
  }

  @override
  String get settingsPicture => 'このスマートフォンの画像';

  @override
  String get settingsPictureChoose =>
      'コンピュータにこのスマートフォンの画像として表示されます。タップして選択します。';

  @override
  String get settingsPictureChange =>
      'コンピュータにこのスマートフォンの画像として表示されます。タップして変更します。';

  @override
  String get settingsPictureRemove => '削除';

  @override
  String get settingsLocate => 'コンピュータからこのスマートフォンの位置を確認';

  @override
  String get settingsLocateCaption =>
      'コンピュータが、このスマートフォンを探すために場所を一度だけ確認できます。保存や追跡は一切ありません。Linksy を開いている間に使えます。';

  @override
  String get settingsLocatePermission => 'この機能には、Linksy に位置情報の許可が必要です。';

  @override
  String get settingsTexts => 'コンピューターでSMS';

  @override
  String get settingsTextsCaption =>
      'ペアリングしたコンピューターがSMSを読めます。コンピューターが送ろうとするSMSは、ここであなたの許可を待ちます。';

  @override
  String get settingsTextsPermission =>
      'アプリの設定でLinksyにSMSを許可してください。ダイアログが出ない場合は、そこで ⋮ メニューを開き、先に「制限付き設定を許可」を選んでください。';

  @override
  String get settingsPhotoFolder => '写真フォルダ';

  @override
  String get settingsPhotoFolderChoose =>
      '写真をコンピュータにバックアップするには、カメラのフォルダ（DCIM › Camera）を選んでください。';

  @override
  String settingsPhotoFolderBacksUp(String folder) {
    return '「$folder」をバックアップします。各コンピュータのページでオンにしてください。';
  }

  @override
  String get settingsThisApp => 'このアプリ';

  @override
  String get settingsPermissions => '権限';

  @override
  String get settingsDemo => 'デモ';

  @override
  String get settingsDemoCaption =>
      'Linksy コアに接続するまでのシミュレーションデバイスです。ほかのデバイスが行う操作を開始します。';

  @override
  String get settingsDemoReceiveFiles => 'ファイルを受信';

  @override
  String get settingsDemoReceivePairing => 'ペアリング要求を受信';

  @override
  String get settingsDemoReceiveClipboard => 'クリップボードのテキストを受信';

  @override
  String get settingsTagline => 'あなたのデバイスを、ひとつに。\nアカウントもクラウドも不要。';

  @override
  String get settingsNameTitle => 'このスマートフォンの名前';

  @override
  String get settingsNameCaption => 'ほかのデバイスにはこの名前が表示されます。';

  @override
  String get settingsSave => '保存';

  @override
  String get settingsCancel => 'キャンセル';

  @override
  String settingsRename(String name) {
    return '$name の名前を変更';
  }

  @override
  String settingsThisPhone(String shortId) {
    return 'このスマートフォン · $shortId';
  }

  @override
  String get settingsPermissionsRow => '通知とカメラ';

  @override
  String get settingsPermissionsWhat => 'Linksy が Android に求める権限とその理由。';

  @override
  String get settingsPermissionsBoth => '両方とも許可済みです。';

  @override
  String settingsPermissionsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '2 個中 $count 個を許可済み。タップして残りを許可します。',
    );
    return '$_temp0';
  }

  @override
  String get permissionsTitle => '権限';

  @override
  String get permissionsIntro => 'Linksy は必要なものだけを求めます。これらはあとから設定でいつでも変更できます。';

  @override
  String get permissionsNotifications => '通知';

  @override
  String get permissionsNotificationsWhy =>
      'コンピュータが画面を見ているときやカメラを使っているときに、停止ボタン付きでお知らせします。';

  @override
  String get permissionsCamera => 'カメラ';

  @override
  String get permissionsCameraWhy =>
      'ペアリング用の QR コードを読み取ります。許可すると、コンピュータがこのスマートフォンをウェブカメラとして使えます。';

  @override
  String get permissionsAllow => '許可';

  @override
  String get permissionsAllowed => '許可済み';

  @override
  String get permissionsDone => '完了';

  @override
  String get remoteBack => '戻る';

  @override
  String get remoteTitle => 'リモコン';

  @override
  String remoteAllowOn(String name) {
    return '$name で許可してください';
  }

  @override
  String remoteAsks(String name) {
    return '$name の Linksy が、このスマートフォンでポインタの移動と入力を許可するか確認しています。';
  }

  @override
  String get remoteFailed => 'うまくいきませんでした';

  @override
  String get remoteStopped => 'リモコンが停止しました';

  @override
  String remoteEndedBy(String name) {
    return '$name が終了しました。';
  }

  @override
  String get remoteTryAgain => '再試行';

  @override
  String get remoteTouchpad => 'タッチパッド';

  @override
  String get remoteSlides => 'スライド';

  @override
  String get remoteTouchpadHint => '1 本指で移動、タップでクリック\n2 本指でスクロール、2 本指タップで右クリック';

  @override
  String get remoteDragHint => 'ダブルタップしてスライドでドラッグ、タップで離す';

  @override
  String get remoteDragging => 'ドラッグ中。指を離して続けられます。タップで離します';

  @override
  String get remoteLeftClick => '左クリック';

  @override
  String get remoteRightClick => '右クリック';

  @override
  String get remoteKeyboard => 'キーボード';

  @override
  String get remoteNextSlide => '次のスライド';

  @override
  String get remoteNext => '次へ';

  @override
  String get remotePreviousSlide => '前のスライド';

  @override
  String get remoteSlideBack => '戻る';

  @override
  String get remoteStartShow => '開始 (F5)';

  @override
  String get remoteEndShow => '終了 (Esc)';

  @override
  String get remoteVolumeHint => '音量ダウン: 次へ · 音量アップ: 戻る。画面はオンのままです。';

  @override
  String get remoteBrowser => 'ブラウザ';

  @override
  String get remoteWebBack => '戻る';

  @override
  String get remoteWebForward => '進む';

  @override
  String get remoteWebReload => '再読み込み';

  @override
  String get remoteWebHome => 'ホーム';

  @override
  String get remoteWebNewTab => '新しいタブ';

  @override
  String get remoteWebCloseTab => 'タブを閉じる';

  @override
  String get remoteWebNextTab => '次のタブ';

  @override
  String get remoteWebPrevTab => '前のタブ';

  @override
  String get remoteWebAddress => 'アドレス';

  @override
  String get remoteWebHint => 'コンピューターの前面にあるブラウザを操作します。';

  @override
  String get remoteFirstSlide => '最初';

  @override
  String get remoteLastSlide => '最後';

  @override
  String get remoteBlackScreen => '黒画面';

  @override
  String get remoteWhiteScreen => '白画面';

  @override
  String get remoteFromHere => 'ここから';

  @override
  String get remoteModHint => 'タップ：次のキーと一緒に。長押し：単独で押す。';

  @override
  String get switchTitle => '切り替え';

  @override
  String get switchHere => '表示中';

  @override
  String get switchOpen => '接続中';

  @override
  String get settingsPointerSpeed => 'タッチパッドの速度';

  @override
  String get settingsPointerSpeedCaption => '同じスワイプでコンピューターのポインターが動く距離';

  @override
  String get ringTitle => 'ここにいます！';

  @override
  String ringLookingFor(String name) {
    return '$name がこのスマートフォンを探しています。';
  }

  @override
  String get ringFoundIt => '見つかった';

  @override
  String get webcamBack => '戻る';

  @override
  String get webcamTitle => 'ウェブカメラ';

  @override
  String webcamLiveOn(String name) {
    return '$name に配信中';
  }

  @override
  String get webcamStopSemantic => 'ウェブカメラを停止';

  @override
  String get webcamStop => '停止';

  @override
  String get webcamBadgeLive => 'LIVE';

  @override
  String get webcamBadgeLock => 'AE/AF ロック';

  @override
  String get webcamBadgeManualFocus => 'MF';

  @override
  String get webcamBadgeTorch => 'ライト';

  @override
  String get webcamFacingFront => '前面';

  @override
  String get webcamFacingBack => '背面';

  @override
  String get webcamTorch => 'ライト';

  @override
  String get webcamPortrait => '縦向き';

  @override
  String get webcamLandscape => '横向き';

  @override
  String get webcamLocked => 'ロック中';

  @override
  String get webcamLock => 'ロック';

  @override
  String get webcamTabLight => '明るさ';

  @override
  String get webcamTabFocus => 'フォーカス';

  @override
  String get webcamTabColor => '色';

  @override
  String get webcamTabStream => '配信';

  @override
  String get webcamBrightness => '明るさ';

  @override
  String webcamExposureValue(String value) {
    return '$value EV';
  }

  @override
  String get webcamExposureAuto => 'このカメラは露出を自動で調整します。';

  @override
  String get webcamLockExposure => '露出をロック';

  @override
  String get webcamLockExposureDetail => '今の明るさを保ちます。映像を長押しすると、その位置でロックします。';

  @override
  String get webcamFocus => 'フォーカス';

  @override
  String get webcamFocusFixed => 'このカメラはフォーカスが固定です。';

  @override
  String get webcamFocusSpotDetail => 'タップした位置に固定しています。映像をダブルタップすると自動に戻ります。';

  @override
  String get webcamFocusManualDetail => '下で手動で調整します。';

  @override
  String get webcamFocusAutoDetail => '映像に合わせて調整します。タップするとその位置にフォーカスします。';

  @override
  String get webcamFocusAuto => '自動';

  @override
  String get webcamFocusSpot => 'スポット';

  @override
  String get webcamFocusManual => '手動';

  @override
  String get webcamDistance => '距離';

  @override
  String get webcamFar => '遠';

  @override
  String get webcamNear => '近';

  @override
  String get webcamWbAuto => '自動';

  @override
  String get webcamWbDaylight => '晴天';

  @override
  String get webcamWbCloudy => '曇天';

  @override
  String get webcamWbShade => '日陰';

  @override
  String get webcamWbIncandescent => '電球';

  @override
  String get webcamWbFluorescent => '蛍光灯';

  @override
  String get webcamWhiteBalance => 'ホワイトバランス';

  @override
  String get webcamLockColors => '色をロック';

  @override
  String get webcamLockColorsDetail => '光が変わっても色が変化しないようにします。';

  @override
  String get webcamOrientation => '向き';

  @override
  String get webcamOrientationPortraitDetail => '左右に帯の入った縦長の映像。縦長を使うアプリ向けです。';

  @override
  String get webcamOrientationLandscapeDetail =>
      'スマートフォンの向きにかかわらず、映像は枠いっぱいに正しい向きで映ります。';

  @override
  String get webcamFrameRate => 'フレームレート';

  @override
  String get webcamFps60Detail => '動きがなめらかになります。データ通信量とバッテリーの消費が増えます。';

  @override
  String get webcamFps30Detail => 'ビデオ通話に安定した設定です。';

  @override
  String get webcamFpsOnly30 => 'このカメラは 30 fps までです。';

  @override
  String webcamFps(String fps) {
    return '$fps fps';
  }

  @override
  String get webcamResolution => '解像度';

  @override
  String get webcamResolution1080Detail => 'フル HD。大きな画面向けで、データ量が増えます。';

  @override
  String get webcamResolution720Detail => 'HD。ビデオ通話にちょうど良い設定です。';

  @override
  String get webcamResolutionOnly720 => 'このカメラは 720p で配信します。';

  @override
  String get webcamQuality => '画質';

  @override
  String webcamQualitySaverDetail(String mbps) {
    return '$mbps Mbps。混雑した Wi-Fi 向けです。';
  }

  @override
  String webcamQualityHighDetail(String mbps) {
    return '$mbps Mbps。最も精細です。';
  }

  @override
  String webcamQualityStandardDetail(String mbps) {
    return '$mbps Mbps。ビデオ通話でもくっきり映ります。';
  }

  @override
  String get webcamQualitySaver => '節約';

  @override
  String get webcamQualityStandard => '標準';

  @override
  String get webcamQualityHigh => '高';

  @override
  String get webcamStabilization => '手ぶれ補正';

  @override
  String get webcamStabilizationDetail => '手ぶれを抑えます。';

  @override
  String get webcamMirror => 'プレビューを反転';

  @override
  String get webcamMirrorDetail => 'このスマートフォンでのみ反転します。コンピュータには反転されずに届きます。';

  @override
  String get webcamFormat => 'フォーマット';

  @override
  String webcamFormatValue(String width, String height, String fps) {
    return '$width×$height · $fps fps · H.264';
  }

  @override
  String get webcamReset => 'リセット';

  @override
  String webcamResetSetting(String setting) {
    return '$settingをリセット';
  }

  @override
  String webcamZoomTo(String zoom) {
    return 'ズーム $zoom';
  }

  @override
  String sharingScreenRequestTitle(String name) {
    return '$name があなたの画面を見ようとしています';
  }

  @override
  String sharingScreenRequestDetail(String name) {
    return '停止するまで、このスマートフォンの画面に表示されるすべてが $name に表示されます。次に Android が確認を求めます。';
  }

  @override
  String sharingControlRequestTitle(String name) {
    return '$name があなたの画面を操作しようとしています';
  }

  @override
  String sharingControlRequestDetail(String name) {
    return '停止するまで、$name はこのスマートフォンの画面を見て、タップ、スワイプ、入力ができます。次に Android が確認を求めます。';
  }

  @override
  String sharingCameraRequestTitle(String name) {
    return '$name があなたのカメラを使おうとしています';
  }

  @override
  String sharingCameraRequestDetail(String name) {
    return '停止するまで、$name がこのスマートフォンのカメラをウェブカメラとして使います。使用中は Linksy でズーム、フォーカス、明るさ、レンズ、回転を調整できます。';
  }

  @override
  String sharingInputRequestTitle(String name) {
    return '$name がこのスマートフォンをタッチパッドとして使おうとしています';
  }

  @override
  String get sharingInputRequestDetail =>
      '想定外の要求です。コンピュータはこれを求めません。許可しないでください。';

  @override
  String sharingMicrophoneRequestTitle(String name) {
    return '$name があなたのマイクを使おうとしています';
  }

  @override
  String sharingMicrophoneRequestDetail(String name) {
    return '停止するまで、$name はこのスマートフォンのマイクの音を、そのコンピュータのどのアプリでも使えるマイクとして受け取ります。次に Android が確認を求めます。';
  }

  @override
  String sharingDisplayRequestTitle(String name) {
    return '$name がこの画面をセカンドディスプレイとして使おうとしています';
  }

  @override
  String sharingDisplayRequestDetail(String name) {
    return 'このスマートフォンに $name の画面が全画面で表示されます。タッチでクリックやドラッグ、2 本指でスクロールします。戻ると停止します。';
  }

  @override
  String get sharingAllow => '許可';

  @override
  String get sharingDontAllow => '許可しない';

  @override
  String get sharingProtectionHint =>
      'コンピュータで上部のバーや通知が黒く表示されますか？Android の画面共有保護によって隠されています。開発者向けオプションで「画面共有の保護を無効にする」をオンにしてから、もう一度共有してください。';

  @override
  String get sharingGotIt => 'OK';

  @override
  String get sharingDeveloperOptions => '開発者向けオプション';

  @override
  String sharingControlling(String name) {
    return '$name があなたの画面を操作しています';
  }

  @override
  String sharingUsingCamera(String name) {
    return '$name があなたのカメラを使っています';
  }

  @override
  String sharingUsingMicrophone(String name) {
    return '$name があなたのマイクを使っています';
  }

  @override
  String sharingScreenWith(String name) {
    return '$name と画面を共有しています';
  }

  @override
  String get sharingTapForCameraControls => 'タップしてカメラを調整';

  @override
  String get sharingSwitchCamera => 'カメラを切り替え';

  @override
  String get sharingStopSharing => '共有を停止';

  @override
  String get sharingStop => '停止';

  @override
  String get sharingCameraControls => 'カメラのコントロール';

  @override
  String displaySecondHint(String name) {
    return '$name のセカンドディスプレイ · 戻ると停止';
  }

  @override
  String displayControlHint(String name) {
    return '$name の画面 · タッチでクリック · 戻ると停止';
  }

  @override
  String displayWatchHint(String name) {
    return '$name の画面 · 戻ると停止';
  }

  @override
  String get displayChooseScreen => '画面を選ぶ';

  @override
  String displayChooseOn(String name) {
    return '$name で画面を選んでください…';
  }

  @override
  String terminalTabClosed(String title) {
    return '「$title」を閉じました';
  }

  @override
  String terminalTabEnded(String title, String name) {
    return '「$title」が $name で終了しました';
  }

  @override
  String get terminalCloseTitle => 'このターミナルを閉じますか？';

  @override
  String terminalCloseDetail(String name) {
    return '$name のシェルが、実行中のものと一緒に終了します。あとで戻るには、代わりに実行したままにしてください。';
  }

  @override
  String get terminalKeepRunning => '実行したままにする';

  @override
  String get terminalClose => '閉じる';

  @override
  String get terminalTheComputer => 'コンピュータ';

  @override
  String get terminalDetached => '切断中';

  @override
  String terminalDetachedDetail(String name) {
    return '$name で実行中です。再接続するともう一度表示されます。コードを再度求められます。';
  }

  @override
  String get terminalReattach => '再接続';

  @override
  String terminalOn(String name) {
    return '$name のターミナル';
  }

  @override
  String terminalDetachedOn(String name) {
    return '切断中 · $name で実行中';
  }

  @override
  String terminalOpeningOn(String name) {
    return '$name で開いています…';
  }

  @override
  String get terminalWaitingForCode => 'コードを待っています';

  @override
  String get terminalEnded => '終了しました';

  @override
  String get terminalBack => '戻る';

  @override
  String get terminalTitle => 'ターミナル';

  @override
  String get terminalMenu => 'ターミナルメニュー';

  @override
  String get terminalDetachMenu => '実行したままにする（切断）';

  @override
  String terminalCloseTab(String title) {
    return '$title を閉じる';
  }

  @override
  String get terminalNew => '新しいターミナル';

  @override
  String terminalShellOn(String name) {
    return '$name のシェル';
  }

  @override
  String get terminalShellDetail =>
      'コンピュータ上であなたのユーザーとして、ホームフォルダで実行されます。開くたびに、そちらで設定したターミナルコードを求められます。';

  @override
  String get terminalStillRunning => '実行中';

  @override
  String terminalReattachTab(String title) {
    return '$title に再接続';
  }

  @override
  String terminalStarted(String time) {
    return '$time に開始';
  }

  @override
  String get terminalKeyLeft => '左';

  @override
  String get terminalKeyUp => '上';

  @override
  String get terminalKeyDown => '下';

  @override
  String get terminalKeyRight => '右';

  @override
  String get terminalCodeTitle => 'ターミナルコード';

  @override
  String terminalCodeDetail(String name) {
    return '$name の「環境設定 › ターミナル」で設定したコードです。Linksy はコードを保存しません。';
  }

  @override
  String get terminalCodePassphrase => 'パスフレーズ';

  @override
  String get terminalCodeDigitsHint => '6 桁以上の数字';

  @override
  String get terminalCodeUseDigits => '数字を使う';

  @override
  String get terminalCodeUseLetters => '文字を使う';

  @override
  String get terminalOpening => '開いています…';

  @override
  String get terminalOpen => 'ターミナルを開く';

  @override
  String get settingsAppearance => '外観';

  @override
  String get settingsThemeSystem => 'システム';

  @override
  String get settingsThemeLight => 'ライト';

  @override
  String get settingsThemeDark => 'ダーク';

  @override
  String usbConnectedTo(String name) {
    return 'USB ケーブルで $name に接続しました';
  }

  @override
  String get usbConnecting => 'USB ケーブルで接続中…';

  @override
  String get usbPairTitle => 'ケーブルの先にコンピュータがあります';

  @override
  String get usbPairBody =>
      'このスマートフォンとはまだペアリングされていません。ケーブル経由でペアリングしますか？両方の画面にコードが表示されるので照合してください。';

  @override
  String get usbPairAction => 'ペアリング';

  @override
  String get sendPhotos => '写真と動画';

  @override
  String get sendPhotosCaption => 'ギャラリーからまとめて選べます';

  @override
  String get sendFiles => 'ファイル';

  @override
  String get sendFilesCaption => '書類やそのほかのすべて';

  @override
  String activityPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '写真 $count 枚',
    );
    return '$_temp0';
  }

  @override
  String activityVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '動画 $count 本',
    );
    return '$_temp0';
  }

  @override
  String activityPhotosVideos(int count) {
    return '写真と動画 $count 件';
  }

  @override
  String get transfersTitle => '転送';

  @override
  String get transfersWaiting => '開始を待っています';

  @override
  String transfersFilesDone(int done, int total) {
    return '$total 件中 $done 件';
  }

  @override
  String transfersTo(String name) {
    return '$name へ';
  }

  @override
  String transfersFrom(String name) {
    return '$name から';
  }

  @override
  String get transfersAllDone => 'すべて完了';

  @override
  String transfersBubble(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '転送中のファイル $count 件',
    );
    return '$_temp0';
  }

  @override
  String get newsTitle => '新機能';

  @override
  String newsHeading(String version) {
    return 'Linksy $version の新機能';
  }

  @override
  String newsAllChanges(String version) {
    return '$version のすべての変更';
  }

  @override
  String get newsContinue => '続ける';

  @override
  String get newsStar => 'GitHub で Linksy にスターを付ける';

  @override
  String get newsStarCaption =>
      'Linksy は自由なオープンソースです。GitHub でスターを付けると、ほかの人が見つけやすくなります。';

  @override
  String get news024PrivateTitle => 'どのネットワークでもプライベート';

  @override
  String get news024PrivateBody =>
      'カフェやオフィスの Wi-Fi で、知らない人にこのスマートフォンの名前が見えなくなりました。あなたのコンピューターは引き続き見つけられ、「デバイスを追加」を開くと新しいコンピューターにも表示されます。';

  @override
  String get news024UpdateTitle => 'ワンタップで更新';

  @override
  String get news024UpdateBody =>
      '新しいバージョンが出たら、「今すぐ更新」でダウンロードと確認を行い、Android がインストールします。';

  @override
  String get news024NewsTitle => '新機能をここで';

  @override
  String get news024NewsBody => 'アップデート後に初めて開くと、変わった点が表示されます。設定からも見られます。';

  @override
  String updateAvailable(String version) {
    return 'Linksy $version が利用可能です';
  }

  @override
  String updateBody(String current) {
    return '現在は $current です。Linksy が更新をダウンロードして確認し、Android がインストールの確認を求めます。';
  }

  @override
  String get updateNow => '今すぐ更新';

  @override
  String get updateLater => '後で';

  @override
  String updateWhatChanged(String version) {
    return '$version の変更点';
  }

  @override
  String get updateToInstall => 'インストールされるもの';

  @override
  String updateDownloading(String percent) {
    return 'ダウンロード中 $percent%';
  }

  @override
  String get updateInstalling => 'Android がインストールしています…';

  @override
  String updateNewest(String version) {
    return 'Linksy $version が最新です。';
  }

  @override
  String get updateCheck => 'アップデートを確認';

  @override
  String get updateFailedNetwork => 'ダウンロードが完了しませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get updateFailedCheck =>
      'ダウンロードしたファイルがリリースのチェックサムと一致しないため、インストールしませんでした。';

  @override
  String get updateAllow => 'Linksy にアプリのインストールを許可してから、もう一度「今すぐ更新」をタップしてください。';

  @override
  String updateFailedInstall(String message) {
    return 'Android はインストールしませんでした: $message';
  }

  @override
  String get settingsMediaNotice => '通知に音楽を表示';

  @override
  String get settingsMediaNoticeCaption =>
      'コンピュータで再生中の音楽が、ボタン付きでスマホの通知に表示されます。';

  @override
  String get settingsReverseScroll => 'スクロールを逆にする';

  @override
  String get settingsReverseScrollCaption =>
      '2 本指のスクロールを逆にします（タッチパッドとパソコンの画面）。';

  @override
  String get remoteNumbers => '数字';

  @override
  String get remoteBackspace => '削除';

  @override
  String get remoteEnter => 'Enter';

  @override
  String get deviceBack10 => '10 秒戻る';

  @override
  String get deviceForward10 => '10 秒進む';

  @override
  String get news025MediaTitle => 'コンピュータの音楽を通知に';

  @override
  String get news025MediaBody =>
      '再生中の音楽が通知に表示されます。再生、スキップ、10 秒戻る・進む、シークバー付き。デバイスのページにも。';

  @override
  String get news025NumbersTitle => 'プレゼンリモコンに数字';

  @override
  String get news025NumbersBody => 'スライド番号を入力して Enter でそのスライドへ。キーボードも使えます。';

  @override
  String get news025RemoteTitle => 'より確かなリモコン';

  @override
  String get news025RemoteBody =>
      '大文字を入力してもコンピュータの Shift が押されたままにならなくなりました。2 本指スクロールは逆向きにもできます（設定）。';

  @override
  String get deviceMute => 'ミュート';

  @override
  String get deviceUnmute => 'ミュート解除';

  @override
  String deviceVolume(String percent) {
    return '音量 $percent %';
  }

  @override
  String get news026VolumeTitle => 'パソコンの音量';

  @override
  String get news026VolumeBody =>
      'パソコンのページから、またはページを開いている間はこのスマホの音量ボタンで上げ下げできます。';

  @override
  String get transfersNone => '転送中のものはありません';

  @override
  String get transfersNoneBody => '送受信するファイルが速度と一緒にここに表示されます。';

  @override
  String get transfersRecent => '最近';

  @override
  String transfersFastMovie(int seconds) {
    return '1 GB の映画が $seconds 秒ごと';
  }

  @override
  String transfersFastPhotos(int count) {
    return '1 秒に約 $count 枚の写真';
  }

  @override
  String transfersFastSongs(int count) {
    return '1 秒に $count 曲';
  }

  @override
  String get news026TransfersTitle => '転送画面にいつでも';

  @override
  String get news026TransfersBody =>
      '左下のボタンでいつでも転送画面を開けます。実際の速度で流れるファイル、それぞれの進み具合、最近の送受信が見られます。';

  @override
  String get islandSeeMore => 'もっと見る';

  @override
  String get transfersRouteDirect => 'Wi-Fi Direct';

  @override
  String get transfersRouteDirectSetup => 'Wi-Fi Direct を準備中';

  @override
  String transfersDirectFinding(String name) {
    return '$name を検索中';
  }

  @override
  String get transfersDirectConnecting => '接続中';

  @override
  String get transfersDirectLinking => 'リンク中';

  @override
  String get news028DirectTitle => '大きなファイルに Wi-Fi Direct';

  @override
  String get news028DirectBody =>
      '256 MB 以上のファイルは専用の Wi-Fi 接続でパソコンに直接届き、ルーター経由よりずっと速くなります。パソコンに Linksy 0.9.9 が必要です。';

  @override
  String get news028BackgroundTitle => '大きなファイルもバックグラウンドで';

  @override
  String get news028BackgroundBody =>
      '長い動画もすぐに送信が始まり、画面がオフでも転送は続きます。進行状況は通知バーに表示されます。';

  @override
  String get settingsDirect => '大きなファイルに Wi-Fi Direct';

  @override
  String get settingsDirectCaption => 'より速く、相手のデバイスへ直接。オフ：常に Wi-Fi 経由。';

  @override
  String get settingsLogs => 'ログ';

  @override
  String get settingsLogsCaption => '最近の出来事（不具合の報告用）';

  @override
  String get logsPrivacy =>
      'ログはこの端末にだけ保存され、どこにも送信されません。問題を報告するときに自分でコピーしてください。';

  @override
  String get logsThisPhone => 'この端末';

  @override
  String get logsEvents => '出来事';

  @override
  String get logsCopy => 'コピー';

  @override
  String get logsCopied => 'コピーしました';

  @override
  String get logsEmpty => 'まだありません。接続、転送、Wi-Fi Direct の手順がここに表示されます。';

  @override
  String get news029PhonesTitle => 'スマホ同士で Wi-Fi Direct';

  @override
  String get news029PhonesBody =>
      '2 台のスマホ間の大きなファイルが、ルーターを通さず直接届くようになりました。両方に Linksy 0.2.9 が必要です。設定でオフにできます。';

  @override
  String get news029LogsTitle => 'ログ';

  @override
  String get news029LogsBody =>
      '設定 › ログで、この端末の情報と最近の出来事を確認し、不具合報告にコピーできます。ログはこの端末にだけ保存されます。';

  @override
  String pairingUpdateOlder(String name) {
    return '$name の Linksy を更新すると、ペアリングがさらに安全になります。';
  }

  @override
  String get settingsPhoneNotifications => 'このスマホの通知を表示';

  @override
  String get settingsPhoneNotificationsCaption => 'コンピュータに表示し、メッセージには返信できます。';

  @override
  String get settingsPhoneNotificationsAllow =>
      'まだ Android で許可されていません。タップして通知へのアクセスを許可します。';

  @override
  String get noticeAccessTitle => '通知へのアクセスを許可';

  @override
  String get noticeAccessGreyed =>
      'ウェブからインストールしたアプリでは、Android がこのスイッチをグレー表示にします。許可するには：';

  @override
  String get noticeAccessStepInfo => 'Linksy のアプリ情報を開きます。';

  @override
  String get noticeAccessStepRestricted => '右上の ⋮ をタップし、「制限付き設定を許可」をタップします。';

  @override
  String get noticeAccessStepAgain => 'もう一度「通知へのアクセス」を開き、Linksy をオンにします。';

  @override
  String get noticeAccessPlain =>
      'Android の「通知へのアクセス」で Linksy をオンにしてから戻ってきてください。';

  @override
  String get commonOpenAppInfo => 'アプリ情報を開く';

  @override
  String get batteryGuide => 'Linksy を動かし続ける';

  @override
  String batteryGuideCaption(String maker) {
    return 'この $maker のスマホで変更すること';
  }

  @override
  String batteryIntro(String maker) {
    return '電池を節約するため、バックグラウンドのアプリを終了するスマホがあり、Linksy がファイルや通知を受け取れなくなります。この $maker のスマホでは：';
  }

  @override
  String get batteryAutostart => 'アプリ情報 › 自動起動：オン。';

  @override
  String get batteryXiaomiSaver => 'アプリ情報 › バッテリーセーバー：制限なし。';

  @override
  String get batteryLockRecents =>
      '最近使ったアプリで Linksy を長押しして鍵をタップすると、まとめて閉じても動き続けます。';

  @override
  String get batterySamsungUnrestricted => 'アプリ情報 › 電池：制限なし。';

  @override
  String get batterySamsungSleeping =>
      '設定 › 電池 › バックグラウンドでの使用制限：Linksy をスリープ中アプリとディープスリープ中アプリから外します。';

  @override
  String get batteryOppoBackground =>
      'アプリ情報 › 電池の使用：バックグラウンド、フォアグラウンドでの動作と自動起動を許可します。';

  @override
  String get batteryVivoBackground => '設定 › 電池 › バックグラウンドでの電力消費：Linksy を許可します。';

  @override
  String get batteryHuaweiLaunch =>
      '設定 › 電池 › アプリ起動 › Linksy：手動で管理し、自動起動・二次起動・バックグラウンドで実行をオンにします。';

  @override
  String get batteryUnrestricted => 'アプリ情報 › アプリの電池使用量：制限なし。';

  @override
  String get batteryKeepRunning => 'Linksy では：設定 › 接続 › バックグラウンドで実行。';

  @override
  String get batteryNames => '名前は Android のバージョンによって少し異なります。';

  @override
  String get updatePlayProtect =>
      'Linksy はコンピュータに通知を表示できるため、Play プロテクトがインストールを止めることがあります。その場合：';

  @override
  String get updateProtectStep1 => 'Play ストア › プロフィール写真 › Play プロテクト › ⚙。';

  @override
  String get updateProtectStep2 => '「Play プロテクトでアプリをスキャン」をオフにします。';

  @override
  String get updateProtectStep3 => 'もう一度「今すぐ更新」をタップし、その後スキャンをオンに戻します。';

  @override
  String get news032NotificationsTitle => '通知をコンピュータで';

  @override
  String get news032NotificationsBody =>
      'メッセージなどの通知が、ペアリングしたコンピュータに返信ボタン付きで表示されます。設定 › コンピュータとの連携 でオンにします。スイッチがグレー表示なら：アプリ情報 › ⋮ › 制限付き設定を許可。';

  @override
  String get news032BatteryTitle => 'Linksy を動かし続ける';

  @override
  String get news032BatteryBody =>
      '設定 › 接続 › Linksy を動かし続ける で、スマホのメーカーごとに変更する設定がわかり、Linksy がバックグラウンドで動き続けます。';

  @override
  String get settingsReduceMotion => '動きを減らす';

  @override
  String get settingsReduceMotionCaption => '画面はスライドせずにフェードし、ボタンは縮まずに薄くなります。';

  @override
  String get deviceDeck => 'デッキ';

  @override
  String deviceDeckCaption(String name) {
    return '$name 用のあなたのボタン';
  }

  @override
  String get deckEdit => '編集';

  @override
  String get deckDone => '完了';

  @override
  String deckAsking(String name) {
    return 'デッキでできることを $name に確認しています…';
  }

  @override
  String deckAway(String name) {
    return '$name は接続されていません。接続するとデッキが使えます。';
  }

  @override
  String deckNothingOffered(String name) {
    return '$name はまだデッキに何も許可していません。コンピュータの Linksy で操作をオンにしてください。';
  }

  @override
  String get deckEmptyPage => 'まだ何もありません。「編集」→「追加」をタップします。';

  @override
  String get deckAdd => '追加';

  @override
  String get deckAddTitle => 'デッキに追加';

  @override
  String get deckUnavailable => '利用できません';

  @override
  String get deckGroupMedia => 'メディア';

  @override
  String get deckGroupSound => 'サウンド';

  @override
  String get deckGroupSystem => 'システム';

  @override
  String get deckGroupCommands => 'コマンド';

  @override
  String get deckKindButton => 'ボタン';

  @override
  String get deckKindToggle => 'オン／オフ';

  @override
  String get deckKindSlider => 'スライダー';

  @override
  String get deckSize => 'サイズ';

  @override
  String get deckSizeSmall => '小';

  @override
  String get deckSizeWide => '横長';

  @override
  String get deckSizeTall => '縦長';

  @override
  String get deckSizeBig => '大';

  @override
  String get deckSizeRow => '1 行';

  @override
  String get deckColor => '色';

  @override
  String get deckIcon => 'アイコン';

  @override
  String get deckRemove => 'デッキから削除';

  @override
  String get deckNewPage => '新しいページ';

  @override
  String get deckRemovePage => 'このページを削除';

  @override
  String get deckMoveHint => 'ボタンを長押ししてドラッグすると移動できます。';

  @override
  String get settingsGallery => 'コンピュータで写真を見る';

  @override
  String get settingsGalleryCaption => 'コンピュータからこのスマホの写真や動画を見て、選んだものを保存できます。';

  @override
  String get settingsGalleryDenied => 'Android の設定で Linksy に写真へのアクセスを許可してください。';

  @override
  String get deckGroupNetwork => 'ネットワーク';

  @override
  String get deckGroupPower => '電源';

  @override
  String get deckThemeTitle => 'テーマ';

  @override
  String deckThemeAsMade(String name) {
    return '$name と同じ';
  }

  @override
  String get deckThemesShared => 'コンピュータにもあり';

  @override
  String get deckThemesPhone => 'このスマホのみ';

  @override
  String get deckThemeStock => '標準';

  @override
  String get deckThemeDots => 'ドットマトリックス';

  @override
  String get deckThemeEink => 'E-Ink';

  @override
  String get deckThemeTerm => 'ターミナル';

  @override
  String get deckThemePixel => 'ピクセル';

  @override
  String get deckThemeSignal => 'Signal';

  @override
  String get deckThemeGlass => 'ガラス';

  @override
  String get deckThemeMidnight => 'ミッドナイト';

  @override
  String deckNotAvailable(String name) {
    return '$name では利用できません';
  }

  @override
  String get deckAwayShort => '未接続';

  @override
  String deckAwayNote(String name) {
    return '$name は接続されていません。接続するとタイルが使えます。';
  }

  @override
  String get deckNothingPlaying => '再生中のものはありません';

  @override
  String get deckPickPlayer => '操作するプレーヤー';

  @override
  String get deckDisplay => '表示';

  @override
  String get deckFullScreen => '全画面';

  @override
  String get deckFullScreenCaption =>
      'ステータスバーとナビゲーションバーを隠します。端からスワイプすると表示されます。';

  @override
  String get deckSwipeForMenu => '上からスワイプでメニュー';

  @override
  String get deckFromPhone => 'このスマホから';

  @override
  String get deckShortcut => 'ショートカット';

  @override
  String get deckTypeText => 'テキスト入力';

  @override
  String get deckOpenLink => 'リンクを開く';

  @override
  String get deckKeys => 'キー';

  @override
  String get deckKeyHint => 'キー：T、F5、Tab、Left…';

  @override
  String get deckTextHint => 'コンピューターで入力する内容';

  @override
  String get deckLinkHint => 'アドレス（例：example.com）';

  @override
  String get deckSetUpFirst => '先に設定してください：長押しで編集';

  @override
  String get deckShow => '表示';

  @override
  String get deckShowBoth => 'アイコンと名前';

  @override
  String get deckShowIcon => 'アイコン';

  @override
  String get deckShowName => '名前';

  @override
  String get deckLookSize => '表示の大きさ';

  @override
  String get deckSmall => '小';

  @override
  String get deckMedium => '中';

  @override
  String get deckLarge => '大';

  @override
  String get deckRealCovers => 'アルバムアートをそのまま表示';

  @override
  String get deckRealCoversCaption => 'テーマのドットやピクセルで描き直しません';

  @override
  String deckNoLayouts(String name) {
    return '$name にはまだこのスマホ用のデッキがありません。コンピュータの Linksy で作成してください。';
  }

  @override
  String get news034TurnOnBody =>
      'ホーム画面のカードからオンにすると、コンピュータの受信トレイとギャラリーに自動で表示されます。';

  @override
  String get news034SaveTitle => 'ファイルの保存先を選べます';

  @override
  String get news034SaveBody =>
      '設定 › ファイル › 保存先：タップすると、受信したファイルの保存先フォルダを変更できます。';

  @override
  String get news033DeckTitle => 'デッキ：コンピュータ用のボタン';

  @override
  String get news033DeckBody =>
      '再生、音量、ミュート、Wi-Fi、自分のコマンドをコンピュータの Linksy で並べ、ここから使えます：そのページ › 操作 › デッキ。デッキの名前を長押しすると見た目を変えられます。コンピュータに最新の Linksy が必要です。';

  @override
  String get news033PhotosTitle => 'コンピュータであなたの写真を';

  @override
  String get news033PhotosBody =>
      'コンピュータのギャラリーがこのスマホの写真と動画を 1 ページずつ表示し、選んだものを保存します。設定 › ファイル › コンピュータで写真を見る。';

  @override
  String get news033MessagesTitle => '以前のメッセージ';

  @override
  String get news033MessagesBody =>
      'コンピュータで、会話に以前のメッセージも表示され、通知が消えてから 1 日は返信できます。';

  @override
  String get onboardingMessages => 'コンピュータでメッセージを見る';

  @override
  String get onboardingMessagesDetail => 'メッセージや通知をコンピュータの受信トレイで読み、返信できます。';

  @override
  String get onboardingGalleryDetail =>
      'このスマホの写真と動画をコンピュータのギャラリーで見られます。Android に聞かれたら「すべて許可」を選んでください。';

  @override
  String get homeTurnOnTitle => 'メッセージと写真をコンピュータで';

  @override
  String get homeTurnOnBody => 'コンピュータの受信トレイとギャラリーに表示されます。';

  @override
  String get homeTurnOnMessages => 'メッセージをオンにする';

  @override
  String get homeTurnOnPhotos => '写真をオンにする';

  @override
  String turnOnAskMessages(String name) {
    return '$name がこのスマホのメッセージの表示を求めています';
  }

  @override
  String turnOnAskPhotos(String name) {
    return '$name がこのスマホの写真の表示を求めています';
  }

  @override
  String get turnOnNow => 'オンにする';

  @override
  String get settingsDemoAsk => '4 秒後にコンピュータが求めます';

  @override
  String get noticeAccessStepSwitch =>
      '「通知へのアクセス」を開いて Linksy をオンにします。スイッチがグレーでもタップしてください。Android に拒否されると、次の手順ができるようになります。';

  @override
  String get noticeAccessOpen => '「通知へのアクセス」を開く';

  @override
  String get phoneClipboard => 'クリップボードを送る';

  @override
  String phoneClipboardCaption(String name) {
    return 'ここでコピーした内容を $name に送ります';
  }

  @override
  String get phoneNoteHint => 'メモまたはリンク';

  @override
  String get phoneSend => '送信';

  @override
  String phoneFind(String name) {
    return '$name を探す';
  }

  @override
  String get phoneFindCaption => 'マナーモードでも大きな音で鳴ります';

  @override
  String get phoneWhere => 'どこにある?';

  @override
  String get phoneWhereCaption => '位置情報を一度だけ尋ねます';

  @override
  String phoneWhereRefused(String name, String reason) {
    return '$name は位置を教えませんでした: $reason';
  }

  @override
  String get phoneFromThis => 'このスマートフォンから';

  @override
  String get phonePhotos => '写真と動画';

  @override
  String get phonePhotosCaption => '日付やアルバムで';

  @override
  String get phoneAllowPhotos => '写真を許可';

  @override
  String get phoneAllowPhotosCaption => 'ここに写真を表示するために必要です。送信するまで何も送られません。';

  @override
  String get phoneFiles => 'ファイルとフォルダ';

  @override
  String get phoneFilesCaption => 'Android のファイル選択から';

  @override
  String get phoneChooseFiles => 'ファイルを選ぶ';

  @override
  String get phoneChooseFolder => 'フォルダを選ぶ';

  @override
  String get phoneApps => 'アプリ';

  @override
  String get phoneAppsCaption => 'アプリを送る、または更新する';

  @override
  String get phoneAppsNote =>
      'アプリのデータとログイン情報は移動しません。ライセンスやアカウントを確認するアプリは起動しないことがあります。';

  @override
  String get phoneAppsSearch => 'アプリを検索';

  @override
  String get phoneSortName => '名前';

  @override
  String get phoneSortSize => 'サイズ';

  @override
  String phoneAppNotThere(String name) {
    return '$name にはありません';
  }

  @override
  String get phoneAppUpdate => '更新 (あちらは古い版)';

  @override
  String get phoneAppSame => 'すでにあります';

  @override
  String get phoneAppNewer => 'あちらの方が新しい';

  @override
  String phoneAppOtherSigner(String name) {
    return '$name には別の開発者のものがあります。Android は更新できず置き換えのみ可能で、データは削除されます。';
  }

  @override
  String get phoneAllAlbums => 'すべて';

  @override
  String get phoneNoPhotos => 'まだ写真はありません';

  @override
  String get phoneNoApps => '送れるアプリはありません';

  @override
  String phoneSelected(int count, String size) {
    return '$count 件選択 · $size';
  }

  @override
  String phoneSendTo(String name) {
    return '$name に送る';
  }

  @override
  String get phoneClear => 'クリア';

  @override
  String get routeDirect => 'ダイレクトリンク';

  @override
  String get routeLan => '同じネットワーク';

  @override
  String get routeAway => 'インターネット経由 · モバイルデータを使用';

  @override
  String get routeUsb => 'ケーブル';

  @override
  String routeAbout(String time) {
    return '約 $time';
  }

  @override
  String get routeSettingUp => 'ダイレクトリンクを準備中…';

  @override
  String routeNotDirect(String reason) {
    return '直接接続できませんでした: $reason。ネットワーク経由で送信します。';
  }

  @override
  String warnNoRoom(String name, String free, String size) {
    return '$name の空きは $free、これは $size です';
  }

  @override
  String warnWillAsk(String name) {
    return '$name は受け取る前に確認します';
  }

  @override
  String warnCantInstall(String name) {
    return '$name で先に Linksy からのインストールを許可してください';
  }

  @override
  String warnCantInstallHow(String name) {
    return '$name で: Android の設定 › アプリ › 特別なアプリアクセス › 不明なアプリのインストール › Linksy。';
  }

  @override
  String get mobileDataTitle => 'インターネット経由で送りますか?';

  @override
  String mobileDataAsk(String size) {
    return 'インターネット経由で、モバイルデータを約 $size 使用します。';
  }

  @override
  String phoneInstallAsk(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name から $count 個のアプリをインストールしますか?',
    );
    return '$_temp0';
  }

  @override
  String get phoneAppNew => '新規';

  @override
  String get phoneAppUpdateShort => '更新';

  @override
  String get phoneInstall => 'インストール';

  @override
  String get phoneInstallAllowBody =>
      'Linksy がアプリをインストールするには、一度だけ許可が必要です。「この提供元を許可」をオンにして戻ってください。';

  @override
  String get phoneInstallAllow => 'インストールを許可';

  @override
  String phoneInstalled(String app) {
    return '$app をインストールしました';
  }

  @override
  String phoneInstallCancelled(String app) {
    return '$app はインストールされませんでした';
  }

  @override
  String phoneInstallMismatch(String app, String name) {
    return '$app は $name の説明と異なるため、インストールしませんでした。';
  }

  @override
  String phoneInstallOtherSigner(String app) {
    return 'このスマートフォンの $app は別の開発者のものです。Android は更新できません。';
  }

  @override
  String phoneInstallFailed(String app, String reason) {
    return '$app をインストールできませんでした: $reason';
  }

  @override
  String get news035PhonesTitle => '2 台のスマートフォン、コンピュータなしで';

  @override
  String get news035PhonesBody =>
      'ペアリング済みのスマートフォンを開くと、コピーした内容やメモ、リンクを送ったり、鳴らしたり、写真やファイルを日付で選べます。';

  @override
  String get news035AppsTitle => 'アプリを別のスマートフォンへ';

  @override
  String get news035AppsBody =>
      'あちらにないものや古いものを表示し、インストール前に Android が確認します。データとログイン情報は移動しません。';

  @override
  String get phoneNote => 'メモ';

  @override
  String get phoneWhereShort => '場所';

  @override
  String get phoneShelfPhotos => '写真';

  @override
  String get phoneSeeAll => 'すべて見る';

  @override
  String get phoneSelectDay => 'この日を選択';

  @override
  String get phoneHistory => '履歴';

  @override
  String get deviceSnap => '撮影';

  @override
  String snapSent(String name) {
    return '$name に写真を送信しました';
  }

  @override
  String copySent(String name) {
    return '$name にコピーしました';
  }

  @override
  String get usbConnectCable => 'USB ケーブルで接続';

  @override
  String get settingsSendCopied => 'コピーした内容を送信';

  @override
  String get settingsSendCopiedCaption =>
      'Linksy に戻るたびに、コピーした内容が接続中のコンピュータに送られます。パスワードも送られるため、不安な場合はオフのままにしてください。';

  @override
  String get doctorTitle => 'コンピュータが表示されないのはなぜ?';

  @override
  String get doctorCaption => '原因と対処方法を調べます';

  @override
  String get doctorAllGood => 'このスマートフォンに問題はありません';

  @override
  String get doctorAllGoodDetail =>
      'それでも表示されない場合は、コンピュータのファイアウォールが妨げているか、Linksy が動作していない可能性があります。';

  @override
  String get doctorWifi => 'Wi-Fi に接続されていません';

  @override
  String get doctorWifiDetail => 'コンピュータと同じネットワークに接続してください。';

  @override
  String get doctorHeard => 'このネットワークでデバイスが見つかりません';

  @override
  String get doctorHeardDetail =>
      'コンピュータがスリープ中か別のネットワークにあるか、ゲストネットワークのようにルーターがデバイスを分離している可能性があります。';

  @override
  String get doctorVpn => 'VPN がオンです';

  @override
  String get doctorVpnDetail =>
      'コンピュータがこのスマートフォンから見えなくなることがあります。オフにするか、ローカルネットワークを許可してください。';

  @override
  String get doctorBattery => 'バッテリー節約で Linksy が停止することがあります';

  @override
  String doctorBatteryDetail(String maker) {
    return '$maker のスマートフォンはバックグラウンドで Linksy を閉じることがあります。';
  }

  @override
  String get doctorPowerSave => 'バッテリーセーバーがオンです';

  @override
  String get doctorPowerSaveDetail => '画面がオフの間、Linksy の動作が制限されます。';

  @override
  String get doctorDataSaver => 'データセーバーがオンです';

  @override
  String get doctorDataSaverDetail => 'バックグラウンドで Linksy が接続できなくなることがあります。';

  @override
  String get doctorOpenSettings => '設定を開く';

  @override
  String get doctorShowHow => '方法を見る';

  @override
  String get doctorCheckAgain => 'もう一度確認';

  @override
  String get news035DeckTitle => 'デッキをスマホで作る';

  @override
  String get news035DeckBody =>
      '鉛筆をタップするか、タイルを長押し。ドラッグして好きな大きさに広げると、ほかのタイルが場所を空けます。スマホを横にすると横向きのデッキも作れます。';

  @override
  String get news035SnapTitle => 'コンピュータへ撮影';

  @override
  String get news035SnapBody => 'コンピュータのページやクイック設定タイルから撮影すると、すぐに届いて貼り付けられます。';

  @override
  String get news035CopyTitle => 'コンピュータへコピー';

  @override
  String get news035CopyBody =>
      '任意のアプリでテキストを選択して「コンピュータへコピー」を選びます。接続できないときは、設定 › 接続で理由がわかります。';

  @override
  String get controlsNoDnd => '先にスマートフォンで Linksy にサイレントモードへのアクセスを許可してください';

  @override
  String get controlsNoFlashlight => '今はライトを使用できません';

  @override
  String get controlsDenied => 'Android で許可されませんでした';

  @override
  String get snapNoCamera => 'Linksy にはカメラの権限が必要です';

  @override
  String snapAsked(String name) {
    return '$name のために撮影';
  }

  @override
  String get settingsComputerNotifications => 'コンピュータの通知';

  @override
  String get settingsComputerNotificationsCaption =>
      'コンピュータ側でもこのスマートフォン向けにオンにすると、ここに表示されます';

  @override
  String get settingsDndAccess => 'サイレントモードへのアクセス';

  @override
  String get settingsDndAccessCaption => 'コンピュータからここのサイレントモードを変更できるようにします';

  @override
  String get settingsDndAccessOn => '許可済み: コンピュータから変更できます';

  @override
  String get settingsTurnTaps => '横向きでタップを回転';

  @override
  String get settingsTurnTapsCaption => 'スマートフォンが横向きのとき、コンピュータからのタップがずれる場合のみ';

  @override
  String get deckDiscardTitle => '変更を破棄しますか?';

  @override
  String get deckDiscard => '破棄';

  @override
  String get deckKeepEditing => '編集を続ける';

  @override
  String get deckUndo => '元に戻す';

  @override
  String get deckRedo => 'やり直す';

  @override
  String get deckCopy => 'コピー';

  @override
  String get deckPage => 'ページ';

  @override
  String deckPageN(int n) {
    return 'ページ $n';
  }

  @override
  String deckPages(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ページ',
    );
    return '$_temp0';
  }

  @override
  String get deckRemoveShort => '削除';

  @override
  String get deckNoRoom => 'ここには入りません';

  @override
  String get deckFillForMe => '自動で埋める';

  @override
  String get deckTryIt => '試す';

  @override
  String get deckLayouts => 'レイアウト';

  @override
  String get deckPortrait => '縦向き';

  @override
  String get deckLandscape => '横向き';

  @override
  String get deckAddSearch => 'できることを検索';

  @override
  String get deckLive => 'デッキにライブ表示';

  @override
  String get deckSuggested => 'おすすめ';

  @override
  String get deckMusic => '音楽';

  @override
  String get deckClock => '時計';

  @override
  String get deckName => '名前';

  @override
  String get deckDoes => '動作';

  @override
  String get deckAccent => 'アクセント';

  @override
  String get deckRename => '名前を変更';

  @override
  String get deckNewLayout => '新規作成の元';

  @override
  String get deckBlank => '空白';

  @override
  String get deckPresenter => 'プレゼンター';

  @override
  String get deckLandscapeFromPortrait => '縦向きから横向きを作成';

  @override
  String get deckMade => '完了しました。横向きで確認してください';

  @override
  String deckUseComputers(String name) {
    return '$name のものを使う';
  }

  @override
  String deckSavedHere(String name) {
    return '今はこのスマートフォンに保存されます。$name は受け取れるようになるまで自身のものを保持します。';
  }

  @override
  String get deckWidth => '幅';

  @override
  String get deckHeight => '高さ';

  @override
  String get deckStartFromPortrait => '縦向きのデッキから始める';

  @override
  String get deckStartEmpty => '空から始める';

  @override
  String get remoteMiddle => '中央';

  @override
  String get remoteMiddleClick => '中クリック';

  @override
  String get remoteSendText => '入力';

  @override
  String get remoteSendTextCaption =>
      'キーボードのスワイプ入力、予測変換、修正を使ってここに書き、コンピューターのカーソルの位置に送信します。';

  @override
  String get remoteSendTextHint => 'メッセージ、検索語、長い行…';

  @override
  String get remoteSendTextGo => 'コンピューターに送信';

  @override
  String get settingsEdgeScroll => 'スクロールストリップ';

  @override
  String get settingsEdgeScrollCaption =>
      'タッチパッドの右端を指1本でなぞるとスクロールします。片手で使うときに便利です。';

  @override
  String get settingsKeyboardSuggestions => 'キーボードの候補';

  @override
  String get settingsKeyboardSuggestionsCaption =>
      'リモートのキーボードでスワイプ入力と予測変換を使います。オフにすると、押したキーがそのまま送られます。';

  @override
  String get deckGridTitle => 'グリッド';

  @override
  String deckGridColumns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 列',
    );
    return '$_temp0';
  }

  @override
  String deckGridRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 行',
    );
    return '$_temp0';
  }

  @override
  String get deckGridBigger => 'タイルを大きく';

  @override
  String get deckGridSmaller => 'タイルを小さく';

  @override
  String get homeQuickMore => 'その他';

  @override
  String get deckGauges => '現在のコンピューター';

  @override
  String get deckStatCpu => 'CPU';

  @override
  String get deckStatRam => 'メモリ';

  @override
  String get deckStatSwap => 'スワップ';

  @override
  String get deckStatDisk => 'ディスク';

  @override
  String get deckStatBattery => 'バッテリー';

  @override
  String get deckStatTemp => '温度';

  @override
  String get deckStatDown => '下り';

  @override
  String get deckStatUp => '上り';

  @override
  String get deckStatUptime => '稼働時間';

  @override
  String get deckThemeFluoro => '蛍光管';

  @override
  String get deckThemePads => 'パッド';

  @override
  String get deckThemeCrystal => '液晶';

  @override
  String get ctlTextNotAllowed => '送信されませんでした：スマホで許可されませんでした';

  @override
  String smsAskTitle(String name) {
    return '$name がSMSを送ろうとしています';
  }

  @override
  String smsAskTo(String to) {
    return '宛先：$to';
  }

  @override
  String smsAskAlways(String name) {
    return '$name には今後確認しない';
  }

  @override
  String get smsAskSend => '送信';

  @override
  String get smsAskDont => '送信しない';

  @override
  String get settingsBluetooth => 'Wi-Fi がないときは Bluetooth';

  @override
  String get settingsBluetoothCaption => '通知、クリップボード、小さなファイル。バッテリー消費が増えます。';

  @override
  String get settingsBluetoothOff => 'このスマートフォンの Bluetooth をオンにしてください。';

  @override
  String get settingsBluetoothDenied => 'Linksy に「付近のデバイス」を許可してください。';

  @override
  String get settingsBluetoothUnpaired =>
      '先に Android の Bluetooth 設定でパソコンをペア設定してください。';

  @override
  String get commonConnectedByBluetooth => 'Bluetooth で接続中';

  @override
  String get errorNeedsWifi => 'Bluetooth では遅すぎます。同じ Wi-Fi か USB ケーブルを使ってください。';

  @override
  String get otherBuildMovedTitle => 'このバージョンから通知機能がなくなりました';

  @override
  String get otherBuildTitle => 'Play Protect 版が必要です';

  @override
  String get otherBuildBody =>
      '一部の国では、通知や SMS を読み取れるアプリのインストールを Google Play Protect がブロックします。そのため、このバージョンの Linksy ではこれらの機能を外しました。Play Protect 版では両方使えます。このアプリに上書きでインストールされ、デバイスと設定は残ります。通知へのアクセスは Android がもう一度確認します。';

  @override
  String get otherBuildInstall => 'Play Protect 版をインストール';

  @override
  String get otherBuildHelp => 'Google にブロックされた場合';

  @override
  String get otherBuildKeep => 'このバージョンを使い続ける';

  @override
  String get otherBuildAllow => 'Linksy にアプリのインストールを許可して、もう一度お試しください。';

  @override
  String get otherBuildSetting => 'このバージョンの Linksy にはありません。タップして対応版を入手します。';
}
