// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Linksy';

  @override
  String get onboardingWelcome => 'Welcome to Linksy';

  @override
  String get onboardingChooseLanguage => 'Choose your language';

  @override
  String get onboardingLanguageHint => 'You can change it later in Settings.';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingSetUpTitle => 'Set up Linksy';

  @override
  String get onboardingSetUpSubtitle =>
      'Choose what Linksy may do. Nothing leaves this phone until you say so.';

  @override
  String get onboardingNotifications => 'Notifications';

  @override
  String get onboardingNotificationsDetail =>
      'Files arriving, and when a computer uses your screen, camera or microphone, with a button to stop.';

  @override
  String get onboardingCamera => 'Camera';

  @override
  String get onboardingCameraDetail =>
      'Scans pairing QR codes, and lets a computer use it as a webcam when you allow it.';

  @override
  String get onboardingAway => 'Away from home';

  @override
  String get onboardingAwayDetail =>
      'Reach your computers over the internet when you\'re not on the same Wi-Fi. Encrypted end to end.';

  @override
  String get onboardingBackground => 'Keep running in the background';

  @override
  String get onboardingBackgroundDetail =>
      'Files and calls keep working when Linksy is closed. Shows a quiet notification.';

  @override
  String get onboardingFolder => 'Share a folder with computers';

  @override
  String get onboardingFolderDetail =>
      'Your computers can open one folder you choose in their Files app.';

  @override
  String get onboardingPhotos => 'Photo backup folder';

  @override
  String get onboardingPhotosDetail =>
      'Choose your camera folder to back up new photos to a computer. Turned on per computer.';

  @override
  String get onboardingLocate => 'Let computers locate this phone';

  @override
  String get onboardingLocateDetail =>
      'A computer can ask where this phone is, once. Nothing is kept.';

  @override
  String get onboardingAllow => 'Allow';

  @override
  String get onboardingAllowed => 'Allowed';

  @override
  String get onboardingChooseFolder => 'Choose';

  @override
  String onboardingFolderChosen(String folder) {
    return '“$folder”';
  }

  @override
  String get onboardingAnytime =>
      'You can turn any of these on or off anytime in Settings.';

  @override
  String get onboardingStart => 'Start using Linksy';

  @override
  String get onboardingBack => 'Back';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageDone => 'Done';

  @override
  String get ctlClipboardFileTooBig =>
      'Only a file up to 10 MB fits on the clipboard.';

  @override
  String get ctlClipboardCopyFailed => 'Couldn’t put it on the clipboard';

  @override
  String get ctlLocateOff => 'Locating is turned off in Linksy on this phone';

  @override
  String get ctlTextsOff => 'Texting is turned off in Linksy on this phone';

  @override
  String get ctlYourComputer => 'your computer';

  @override
  String get ctlAnd => 'and';

  @override
  String ctlKeepingLocked(String names) {
    return 'Keeping $names locked when you leave';
  }

  @override
  String get ctlStayingConnected => 'Staying connected to your computers';

  @override
  String ctlTransferRequest(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name wants to send you $count files',
      one: '$name wants to send you a file',
    );
    return '$_temp0';
  }

  @override
  String get ctlClipboardEmpty => 'The clipboard is empty.';

  @override
  String get ctlClipboardTooMuch =>
      'The clipboard holds too much text to send.';

  @override
  String get ctlPing => 'Ping';

  @override
  String ctlPingFrom(String name) {
    return 'From $name';
  }

  @override
  String get ctlTextTooMuch => 'That’s too much text to send.';

  @override
  String get ctlDeclined => 'Declined';

  @override
  String get ctlScreenPermission =>
      'Sharing the screen needs Android’s permission to capture it.';

  @override
  String get ctlCameraPermission =>
      'Linksy needs the camera permission to work as a webcam.';

  @override
  String get ctlMicrophonePermission =>
      'Linksy needs the microphone permission to be a microphone.';

  @override
  String get ctlTerminalTitle => 'Terminal';

  @override
  String get errorThatDevice => 'That device';

  @override
  String get errorOtherDevice => 'The other device';

  @override
  String get errorComputerOnCable => 'The computer on the cable';

  @override
  String errorDeviceAt(String address) {
    return 'The device at $address';
  }

  @override
  String errorUnreachable(String name) {
    return '$name isn\'t reachable. Check that it\'s on and on this network.';
  }

  @override
  String errorDeclined(String name) {
    return '$name declined.';
  }

  @override
  String errorTimeout(String name) {
    return '$name didn\'t answer in time.';
  }

  @override
  String errorNotPaired(String name) {
    return '$name isn\'t paired anymore. Pair again to share.';
  }

  @override
  String errorUnsupported(String name) {
    return '$name can\'t do that yet.';
  }

  @override
  String errorNotFromAway(String name) {
    return '$name allows that only on the same network. Its owner can allow everything from away for this phone.';
  }

  @override
  String get errorInvalid => 'That didn’t work.';

  @override
  String get errorSomethingWrong => 'Something went wrong.';

  @override
  String errorSomethingWrongDetail(String detail) {
    return 'Something went wrong: $detail';
  }

  @override
  String get terminalRefusedComputer => 'The computer';

  @override
  String get terminalRefusedCode => 'Wrong code.';

  @override
  String terminalRefusedCodeTries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wrong code, $count tries left.',
      one: 'Wrong code, 1 try left.',
    );
    return '$_temp0';
  }

  @override
  String terminalRefusedLocked(String name) {
    return 'Too many wrong codes. Unlock the terminal on $name.';
  }

  @override
  String terminalRefusedOff(String name) {
    return 'On $name, open this phone’s page and allow the terminal there.';
  }

  @override
  String terminalRefusedAway(String name) {
    return '$name allows a terminal only on the same network, unless “Allow Everything From Away” is on there.';
  }

  @override
  String terminalRefusedUnsupported(String name) {
    return '$name can\'t open a terminal.';
  }

  @override
  String terminalRefusedLimit(String name) {
    return '8 terminals already run on $name for this phone. Close one first.';
  }

  @override
  String terminalRefusedDeclined(String name) {
    return '$name didn’t allow it.';
  }

  @override
  String modelDescription(String os, String kind) {
    return '$os $kind';
  }

  @override
  String get modelKindDesktop => 'desktop';

  @override
  String get modelKindLaptop => 'laptop';

  @override
  String get modelKindPhone => 'phone';

  @override
  String get modelKindTablet => 'tablet';

  @override
  String get modelOsUnknown => 'Unknown';

  @override
  String get deviceNothingOfKind => 'Nothing of that kind yet.';

  @override
  String deviceBattery(int level) {
    return '$level%';
  }

  @override
  String deviceBatteryCharging(int level) {
    return '$level%, charging';
  }

  @override
  String deviceReachableUntil(String day) {
    return 'Reachable from away until $day';
  }

  @override
  String get deviceLocksWhenLeave => 'Locks when you leave with this phone';

  @override
  String get deviceBack => 'Back';

  @override
  String get deviceMore => 'More';

  @override
  String deviceShortId(String id) {
    return 'ID $id';
  }

  @override
  String get deviceChangePicture => 'Change picture';

  @override
  String get deviceAddPicture => 'Add a picture';

  @override
  String get deviceRemovePicture => 'Remove picture';

  @override
  String get deviceForgetThis => 'Forget this device';

  @override
  String deviceForgetTitle(String name) {
    return 'Forget $name?';
  }

  @override
  String get deviceForgetBody =>
      'You’ll need to pair again to share with it. Its activity on this phone is cleared too.';

  @override
  String get deviceForget => 'Forget';

  @override
  String get deviceCancel => 'Cancel';

  @override
  String get deviceSendFiles => 'Send files';

  @override
  String get deviceSendFilesCaption => 'Photos, documents, anything';

  @override
  String get deviceClipboard => 'Clipboard';

  @override
  String get deviceClipboardCaption => 'Send what you copied';

  @override
  String get devicePing => 'Ping';

  @override
  String get devicePingCaption => 'Make it chime';

  @override
  String get deviceRemote => 'Remote';

  @override
  String get deviceRemoteCaption => 'Touchpad and slides';

  @override
  String get deviceRinging => 'Ringing…';

  @override
  String get deviceFindIt => 'Find it';

  @override
  String get deviceTapToStop => 'Tap to stop';

  @override
  String get deviceFindItCaption => 'Make it ring loudly';

  @override
  String get devicePrevious => 'Previous';

  @override
  String get devicePause => 'Pause';

  @override
  String get devicePlay => 'Play';

  @override
  String get deviceNext => 'Next';

  @override
  String deviceAllowOn(String name) {
    return 'Allow it on $name…';
  }

  @override
  String get deviceSeeScreen => 'See its screen';

  @override
  String get deviceSeeScreenCaption =>
      'Watch it here, or control it with touch';

  @override
  String get deviceWatch => 'Watch';

  @override
  String get deviceControl => 'Control';

  @override
  String get deviceTerminal => 'Terminal';

  @override
  String deviceTerminalShell(String name) {
    return 'A shell on $name, locked by its code';
  }

  @override
  String deviceTerminalsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count terminals open',
      one: '1 terminal open',
    );
    return '$_temp0';
  }

  @override
  String get deviceFilterAll => 'All';

  @override
  String get deviceFilterFiles => 'Files';

  @override
  String get deviceFilterClipboard => 'Clipboard';

  @override
  String get deviceFilterLinks => 'Links';

  @override
  String get deviceFilterShowAll => 'Show All';

  @override
  String get deviceFilterShowFiles => 'Show Files';

  @override
  String get deviceFilterShowClipboard => 'Show Clipboard';

  @override
  String get deviceFilterShowLinks => 'Show Links';

  @override
  String get deviceActivity => 'Activity';

  @override
  String deviceReadyWhenAsks(String name) {
    return 'Ready when $name asks';
  }

  @override
  String get deviceWebcam => 'Webcam';

  @override
  String get deviceInUseNow => 'In use now';

  @override
  String get deviceControls => 'Controls';

  @override
  String get deviceMicrophone => 'Microphone';

  @override
  String get deviceStop => 'Stop';

  @override
  String get deviceSecondDisplay => 'Second display';

  @override
  String get deviceShowingNow => 'Showing now';

  @override
  String deviceReadySize(int width, int height) {
    return 'Ready · $width × $height';
  }

  @override
  String get devicePhoneAs => 'This phone as';

  @override
  String deviceStartedOn(String name) {
    return 'Started on $name';
  }

  @override
  String get deviceFasterOverUsb => 'Faster and steadier over a USB cable.';

  @override
  String get deviceBackUpPhotos => 'Back up photos';

  @override
  String devicePhotosGoTo(String name) {
    return 'New photos go to $name’s Pictures folder';
  }

  @override
  String devicePhotosDeclined(String name) {
    return '$name doesn’t take photos. Turn on “Import Photos From Phones” there.';
  }

  @override
  String devicePhotosFrom(String folder) {
    return 'From $folder';
  }

  @override
  String get devicePhotosFromCamera => 'From your camera folder';

  @override
  String devicePhotosLast(String time) {
    return 'last $time';
  }

  @override
  String get deviceGetClipboard => 'Get its clipboard';

  @override
  String deviceGetClipboardDetail(String name) {
    return 'Text copied on $name lands here while connected';
  }

  @override
  String get deviceSyncClipboard => 'Sync Clipboard';

  @override
  String deviceSyncClipboardOn(String name) {
    return 'On, on $name. Text copied there lands here. What you copy here goes there when you open Linksy, or tap Send clipboard in Quick Settings.';
  }

  @override
  String deviceSyncClipboardOff(String name) {
    return 'Off. Turn it on in Linksy on $name: this phone\'s page, then Settings.';
  }

  @override
  String get deviceAwayAll => 'Allow everything from away';

  @override
  String get deviceAwayAllOn =>
      'From away too: this screen, webcam, microphone and files';

  @override
  String get deviceAwayAllOff =>
      'From away: clipboard, links, files, ring, photos and controls';

  @override
  String get deviceNothingShared => 'Nothing shared yet';

  @override
  String deviceNothingSharedBody(String name) {
    return 'Files, clipboard text and pings between this phone and $name line up here.';
  }

  @override
  String activityItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String activityQuoted(String text) {
    return '“$text”';
  }

  @override
  String get activityClipboardText => 'Clipboard text';

  @override
  String get activityPing => 'Ping';

  @override
  String get activityYourScreen => 'Your screen';

  @override
  String get activityYourCamera => 'Your camera';

  @override
  String get activitySecondDisplay => 'Second display';

  @override
  String get activityLink => 'Link';

  @override
  String get activityRangThisPhone => 'Rang this phone';

  @override
  String get activityRangIt => 'Rang it';

  @override
  String get activityTouchpadKeyboard => 'Touchpad and keyboard';

  @override
  String get activityItsScreen => 'Its screen';

  @override
  String get activityYourMicrophone => 'Your microphone';

  @override
  String get activityWhereThisPhone => 'Where this phone is';

  @override
  String get activityWatchingNow => 'Watching now';

  @override
  String get activityWatched => 'Watched';

  @override
  String get activityInUseWebcam => 'In use as a webcam';

  @override
  String get activityUsedWebcam => 'Used as a webcam';

  @override
  String get activityBeingControlled => 'Being controlled now';

  @override
  String get activityWatchedControlled => 'Watched and controlled';

  @override
  String get activityWatchedFromPhone => 'Watched from this phone';

  @override
  String get activityInUseNow => 'In use now';

  @override
  String get activityWasTouchpad => 'This phone was its touchpad';

  @override
  String get activityWasSecondDisplay => 'This phone was its second display';

  @override
  String get activityLinkReceived => 'Link received';

  @override
  String get activityOpenedOnComputer => 'Opened on the computer';

  @override
  String get activityInUseMicrophone => 'In use as a microphone';

  @override
  String get activityUsedMicrophone => 'Used as a microphone';

  @override
  String get activityNotTold => 'Not told';

  @override
  String get activityToldWhere => 'Told it where this phone is';

  @override
  String get activityAskedToFind => 'Asked to find this phone';

  @override
  String get activityToFindIt => 'To find it';

  @override
  String get activityDeclined => 'Declined';

  @override
  String get activityFailed => 'Failed';

  @override
  String get activityInProgress => 'In progress';

  @override
  String get activityReconnecting =>
      'Connection lost, continuing when it\'s back';

  @override
  String get activityCopiedHere => 'Copied here';

  @override
  String get activityReceived => 'Received';

  @override
  String get activitySent => 'Sent';

  @override
  String get activityStop => 'Stop';

  @override
  String get activityCancel => 'Cancel';

  @override
  String get activityCopyAgain => 'Copy again';

  @override
  String get activityCopied => 'Copied';

  @override
  String get activityCopyLink => 'Copy link';

  @override
  String get activityLinkCopied => 'Link copied';

  @override
  String get activityNoAppForLink => 'No app here opens that link.';

  @override
  String activityFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String activityFileMissing(String name) {
    return '$name isn’t there anymore.';
  }

  @override
  String activityNoAppForFile(String name) {
    return 'No app on this phone opens $name.';
  }

  @override
  String get activityWaitingForYou => 'Waiting for you to accept…';

  @override
  String get activityWaitingForDevice => 'Waiting for the device to accept…';

  @override
  String activityWaitingFor(String name) {
    return 'Waiting for $name to accept…';
  }

  @override
  String activityProgress(String done, String total) {
    return '$done of $total';
  }

  @override
  String get homeSettings => 'Settings';

  @override
  String get homeYourDevices => 'Your devices';

  @override
  String get homeNearbyNotPaired => 'Nearby, not paired';

  @override
  String get homeAddDevice => 'Add a device';

  @override
  String homeVisible(String name) {
    return '$name is visible on this Wi-Fi';
  }

  @override
  String get homeUpdateTitle => 'Update Linksy to keep connecting';

  @override
  String get homeUpdateBody =>
      'Your computers now speak a newer Linksy than this app.';

  @override
  String get homeGetUpdate => 'Get the update';

  @override
  String get homeSendFiles => 'Send files';

  @override
  String get homePair => 'Pair';

  @override
  String get homeStepOpen => 'Open Linksy on your computer';

  @override
  String get homeStepChoose => 'Choose “Add Device”';

  @override
  String get homeStepScan => 'Scan it with this phone';

  @override
  String get homeConnectTitle => 'Connect your\nfirst device';

  @override
  String get homeConnectSubtitle =>
      'Straight over your Wi-Fi. No account, no cloud.';

  @override
  String get pairingAddDevice => 'Add a device';

  @override
  String get pairingAddDeviceHint =>
      'On the other device, open Linksy and choose “Add Device”.';

  @override
  String get pairingScanQr => 'Scan QR code';

  @override
  String get pairingScanQrCaption => 'Fastest. Nothing to type.';

  @override
  String get pairingByAddress => 'Pair by address';

  @override
  String get pairingByAddressCaption => 'When the other device can’t be found.';

  @override
  String pairingWith(String name) {
    return 'Pairing with $name…';
  }

  @override
  String get pairingWithOtherDevice => 'Pairing with the other device…';

  @override
  String get pairingAddressHint =>
      'It’s in Linksy’s Preferences on the other device.';

  @override
  String pairingPortHint(String port) {
    return 'Port $port unless you add another.';
  }

  @override
  String get pairingPair => 'Pair';

  @override
  String pairingWantsToPair(String name) {
    return '$name wants to pair';
  }

  @override
  String pairingPairWith(String name) {
    return 'Pair with $name';
  }

  @override
  String get pairingCodeHint => 'Both screens should show this code.';

  @override
  String pairingCodeLabel(String code) {
    return 'Code $code';
  }

  @override
  String get pairingCodesMatch => 'Codes match';

  @override
  String get scanNeedsCamera =>
      'Linksy needs the camera to scan the pairing code. Allow it, or pair by address.';

  @override
  String get scanCameraUnavailable => 'The camera isn’t available.';

  @override
  String get scanFlashlight => 'Flashlight';

  @override
  String get scanTitle => 'Scan the code';

  @override
  String get scanWrongCode =>
      'That’s not a Linksy code. On your computer, open Linksy → Pair with QR Code.';

  @override
  String get scanHint =>
      'On your computer, open Linksy and choose “Add Device”.';

  @override
  String get shareSheetPutOnClipboard => 'Put on a clipboard';

  @override
  String shareSheetSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Send $count files',
      one: 'Send a file',
    );
    return '$_temp0';
  }

  @override
  String get shareSheetOpenOnComputer => 'Open on a computer';

  @override
  String get shareSheetSendToClipboard => 'Send to a clipboard';

  @override
  String get shareSheetNoClipboardFiles =>
      'None of your computers takes files on its clipboard yet. Update Linksy there.';

  @override
  String get shareSheetNoComputers =>
      'Pair a computer first, then share to it from any app.';

  @override
  String get shareSheetSendFileInstead => 'Send the file instead';

  @override
  String get shareSheetClipboardInstead =>
      'Put it on the computer’s clipboard instead';

  @override
  String get shareSheetOpenLinkInstead => 'Open the link instead';

  @override
  String get shareSheetSendAsTextInstead =>
      'Send as text to the clipboard instead';

  @override
  String shareSheetPuttingOnClipboard(String name) {
    return 'Putting it on $name’s clipboard';
  }

  @override
  String get shareSheetPuttingOnClipboardUnnamed =>
      'Putting it on the computer’s clipboard';

  @override
  String shareSheetOpened(String name) {
    return 'Opened on $name';
  }

  @override
  String get shareSheetOpenedUnnamed => 'Opened on the computer';

  @override
  String shareSheetSentToClipboard(String name) {
    return 'Sent to $name’s clipboard';
  }

  @override
  String get shareSheetSentToClipboardUnnamed =>
      'Sent to the computer’s clipboard';

  @override
  String shareSheetSentALink(String name) {
    return '$name sent a link';
  }

  @override
  String get shareSheetOpen => 'Open';

  @override
  String get shareSheetCopyLink => 'Copy link';

  @override
  String get shareSheetLinkCopied => 'Link copied';

  @override
  String incomingSendingYou(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: 'a file',
    );
    return '$name is sending you $_temp0';
  }

  @override
  String incomingTotal(String size) {
    return '$size in total';
  }

  @override
  String incomingMore(int count) {
    return '+ $count more';
  }

  @override
  String get incomingAccept => 'Accept';

  @override
  String get appInvalidPairingLink => 'That pairing link isn’t valid.';

  @override
  String appPairingFailed(String reason) {
    return 'Pairing failed: $reason';
  }

  @override
  String appCouldntPair(String name, String reason) {
    return 'Couldn’t pair with $name: $reason';
  }

  @override
  String appPairedWith(String name) {
    return 'Paired with $name';
  }

  @override
  String appNotification(String name, String text) {
    return '$name: $text';
  }

  @override
  String appCopiedText(String name) {
    return 'Copied text from $name';
  }

  @override
  String appCopiedFile(String file, String name) {
    return 'Copied $file from $name';
  }

  @override
  String get appCouldntStart => 'Linksy couldn’t start';

  @override
  String get commonDismiss => 'Dismiss';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDecline => 'Decline';

  @override
  String get commonClose => 'Close';

  @override
  String get commonNotNow => 'Not now';

  @override
  String get commonConnected => 'Connected';

  @override
  String get commonNearby => 'Nearby';

  @override
  String get commonNotNearby => 'Not nearby';

  @override
  String get commonUsbCable => 'USB cable';

  @override
  String get commonAwayFromHome => 'Away from home';

  @override
  String get commonSameWifi => 'Same Wi-Fi';

  @override
  String get commonConnectedByUsb => 'Connected by USB';

  @override
  String get commonConnectedAway => 'Connected away from home';

  @override
  String commonBattery(int level) {
    return 'Battery $level percent';
  }

  @override
  String commonBatteryCharging(int level) {
    return 'Battery $level percent, charging';
  }

  @override
  String formatBytesSmall(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes',
    );
    return '$_temp0';
  }

  @override
  String formatSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds left',
      one: '1 second left',
    );
    return '$_temp0';
  }

  @override
  String formatMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes left',
      one: '1 minute left',
    );
    return '$_temp0';
  }

  @override
  String formatHoursLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'about $count hours left',
      one: 'about 1 hour left',
    );
    return '$_temp0';
  }

  @override
  String get formatToday => 'Today';

  @override
  String get formatYesterday => 'Yesterday';

  @override
  String get formatPhone => 'Phone';

  @override
  String get settingsBack => 'Back';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSearch => 'Search settings';

  @override
  String settingsNothingMatches(String query) {
    return 'Nothing matches “$query”';
  }

  @override
  String get settingsRecommended => 'Recommended';

  @override
  String get settingsReceiving => 'Receiving';

  @override
  String get settingsFiles => 'Files';

  @override
  String get settingsSaveLocation => 'Save location';

  @override
  String settingsSaveLocationUse(String path) {
    return 'Use $path';
  }

  @override
  String get settingsSaveLocationPath => 'Downloads › Linksy';

  @override
  String get settingsAcceptFromMyDevices => 'Accept from my devices';

  @override
  String get settingsAcceptFromMyDevicesCaption =>
      'Files from paired devices arrive without asking.';

  @override
  String get settingsConnection => 'Connection';

  @override
  String get settingsWays => 'How it reaches your computers';

  @override
  String get settingsStayConnected => 'Stay connected';

  @override
  String get settingsStayConnectedCaption =>
      'Faster sharing with nearby devices. Uses more battery.';

  @override
  String get settingsKeepRunning => 'Keep running in the background';

  @override
  String get settingsKeepRunningCaption =>
      'Files, photo backup and calls keep working when Linksy is closed. Shows a quiet notification.';

  @override
  String get settingsStartAtBoot => 'Start when the phone starts';

  @override
  String get settingsStartAtBootCaption =>
      'After a restart, your computers see this phone without opening Linksy. Shows a quiet notification.';

  @override
  String get settingsAwayFromHome => 'Away from home';

  @override
  String get settingsAwayFromHomeCaption =>
      'Reach your computers over the internet when you’re not on the same network, for a week after you last were. Encrypted end to end.';

  @override
  String get settingsRelay => 'Relay server';

  @override
  String get settingsRelayDefault => 'Linksy’s own';

  @override
  String get settingsRelayCaption =>
      'The address of a relay you host yourself, like https://relay.example.com. Leave it empty for Linksy’s own. Set the same relay on every device.';

  @override
  String get settingsWithYourComputers => 'With your computers';

  @override
  String get settingsPauseMusic => 'Pause music during calls';

  @override
  String get settingsPauseMusicCaption =>
      'Your computers pause what plays while a call rings or goes on, and resume after.';

  @override
  String get settingsBrowseFiles => 'Let computers browse files';

  @override
  String get settingsFilesFolder => 'A folder you choose';

  @override
  String get settingsFilesAll => 'All files';

  @override
  String get settingsFilesAllCaption =>
      'Your computers can open every file on this phone.';

  @override
  String get settingsFilesAllAllow =>
      'Allow “All files access” for Linksy in Android’s settings.';

  @override
  String get settingsBrowseFilesChoose =>
      'Choose a folder your computers can open in their Files app, like Documents (Android doesn’t allow Download).';

  @override
  String settingsSharesFolder(String folder) {
    return 'Shares “$folder”. Tap to choose another folder.';
  }

  @override
  String get settingsPicture => 'Picture of this phone';

  @override
  String get settingsPictureChoose =>
      'Your computers show it for this phone. Tap to choose one.';

  @override
  String get settingsPictureChange =>
      'Your computers show it for this phone. Tap to change it.';

  @override
  String get settingsPictureRemove => 'Remove';

  @override
  String get settingsLocate => 'Let computers locate this phone';

  @override
  String get settingsLocateCaption =>
      'A computer can ask where this phone is, once, to find it. Nothing is kept or tracked. Works while Linksy is open.';

  @override
  String get settingsLocatePermission =>
      'Linksy needs the location permission for this.';

  @override
  String get settingsTexts => 'Texts on computers';

  @override
  String get settingsTextsCaption =>
      'Paired computers can read your texts. A text one wants to send waits for your yes here.';

  @override
  String get settingsTextsPermission =>
      'Allow SMS for Linksy in the phone\'s app settings. If Android shows no permission dialog, open the ⋮ menu there and choose Allow restricted settings first.';

  @override
  String get settingsPhotoFolder => 'Photo folder';

  @override
  String get settingsPhotoFolderChoose =>
      'Choose your camera folder (DCIM › Camera) to back up photos to a computer.';

  @override
  String settingsPhotoFolderBacksUp(String folder) {
    return 'Backs up “$folder”. Turn it on per computer, on its page.';
  }

  @override
  String get settingsThisApp => 'This app';

  @override
  String get settingsPermissions => 'Permissions';

  @override
  String get settingsDemo => 'Demo';

  @override
  String get settingsDemoCaption =>
      'Simulated devices until the Linksy core is connected. These start what another device would.';

  @override
  String get settingsDemoReceiveFiles => 'Receive files';

  @override
  String get settingsDemoReceivePairing => 'Receive a pairing request';

  @override
  String get settingsDemoReceiveClipboard => 'Receive clipboard text';

  @override
  String get settingsTagline =>
      'Your devices, connected.\nNo account, no cloud.';

  @override
  String get settingsNameTitle => 'Name this phone';

  @override
  String get settingsNameCaption => 'Your other devices see this name.';

  @override
  String get settingsSave => 'Save';

  @override
  String get settingsCancel => 'Cancel';

  @override
  String settingsRename(String name) {
    return 'Rename $name';
  }

  @override
  String settingsThisPhone(String shortId) {
    return 'This phone · $shortId';
  }

  @override
  String get settingsPermissionsRow => 'Notifications and camera';

  @override
  String get settingsPermissionsWhat =>
      'What Linksy asks Android for, and why.';

  @override
  String get settingsPermissionsBoth => 'Both allowed.';

  @override
  String settingsPermissionsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count of 2 allowed. Tap to allow the rest.',
    );
    return '$_temp0';
  }

  @override
  String get permissionsTitle => 'Permissions';

  @override
  String get permissionsIntro =>
      'Linksy asks only for what it needs, and you can change any of these later in Settings.';

  @override
  String get permissionsNotifications => 'Notifications';

  @override
  String get permissionsNotificationsWhy =>
      'Shows when a computer sees your screen or uses your camera, with a button to stop it.';

  @override
  String get permissionsCamera => 'Camera';

  @override
  String get permissionsCameraWhy =>
      'Scans the pairing QR code, and lets a computer use this phone as a webcam when you allow it.';

  @override
  String get permissionsAllow => 'Allow';

  @override
  String get permissionsAllowed => 'Allowed';

  @override
  String get permissionsDone => 'Done';

  @override
  String get remoteBack => 'Back';

  @override
  String get remoteTitle => 'Remote';

  @override
  String remoteAllowOn(String name) {
    return 'Allow it on $name';
  }

  @override
  String remoteAsks(String name) {
    return 'Linksy on $name asks whether this phone may move its pointer and type.';
  }

  @override
  String get remoteFailed => 'That didn’t work';

  @override
  String get remoteStopped => 'The remote stopped';

  @override
  String remoteEndedBy(String name) {
    return '$name ended it.';
  }

  @override
  String get remoteTryAgain => 'Try again';

  @override
  String get remoteTouchpad => 'Touchpad';

  @override
  String get remoteSlides => 'Slides';

  @override
  String get remoteTouchpadHint =>
      'Move with one finger, tap to click\nTwo fingers scroll, two-finger tap right-clicks';

  @override
  String get remoteDragHint => 'Double-tap and slide to drag, tap to let go';

  @override
  String get remoteDragging => 'Dragging. Lift and keep going, tap to let go';

  @override
  String get remoteLeftClick => 'Left click';

  @override
  String get remoteRightClick => 'Right click';

  @override
  String get remoteKeyboard => 'Keyboard';

  @override
  String get remoteNextSlide => 'Next slide';

  @override
  String get remoteNext => 'Next';

  @override
  String get remotePreviousSlide => 'Previous slide';

  @override
  String get remoteSlideBack => 'Back';

  @override
  String get remoteStartShow => 'Start (F5)';

  @override
  String get remoteEndShow => 'End (Esc)';

  @override
  String get remoteVolumeHint =>
      'Volume down: next · Volume up: back. The screen stays on.';

  @override
  String get remoteBrowser => 'Browser';

  @override
  String get remoteWebBack => 'Back';

  @override
  String get remoteWebForward => 'Forward';

  @override
  String get remoteWebReload => 'Reload';

  @override
  String get remoteWebHome => 'Home';

  @override
  String get remoteWebNewTab => 'New tab';

  @override
  String get remoteWebCloseTab => 'Close tab';

  @override
  String get remoteWebNextTab => 'Next tab';

  @override
  String get remoteWebPrevTab => 'Previous tab';

  @override
  String get remoteWebAddress => 'Address';

  @override
  String get remoteWebHint => 'Works on the browser in front on the computer.';

  @override
  String get remoteFirstSlide => 'First';

  @override
  String get remoteLastSlide => 'Last';

  @override
  String get remoteBlackScreen => 'Black screen';

  @override
  String get remoteWhiteScreen => 'White screen';

  @override
  String get remoteFromHere => 'From here';

  @override
  String get remoteModHint => 'Tap: with the next key. Hold: press it alone.';

  @override
  String get switchTitle => 'Switch to';

  @override
  String get switchHere => 'Here';

  @override
  String get switchOpen => 'Open';

  @override
  String get settingsPointerSpeed => 'Touchpad speed';

  @override
  String get settingsPointerSpeedCaption =>
      'How far the computer’s pointer goes for the same swipe';

  @override
  String get ringTitle => 'Here I am!';

  @override
  String ringLookingFor(String name) {
    return '$name is looking for this phone.';
  }

  @override
  String get ringFoundIt => 'Found it';

  @override
  String get webcamBack => 'Back';

  @override
  String get webcamTitle => 'Webcam';

  @override
  String webcamLiveOn(String name) {
    return 'Live on $name';
  }

  @override
  String get webcamStopSemantic => 'Stop the webcam';

  @override
  String get webcamStop => 'Stop';

  @override
  String get webcamBadgeLive => 'LIVE';

  @override
  String get webcamBadgeLock => 'AE/AF LOCK';

  @override
  String get webcamBadgeManualFocus => 'MF';

  @override
  String get webcamBadgeTorch => 'TORCH';

  @override
  String get webcamFacingFront => 'Front';

  @override
  String get webcamFacingBack => 'Back';

  @override
  String get webcamTorch => 'Torch';

  @override
  String get webcamPortrait => 'Portrait';

  @override
  String get webcamLandscape => 'Landscape';

  @override
  String get webcamLocked => 'Locked';

  @override
  String get webcamLock => 'Lock';

  @override
  String get webcamTabLight => 'Light';

  @override
  String get webcamTabFocus => 'Focus';

  @override
  String get webcamTabColor => 'Color';

  @override
  String get webcamTabStream => 'Stream';

  @override
  String get webcamBrightness => 'Brightness';

  @override
  String webcamExposureValue(String value) {
    return '$value EV';
  }

  @override
  String get webcamExposureAuto => 'This camera sets exposure by itself.';

  @override
  String get webcamLockExposure => 'Lock exposure';

  @override
  String get webcamLockExposureDetail =>
      'Keeps the brightness as it is now. Hold the picture to lock on a spot.';

  @override
  String get webcamFocus => 'Focus';

  @override
  String get webcamFocusFixed => 'This camera has fixed focus.';

  @override
  String get webcamFocusSpotDetail =>
      'Held where you tapped. Double-tap the picture for auto.';

  @override
  String get webcamFocusManualDetail => 'Set by hand below.';

  @override
  String get webcamFocusAutoDetail =>
      'Follows the picture. Tap it to focus on a spot.';

  @override
  String get webcamFocusAuto => 'Auto';

  @override
  String get webcamFocusSpot => 'Spot';

  @override
  String get webcamFocusManual => 'Manual';

  @override
  String get webcamDistance => 'Distance';

  @override
  String get webcamFar => 'Far';

  @override
  String get webcamNear => 'Near';

  @override
  String get webcamWbAuto => 'Auto';

  @override
  String get webcamWbDaylight => 'Daylight';

  @override
  String get webcamWbCloudy => 'Cloudy';

  @override
  String get webcamWbShade => 'Shade';

  @override
  String get webcamWbIncandescent => 'Warm light';

  @override
  String get webcamWbFluorescent => 'Office light';

  @override
  String get webcamWhiteBalance => 'White balance';

  @override
  String get webcamLockColors => 'Lock colors';

  @override
  String get webcamLockColorsDetail =>
      'Stops the colors shifting as the light changes.';

  @override
  String get webcamOrientation => 'Orientation';

  @override
  String get webcamOrientationPortraitDetail =>
      'A tall picture with bars at the sides, for apps that want one.';

  @override
  String get webcamOrientationLandscapeDetail =>
      'Fills the frame and stays upright, however the phone stands.';

  @override
  String get webcamFrameRate => 'Frame rate';

  @override
  String get webcamFps60Detail =>
      'Smoother motion; uses more data and battery.';

  @override
  String get webcamFps30Detail => 'Steady for video calls.';

  @override
  String get webcamFpsOnly30 => 'This camera does up to 30 fps.';

  @override
  String webcamFps(String fps) {
    return '$fps fps';
  }

  @override
  String get webcamResolution => 'Resolution';

  @override
  String get webcamResolution1080Detail =>
      'Full HD, for a big screen; more data.';

  @override
  String get webcamResolution720Detail => 'HD, right for video calls.';

  @override
  String get webcamResolutionOnly720 => 'This camera streams 720p.';

  @override
  String get webcamQuality => 'Quality';

  @override
  String webcamQualitySaverDetail(String mbps) {
    return '$mbps Mbps, for a busy Wi-Fi.';
  }

  @override
  String webcamQualityHighDetail(String mbps) {
    return '$mbps Mbps, the most detail.';
  }

  @override
  String webcamQualityStandardDetail(String mbps) {
    return '$mbps Mbps, sharp for video calls.';
  }

  @override
  String get webcamQualitySaver => 'Saver';

  @override
  String get webcamQualityStandard => 'Standard';

  @override
  String get webcamQualityHigh => 'High';

  @override
  String get webcamStabilization => 'Stabilization';

  @override
  String get webcamStabilizationDetail => 'Smooths out hand shake.';

  @override
  String get webcamMirror => 'Mirror the preview';

  @override
  String get webcamMirrorDetail =>
      'On this phone only; the computer gets it unmirrored.';

  @override
  String get webcamFormat => 'Format';

  @override
  String webcamFormatValue(String width, String height, String fps) {
    return '$width×$height · $fps fps · H.264';
  }

  @override
  String get webcamReset => 'Reset';

  @override
  String webcamResetSetting(String setting) {
    return 'Reset $setting';
  }

  @override
  String webcamZoomTo(String zoom) {
    return 'Zoom $zoom';
  }

  @override
  String sharingScreenRequestTitle(String name) {
    return '$name wants to see your screen';
  }

  @override
  String sharingScreenRequestDetail(String name) {
    return 'Everything on this phone’s screen shows on $name until you stop. Android asks you to confirm next.';
  }

  @override
  String sharingControlRequestTitle(String name) {
    return '$name wants to control your screen';
  }

  @override
  String sharingControlRequestDetail(String name) {
    return '$name sees this phone’s screen and can tap, swipe and type on it until you stop. Android asks you to confirm next.';
  }

  @override
  String sharingCameraRequestTitle(String name) {
    return '$name wants to use your camera';
  }

  @override
  String sharingCameraRequestDetail(String name) {
    return '$name gets this phone’s camera as a webcam until you stop. Zoom, focus, light, lenses and rotation are in Linksy while it runs.';
  }

  @override
  String sharingInputRequestTitle(String name) {
    return '$name wants to use this phone as a touchpad';
  }

  @override
  String get sharingInputRequestDetail =>
      'Unexpected: computers don’t ask this. Don’t allow it.';

  @override
  String sharingMicrophoneRequestTitle(String name) {
    return '$name wants to use your microphone';
  }

  @override
  String sharingMicrophoneRequestDetail(String name) {
    return '$name hears this phone’s microphone until you stop, as a microphone any of its apps can use. Android asks you to confirm next.';
  }

  @override
  String sharingDisplayRequestTitle(String name) {
    return '$name wants to use this screen as a second display';
  }

  @override
  String sharingDisplayRequestDetail(String name) {
    return 'This phone shows a screen of $name full screen. Touch it to click and drag; scroll with two fingers. Go back to stop.';
  }

  @override
  String get sharingAllow => 'Allow';

  @override
  String get sharingDontAllow => 'Don’t allow';

  @override
  String get sharingProtectionHint =>
      'Top bar or notifications black on the computer? Android’s screen share protection hides them. Turn on “Disable screen share protections” in Developer options, then share again.';

  @override
  String get sharingGotIt => 'Got it';

  @override
  String get sharingDeveloperOptions => 'Developer options';

  @override
  String sharingControlling(String name) {
    return '$name is controlling your screen';
  }

  @override
  String sharingUsingCamera(String name) {
    return '$name is using your camera';
  }

  @override
  String sharingUsingMicrophone(String name) {
    return '$name is using your microphone';
  }

  @override
  String sharingScreenWith(String name) {
    return 'Sharing your screen with $name';
  }

  @override
  String get sharingTapForCameraControls => 'Tap for camera controls';

  @override
  String get sharingSwitchCamera => 'Switch camera';

  @override
  String get sharingStopSharing => 'Stop sharing';

  @override
  String get sharingStop => 'Stop';

  @override
  String get sharingCameraControls => 'Camera controls';

  @override
  String displaySecondHint(String name) {
    return '$name’s second display · go back to stop';
  }

  @override
  String displayControlHint(String name) {
    return '$name’s screen · touch to click · go back to stop';
  }

  @override
  String displayWatchHint(String name) {
    return '$name’s screen · go back to stop';
  }

  @override
  String get displayChooseScreen => 'Choose screen';

  @override
  String displayChooseOn(String name) {
    return 'Pick the screen on $name…';
  }

  @override
  String terminalTabClosed(String title) {
    return '“$title” closed';
  }

  @override
  String terminalTabEnded(String title, String name) {
    return '“$title” ended on $name';
  }

  @override
  String get terminalCloseTitle => 'Close this terminal?';

  @override
  String terminalCloseDetail(String name) {
    return 'The shell ends on $name, with anything still running in it. To come back to it later, keep it running instead.';
  }

  @override
  String get terminalKeepRunning => 'Keep running';

  @override
  String get terminalClose => 'Close';

  @override
  String get terminalTheComputer => 'the computer';

  @override
  String get terminalDetached => 'Detached';

  @override
  String terminalDetachedDetail(String name) {
    return 'Still running on $name. Reattach to see it again; the code is asked again.';
  }

  @override
  String get terminalReattach => 'Reattach';

  @override
  String terminalOn(String name) {
    return 'Terminal on $name';
  }

  @override
  String terminalDetachedOn(String name) {
    return 'Detached · still running on $name';
  }

  @override
  String terminalOpeningOn(String name) {
    return 'Opening on $name…';
  }

  @override
  String get terminalWaitingForCode => 'Waiting for the code';

  @override
  String get terminalEnded => 'Ended';

  @override
  String get terminalBack => 'Back';

  @override
  String get terminalTitle => 'Terminal';

  @override
  String get terminalMenu => 'Terminal menu';

  @override
  String get terminalDetachMenu => 'Leave it running (detach)';

  @override
  String terminalCloseTab(String title) {
    return 'Close $title';
  }

  @override
  String get terminalNew => 'New terminal';

  @override
  String terminalShellOn(String name) {
    return 'A shell on $name';
  }

  @override
  String get terminalShellDetail =>
      'Runs as you on the computer, in your home folder. Each time it opens, it asks for the terminal code set there.';

  @override
  String get terminalStillRunning => 'STILL RUNNING';

  @override
  String terminalReattachTab(String title) {
    return 'Reattach $title';
  }

  @override
  String terminalStarted(String time) {
    return 'Started $time';
  }

  @override
  String get terminalKeyLeft => 'Left';

  @override
  String get terminalKeyUp => 'Up';

  @override
  String get terminalKeyDown => 'Down';

  @override
  String get terminalKeyRight => 'Right';

  @override
  String get terminalCodeTitle => 'Terminal code';

  @override
  String terminalCodeDetail(String name) {
    return 'The code set on $name in Preferences › Terminal. Linksy never keeps it.';
  }

  @override
  String get terminalCodePassphrase => 'Passphrase';

  @override
  String get terminalCodeDigitsHint => '6 or more digits';

  @override
  String get terminalCodeUseDigits => 'Use digits';

  @override
  String get terminalCodeUseLetters => 'Use letters';

  @override
  String get terminalOpening => 'Opening…';

  @override
  String get terminalOpen => 'Open terminal';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String usbConnectedTo(String name) {
    return 'Connected to $name by USB cable';
  }

  @override
  String get usbConnecting => 'Connecting over the USB cable…';

  @override
  String get usbPairTitle => 'A computer is on the cable';

  @override
  String get usbPairBody =>
      'It isn’t paired with this phone yet. Pair with it over the cable? Both screens show a code to compare.';

  @override
  String get usbPairAction => 'Pair';

  @override
  String get sendPhotos => 'Photos and videos';

  @override
  String get sendPhotosCaption => 'From your gallery, many at once';

  @override
  String get sendFiles => 'Files';

  @override
  String get sendFilesCaption => 'Documents and everything else';

  @override
  String activityPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
    );
    return '$_temp0';
  }

  @override
  String activityVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '1 video',
    );
    return '$_temp0';
  }

  @override
  String activityPhotosVideos(int count) {
    return '$count photos and videos';
  }

  @override
  String get transfersTitle => 'Transfers';

  @override
  String get transfersWaiting => 'Waiting to start';

  @override
  String transfersFilesDone(int done, int total) {
    return '$done of $total files';
  }

  @override
  String transfersTo(String name) {
    return 'To $name';
  }

  @override
  String transfersFrom(String name) {
    return 'From $name';
  }

  @override
  String get transfersAllDone => 'All done';

  @override
  String transfersBubble(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files on their way',
      one: '1 file on its way',
    );
    return '$_temp0';
  }

  @override
  String get newsTitle => 'What’s New';

  @override
  String newsHeading(String version) {
    return 'What’s New in Linksy $version';
  }

  @override
  String newsAllChanges(String version) {
    return 'All Changes in $version';
  }

  @override
  String get newsContinue => 'Continue';

  @override
  String get newsStar => 'Star Linksy on GitHub';

  @override
  String get newsStarCaption =>
      'Linksy is free and open source. A star on GitHub helps others find it.';

  @override
  String get news024PrivateTitle => 'Private on Every Network';

  @override
  String get news024PrivateBody =>
      'On a café’s or an office’s Wi-Fi, strangers no longer see this phone’s name. Your computers still find it, and Add Device shows it to a new one.';

  @override
  String get news024UpdateTitle => 'Update in One Tap';

  @override
  String get news024UpdateBody =>
      'When a new version is out, Update Now downloads it and checks it, then Android installs it.';

  @override
  String get news024NewsTitle => 'What’s New, Right Here';

  @override
  String get news024NewsBody =>
      'Each update now shows what changed, the first time it opens. It’s also in Settings.';

  @override
  String updateAvailable(String version) {
    return 'Linksy $version Is Available';
  }

  @override
  String updateBody(String current) {
    return 'This is $current. Linksy downloads the update and checks it, then Android asks you to install it.';
  }

  @override
  String get updateNow => 'Update Now';

  @override
  String get updateLater => 'Later';

  @override
  String updateWhatChanged(String version) {
    return 'What changed in $version';
  }

  @override
  String get updateToInstall => 'To be installed';

  @override
  String updateDownloading(String percent) {
    return 'Downloading, $percent%';
  }

  @override
  String get updateInstalling => 'Android is installing it…';

  @override
  String updateNewest(String version) {
    return 'Linksy $version is the newest version.';
  }

  @override
  String get updateCheck => 'Check for Updates';

  @override
  String get updateFailedNetwork =>
      'The download didn’t finish. Check the connection and try again.';

  @override
  String get updateFailedCheck =>
      'The download doesn’t match the release’s checksum, so it wasn’t installed.';

  @override
  String get updateAllow =>
      'Allow Linksy to install apps, then tap Update Now again.';

  @override
  String updateFailedInstall(String message) {
    return 'Android didn’t install it: $message';
  }

  @override
  String get settingsMediaNotice => 'Music in notifications';

  @override
  String get settingsMediaNoticeCaption =>
      'What your computers play shows with the phone\'s notifications, with its buttons.';

  @override
  String get settingsReverseScroll => 'Reverse scrolling';

  @override
  String get settingsReverseScrollCaption =>
      'Two fingers scroll the other way, on the touchpad and on a computer\'s screen.';

  @override
  String get remoteNumbers => 'Numbers';

  @override
  String get remoteBackspace => 'Delete';

  @override
  String get remoteEnter => 'Enter';

  @override
  String get deviceBack10 => '10 seconds back';

  @override
  String get deviceForward10 => '10 seconds forward';

  @override
  String get news025MediaTitle => 'Your computer\'s music, in notifications';

  @override
  String get news025MediaBody =>
      'What it plays shows with the phone\'s notifications: play, skip, 10 seconds back or forward, and a seek bar. Also on its page.';

  @override
  String get news025NumbersTitle => 'Numbers on the presenter remote';

  @override
  String get news025NumbersBody =>
      'Type a slide\'s number, then Enter, to jump to it. The keyboard works there too.';

  @override
  String get news025RemoteTitle => 'Smoother remote';

  @override
  String get news025RemoteBody =>
      'Capitals no longer leave Shift stuck on the computer, and two-finger scrolling can go the other way (Settings).';

  @override
  String get deviceMute => 'Mute';

  @override
  String get deviceUnmute => 'Unmute';

  @override
  String deviceVolume(String percent) {
    return 'Volume $percent %';
  }

  @override
  String get news026VolumeTitle => 'The computer\'s volume';

  @override
  String get news026VolumeBody =>
      'Turn it up or down from its page, or with this phone\'s volume keys while the page is open.';

  @override
  String get transfersNone => 'Nothing on its way';

  @override
  String get transfersNoneBody =>
      'Files you send or receive show up here, with their speed.';

  @override
  String get transfersRecent => 'Recent';

  @override
  String transfersFastMovie(int seconds) {
    return 'A 1 GB movie every $seconds s';
  }

  @override
  String transfersFastPhotos(int count) {
    return 'About $count photos a second';
  }

  @override
  String transfersFastSongs(int count) {
    return '$count songs a second';
  }

  @override
  String get news026TransfersTitle => 'Transfers, always a tap away';

  @override
  String get news026TransfersBody =>
      'The button at the bottom left opens Transfers any time: files flowing at their real speed, each file\'s progress, and what came and went lately.';

  @override
  String get islandSeeMore => 'See more';

  @override
  String get transfersRouteDirect => 'Wi-Fi Direct';

  @override
  String get transfersRouteDirectSetup => 'Setting up Wi-Fi Direct';

  @override
  String transfersDirectFinding(String name) {
    return 'Finding $name';
  }

  @override
  String get transfersDirectConnecting => 'Connecting';

  @override
  String get transfersDirectLinking => 'Linking up';

  @override
  String get news028DirectTitle => 'Wi-Fi Direct for big files';

  @override
  String get news028DirectBody =>
      'Files of 256 MB or more go straight to your computer over a Wi-Fi link of their own, much faster than through the router. Needs Linksy 0.9.9 on the computer.';

  @override
  String get news028BackgroundTitle => 'Big files, in the background';

  @override
  String get news028BackgroundBody =>
      'Long videos start sending right away, and transfers keep going with the screen off, their progress in the notification bar.';

  @override
  String get settingsDirect => 'Wi-Fi Direct for big files';

  @override
  String get settingsDirectCaption =>
      'Faster, straight to the other device. Off: always through your Wi-Fi.';

  @override
  String get settingsLogs => 'Logs';

  @override
  String get settingsLogsCaption => 'What happened lately, for a bug report';

  @override
  String get logsPrivacy =>
      'Logs stay on this phone. Nothing is sent anywhere: copy them yourself when you report a problem.';

  @override
  String get logsThisPhone => 'This phone';

  @override
  String get logsEvents => 'What happened';

  @override
  String get logsCopy => 'Copy';

  @override
  String get logsCopied => 'Copied';

  @override
  String get logsEmpty =>
      'Nothing yet. Connections, transfers and Wi-Fi Direct steps show up here.';

  @override
  String get news029PhonesTitle => 'Wi-Fi Direct between phones';

  @override
  String get news029PhonesBody =>
      'Big files between two phones now go straight from one to the other, without the router. Both need Linksy 0.2.9. You can turn it off in Settings.';

  @override
  String get news029LogsTitle => 'Logs';

  @override
  String get news029LogsBody =>
      'Settings › Logs shows this phone and what happened lately, to copy into a bug report. They stay on this phone.';

  @override
  String pairingUpdateOlder(String name) {
    return 'Updating Linksy on $name makes pairing even safer.';
  }

  @override
  String get settingsPhoneNotifications => 'Show this phone\'s notifications';

  @override
  String get settingsPhoneNotificationsCaption =>
      'On your computers, with Reply for messages.';

  @override
  String get settingsPhoneNotificationsAllow =>
      'Android hasn\'t allowed it yet. Tap to allow notification access.';

  @override
  String get noticeAccessTitle => 'Allow notification access';

  @override
  String get noticeAccessGreyed =>
      'Android greys out the switch for apps installed from the web. To allow it:';

  @override
  String get noticeAccessStepInfo => 'Open App info for Linksy.';

  @override
  String get noticeAccessStepRestricted =>
      'Tap ⋮ at the top right, then Allow restricted settings.';

  @override
  String get noticeAccessStepAgain =>
      'Open Notification access again and turn Linksy on.';

  @override
  String get noticeAccessPlain =>
      'Turn Linksy on in Android\'s Notification access, then come back.';

  @override
  String get commonOpenAppInfo => 'Open App info';

  @override
  String get batteryGuide => 'Keep Linksy alive';

  @override
  String batteryGuideCaption(String maker) {
    return 'What to change on this $maker phone';
  }

  @override
  String batteryIntro(String maker) {
    return 'To save battery, some phones close apps in the background, and Linksy then misses files and notifications. On this $maker phone:';
  }

  @override
  String get batteryAutostart => 'App info › Autostart: on.';

  @override
  String get batteryXiaomiSaver => 'App info › Battery saver: No restrictions.';

  @override
  String get batteryLockRecents =>
      'In recent apps, hold Linksy and tap the lock, so clearing them leaves it running.';

  @override
  String get batterySamsungUnrestricted => 'App info › Battery: Unrestricted.';

  @override
  String get batterySamsungSleeping =>
      'Settings › Battery › Background usage limits: take Linksy out of Sleeping and Deep sleeping apps.';

  @override
  String get batteryOppoBackground =>
      'App info › Battery usage: allow background activity, foreground activity and auto launch.';

  @override
  String get batteryVivoBackground =>
      'Settings › Battery › Background power consumption: allow Linksy.';

  @override
  String get batteryHuaweiLaunch =>
      'Settings › Battery › App launch › Linksy: manage manually, with Auto-launch, Secondary launch and Run in background on.';

  @override
  String get batteryUnrestricted =>
      'App info › App battery usage: Unrestricted.';

  @override
  String get batteryKeepRunning =>
      'In Linksy: Settings › Connection › Keep running in the background.';

  @override
  String get batteryNames =>
      'The names change a little between versions of Android.';

  @override
  String get updatePlayProtect =>
      'Linksy can show your notifications on your computers, so Play Protect may stop the install. If it does:';

  @override
  String get updateProtectStep1 =>
      'Play Store › your picture › Play Protect › ⚙.';

  @override
  String get updateProtectStep2 => 'Turn off Scan apps with Play Protect.';

  @override
  String get updateProtectStep3 =>
      'Tap Update Now again, then turn scanning back on.';

  @override
  String get news032NotificationsTitle => 'Your notifications on your computer';

  @override
  String get news032NotificationsBody =>
      'Messages and other notifications show on your paired computers, with Reply. Turn it on in Settings › With your computers. If Android greys out the switch: App info › ⋮ › Allow restricted settings.';

  @override
  String get news032BatteryTitle => 'Keep Linksy alive';

  @override
  String get news032BatteryBody =>
      'Settings › Connection › Keep Linksy alive shows what to change on your phone\'s brand so Linksy keeps running in the background.';

  @override
  String get settingsReduceMotion => 'Reduce motion';

  @override
  String get settingsReduceMotionCaption =>
      'Screens fade instead of sliding, and buttons dim instead of shrinking.';

  @override
  String get deviceDeck => 'Deck';

  @override
  String deviceDeckCaption(String name) {
    return 'Your own buttons for $name';
  }

  @override
  String get deckEdit => 'Edit';

  @override
  String get deckDone => 'Done';

  @override
  String deckAsking(String name) {
    return 'Asking $name what the deck may do…';
  }

  @override
  String deckAway(String name) {
    return '$name isn\'t connected. The deck works once it is.';
  }

  @override
  String deckNothingOffered(String name) {
    return '$name lets the deck do nothing yet. Turn its actions on in Linksy on the computer.';
  }

  @override
  String get deckEmptyPage => 'Nothing here yet. Tap Edit, then Add.';

  @override
  String get deckAdd => 'Add';

  @override
  String get deckAddTitle => 'Add to the deck';

  @override
  String get deckUnavailable => 'Not available';

  @override
  String get deckGroupMedia => 'Media';

  @override
  String get deckGroupSound => 'Sound';

  @override
  String get deckGroupSystem => 'System';

  @override
  String get deckGroupCommands => 'Commands';

  @override
  String get deckKindButton => 'Button';

  @override
  String get deckKindToggle => 'On or off';

  @override
  String get deckKindSlider => 'Slider';

  @override
  String get deckSize => 'Size';

  @override
  String get deckSizeSmall => 'Small';

  @override
  String get deckSizeWide => 'Wide';

  @override
  String get deckSizeTall => 'Tall';

  @override
  String get deckSizeBig => 'Big';

  @override
  String get deckSizeRow => 'Full row';

  @override
  String get deckColor => 'Color';

  @override
  String get deckIcon => 'Icon';

  @override
  String get deckRemove => 'Remove from the deck';

  @override
  String get deckNewPage => 'New page';

  @override
  String get deckRemovePage => 'Remove this page';

  @override
  String get deckMoveHint => 'Hold a button and drag it to move it.';

  @override
  String get settingsGallery => 'Photos on your computers';

  @override
  String get settingsGalleryCaption =>
      'Your computers can look through this phone\'s photos and videos, and save the ones you pick.';

  @override
  String get settingsGalleryDenied =>
      'Allow Linksy to see your photos in Android\'s settings.';

  @override
  String get deckGroupNetwork => 'Network';

  @override
  String get deckGroupPower => 'Power';

  @override
  String get deckThemeTitle => 'Theme';

  @override
  String deckThemeAsMade(String name) {
    return 'As on $name';
  }

  @override
  String get deckThemesShared => 'On the computer too';

  @override
  String get deckThemesPhone => 'Only on this phone';

  @override
  String get deckThemeStock => 'Stock';

  @override
  String get deckThemeDots => 'Dot Matrix';

  @override
  String get deckThemeEink => 'E-Ink';

  @override
  String get deckThemeTerm => 'Terminal';

  @override
  String get deckThemePixel => 'Pixel';

  @override
  String get deckThemeSignal => 'Signal';

  @override
  String get deckThemeGlass => 'Glass';

  @override
  String get deckThemeMidnight => 'Midnight';

  @override
  String deckNotAvailable(String name) {
    return 'Not available on $name';
  }

  @override
  String get deckAwayShort => 'Not connected';

  @override
  String deckAwayNote(String name) {
    return '$name isn\'t connected. The tiles work once it is.';
  }

  @override
  String get deckNothingPlaying => 'Nothing playing';

  @override
  String get deckPickPlayer => 'Control which player';

  @override
  String get deckDisplay => 'Display';

  @override
  String get deckFullScreen => 'Full screen';

  @override
  String get deckFullScreenCaption =>
      'Hides the status and navigation bars. Swipe from the edge to see them.';

  @override
  String get deckSwipeForMenu => 'Swipe down from the top for the menu';

  @override
  String get deckFromPhone => 'From this phone';

  @override
  String get deckShortcut => 'Shortcut';

  @override
  String get deckTypeText => 'Type text';

  @override
  String get deckOpenLink => 'Open link';

  @override
  String get deckKeys => 'Keys';

  @override
  String get deckKeyHint => 'A key: T, F5, Tab, Left…';

  @override
  String get deckTextHint => 'What to type on the computer';

  @override
  String get deckLinkHint => 'Address, like example.com';

  @override
  String get deckSetUpFirst => 'Set it up first: hold it to edit';

  @override
  String get deckShow => 'Shows';

  @override
  String get deckShowBoth => 'Icon and name';

  @override
  String get deckShowIcon => 'Icon';

  @override
  String get deckShowName => 'Name';

  @override
  String get deckLookSize => 'Size of what it shows';

  @override
  String get deckSmall => 'Small';

  @override
  String get deckMedium => 'Medium';

  @override
  String get deckLarge => 'Large';

  @override
  String get deckRealCovers => 'Album art as it is';

  @override
  String get deckRealCoversCaption =>
      'Not redrawn in the theme\'s dots or pixels';

  @override
  String deckNoLayouts(String name) {
    return '$name has no deck for this phone yet. Make one in Linksy on the computer.';
  }

  @override
  String get news034TurnOnBody =>
      'Turn them on from the card on the home screen, and the computer\'s Inbox and Gallery fill by themselves.';

  @override
  String get news034SaveTitle => 'Choose where files go';

  @override
  String get news034SaveBody =>
      'Settings › Files › Save location: tap it to pick another folder for what you receive.';

  @override
  String get news033DeckTitle => 'Deck: buttons for your computer';

  @override
  String get news033DeckBody =>
      'Play, volume, mute, Wi-Fi and your own commands, laid out in Linksy on the computer and used from here: its page › Control › Deck. Hold the deck\'s name to change its look. Needs the newest Linksy on the computer.';

  @override
  String get news033PhotosTitle => 'Your photos on your computer';

  @override
  String get news033PhotosBody =>
      'A computer\'s Gallery looks through this phone\'s photos and videos, page by page, and saves the ones you pick. Settings › Files › Photos on your computers.';

  @override
  String get news033MessagesTitle => 'Earlier messages';

  @override
  String get news033MessagesBody =>
      'On the computer, a conversation shows its earlier messages too, and Reply still works for a day after the notification is gone.';

  @override
  String get onboardingMessages => 'Messages on your computers';

  @override
  String get onboardingMessagesDetail =>
      'Read and answer your messages and notifications in the computer\'s Inbox.';

  @override
  String get onboardingGalleryDetail =>
      'Look through this phone\'s photos and videos in the computer\'s Gallery. When Android asks, pick Allow all.';

  @override
  String get homeTurnOnTitle => 'Your messages and photos on your computers';

  @override
  String get homeTurnOnBody => 'See them in the computer\'s Inbox and Gallery.';

  @override
  String get homeTurnOnMessages => 'Turn On Messages';

  @override
  String get homeTurnOnPhotos => 'Turn On Photos';

  @override
  String turnOnAskMessages(String name) {
    return '$name asks to show this phone\'s messages';
  }

  @override
  String turnOnAskPhotos(String name) {
    return '$name asks to show this phone\'s photos';
  }

  @override
  String get turnOnNow => 'Turn On';

  @override
  String get settingsDemoAsk => 'A computer asks for it, in 4 seconds';

  @override
  String get noticeAccessStepSwitch =>
      'Open Notification access and turn Linksy on. If its switch is greyed out, tap it anyway: Android refuses, and that makes the next step possible.';

  @override
  String get noticeAccessOpen => 'Open Notification access';

  @override
  String get phoneClipboard => 'Send clipboard';

  @override
  String phoneClipboardCaption(String name) {
    return 'What\'s copied here goes to $name';
  }

  @override
  String get phoneNoteHint => 'A note or a link';

  @override
  String get phoneSend => 'Send';

  @override
  String phoneFind(String name) {
    return 'Find $name';
  }

  @override
  String get phoneFindCaption => 'It rings loud, even on silent';

  @override
  String get phoneWhere => 'Where is it?';

  @override
  String get phoneWhereCaption => 'Asks for its location, once';

  @override
  String phoneWhereRefused(String name, String reason) {
    return '$name didn\'t say where it is: $reason';
  }

  @override
  String get phoneFromThis => 'From this phone';

  @override
  String get phonePhotos => 'Photos and videos';

  @override
  String get phonePhotosCaption => 'By day or album';

  @override
  String get phoneAllowPhotos => 'Allow photos';

  @override
  String get phoneAllowPhotosCaption =>
      'Linksy needs this to show your photos here. Nothing goes until you send it.';

  @override
  String get phoneFiles => 'Files and folders';

  @override
  String get phoneFilesCaption => 'With Android\'s file picker';

  @override
  String get phoneChooseFiles => 'Choose files';

  @override
  String get phoneChooseFolder => 'Choose a folder';

  @override
  String get phoneApps => 'Apps';

  @override
  String get phoneAppsCaption => 'Send an app, or update one';

  @override
  String get phoneAppsNote =>
      'An app\'s data and logins don\'t move. Apps that check a licence or an account may refuse to run.';

  @override
  String get phoneAppsSearch => 'Search apps';

  @override
  String get phoneSortName => 'Name';

  @override
  String get phoneSortSize => 'Size';

  @override
  String phoneAppNotThere(String name) {
    return 'Not on $name';
  }

  @override
  String get phoneAppUpdate => 'Update (older there)';

  @override
  String get phoneAppSame => 'Already there';

  @override
  String get phoneAppNewer => 'Newer there';

  @override
  String phoneAppOtherSigner(String name) {
    return '$name has it from another developer. Android can\'t update it, only replace it, and that deletes its data.';
  }

  @override
  String get phoneAllAlbums => 'All';

  @override
  String get phoneNoPhotos => 'No photos here yet';

  @override
  String get phoneNoApps => 'No apps to send';

  @override
  String phoneSelected(int count, String size) {
    return '$count selected · $size';
  }

  @override
  String phoneSendTo(String name) {
    return 'Send to $name';
  }

  @override
  String get phoneClear => 'Clear';

  @override
  String get routeDirect => 'Direct link';

  @override
  String get routeLan => 'Same network';

  @override
  String get routeAway => 'Over the internet · uses mobile data';

  @override
  String get routeUsb => 'Cable';

  @override
  String routeAbout(String time) {
    return 'about $time';
  }

  @override
  String get routeSettingUp => 'Setting up a direct link…';

  @override
  String routeNotDirect(String reason) {
    return 'Couldn\'t go direct: $reason. Sending over the network.';
  }

  @override
  String warnNoRoom(String name, String free, String size) {
    return '$name has $free free and this is $size';
  }

  @override
  String warnWillAsk(String name) {
    return '$name will ask before taking it';
  }

  @override
  String warnCantInstall(String name) {
    return '$name needs to allow installs from Linksy first';
  }

  @override
  String warnCantInstallHow(String name) {
    return 'On $name: Android\'s Settings › Apps › Special app access › Install unknown apps › Linksy.';
  }

  @override
  String get mobileDataTitle => 'Send over the internet?';

  @override
  String mobileDataAsk(String size) {
    return 'This goes over the internet and uses about $size of mobile data.';
  }

  @override
  String phoneInstallAsk(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Install $count apps from $name?',
      one: 'Install an app from $name?',
    );
    return '$_temp0';
  }

  @override
  String get phoneAppNew => 'New';

  @override
  String get phoneAppUpdateShort => 'Update';

  @override
  String get phoneInstall => 'Install';

  @override
  String get phoneInstallAllowBody =>
      'Android needs your OK once before Linksy can install apps. Turn on Allow from this source, then come back.';

  @override
  String get phoneInstallAllow => 'Allow installs';

  @override
  String phoneInstalled(String app) {
    return '$app is installed';
  }

  @override
  String phoneInstallCancelled(String app) {
    return '$app wasn\'t installed';
  }

  @override
  String phoneInstallMismatch(String app, String name) {
    return '$app isn\'t what $name said it was, so it wasn\'t installed.';
  }

  @override
  String phoneInstallOtherSigner(String app) {
    return '$app on this phone is from another developer. Android can\'t update it.';
  }

  @override
  String phoneInstallFailed(String app, String reason) {
    return '$app wasn\'t installed: $reason';
  }

  @override
  String get news035PhonesTitle => 'Two phones, no computer';

  @override
  String get news035PhonesBody =>
      'Open a paired phone: send what you copied, a note or a link, make it ring, or pick photos and files by day.';

  @override
  String get news035AppsTitle => 'Send apps to another phone';

  @override
  String get news035AppsBody =>
      'Linksy shows what\'s missing or older there, and Android asks before installing. An app\'s data and logins stay behind.';

  @override
  String get phoneNote => 'Note';

  @override
  String get phoneWhereShort => 'Where';

  @override
  String get phoneShelfPhotos => 'Photos';

  @override
  String get phoneSeeAll => 'See all';

  @override
  String get phoneSelectDay => 'Select day';

  @override
  String get phoneHistory => 'History';

  @override
  String get deviceSnap => 'Snap';

  @override
  String snapSent(String name) {
    return 'Picture sent to $name';
  }

  @override
  String copySent(String name) {
    return 'Copied to $name';
  }

  @override
  String get usbConnectCable => 'Connect by USB Cable';

  @override
  String get settingsSendCopied => 'Send what you copy';

  @override
  String get settingsSendCopiedCaption =>
      'Each time you come back to Linksy, what you copied goes to connected computers. Passwords too, so leave it off if unsure.';

  @override
  String get doctorTitle => 'Why can\'t I see my computer?';

  @override
  String get doctorCaption =>
      'Finds what\'s in the way, and what to do about it';

  @override
  String get doctorAllGood => 'Nothing wrong on this phone';

  @override
  String get doctorAllGoodDetail =>
      'If your computer still doesn\'t show, its firewall may be in the way, or Linksy isn\'t running there.';

  @override
  String get doctorWifi => 'Wi-Fi isn\'t connected';

  @override
  String get doctorWifiDetail => 'Join the same network as your computer.';

  @override
  String get doctorHeard => 'No device heard on this network';

  @override
  String get doctorHeardDetail =>
      'Your computer may be asleep or on another network, or this router keeps devices apart, as guest networks do.';

  @override
  String get doctorVpn => 'A VPN is on';

  @override
  String get doctorVpnDetail =>
      'It can hide your computer from this phone. Turn it off, or let it allow local networks.';

  @override
  String get doctorBattery => 'Battery saving can stop Linksy';

  @override
  String doctorBatteryDetail(String maker) {
    return '$maker phones can close Linksy in the background.';
  }

  @override
  String get doctorPowerSave => 'Battery Saver is on';

  @override
  String get doctorPowerSaveDetail =>
      'It limits what Linksy can do while the screen is off.';

  @override
  String get doctorDataSaver => 'Data Saver is on';

  @override
  String get doctorDataSaverDetail =>
      'It can stop Linksy from connecting in the background.';

  @override
  String get doctorOpenSettings => 'Open settings';

  @override
  String get doctorShowHow => 'Show me how';

  @override
  String get doctorCheckAgain => 'Check again';

  @override
  String get news035DeckTitle => 'Build your deck on the phone';

  @override
  String get news035DeckBody =>
      'Tap the pencil or hold a tile. Drag it, pull it to any size, and the others make room. Turn the phone for the landscape deck.';

  @override
  String get news035SnapTitle => 'Snap to Computer';

  @override
  String get news035SnapBody =>
      'Take a picture from a computer\'s page or the Quick Settings tile, and it goes straight there, ready to paste.';

  @override
  String get news035CopyTitle => 'Copy to Computer';

  @override
  String get news035CopyBody =>
      'Select text in any app and pick Copy to Computer. And when something won\'t connect, Settings › Connection says why.';

  @override
  String get controlsNoDnd =>
      'Allow Do Not Disturb access to Linksy on the phone first';

  @override
  String get controlsNoFlashlight => 'The flashlight can\'t be used right now';

  @override
  String get controlsDenied => 'Android didn\'t allow this';

  @override
  String get snapNoCamera => 'Linksy needs the camera permission';

  @override
  String snapAsked(String name) {
    return 'Take a picture for $name';
  }

  @override
  String get settingsComputerNotifications => 'Your computer\'s notifications';

  @override
  String get settingsComputerNotificationsCaption =>
      'Shows them here, once you turn it on for this phone on the computer too';

  @override
  String get settingsDndAccess => 'Do Not Disturb access';

  @override
  String get settingsDndAccessCaption =>
      'Lets your computers change Do Not Disturb here';

  @override
  String get settingsDndAccessOn => 'Allowed: your computers can change it';

  @override
  String get settingsTurnTaps => 'Turn taps in landscape';

  @override
  String get settingsTurnTapsCaption =>
      'Only if taps from a computer land in the wrong place with the phone on its side';

  @override
  String get deckDiscardTitle => 'Discard your changes?';

  @override
  String get deckDiscard => 'Discard';

  @override
  String get deckKeepEditing => 'Keep editing';

  @override
  String get deckUndo => 'Undo';

  @override
  String get deckRedo => 'Redo';

  @override
  String get deckCopy => 'Copy';

  @override
  String get deckPage => 'Page';

  @override
  String deckPageN(int n) {
    return 'Page $n';
  }

  @override
  String deckPages(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String get deckRemoveShort => 'Remove';

  @override
  String get deckNoRoom => 'No room for it here';

  @override
  String get deckFillForMe => 'Fill for me';

  @override
  String get deckTryIt => 'Try it';

  @override
  String get deckLayouts => 'Layouts';

  @override
  String get deckPortrait => 'Portrait';

  @override
  String get deckLandscape => 'Landscape';

  @override
  String get deckAddSearch => 'Search what it can do';

  @override
  String get deckLive => 'Live on the deck';

  @override
  String get deckSuggested => 'Suggested';

  @override
  String get deckMusic => 'Music';

  @override
  String get deckClock => 'Clock';

  @override
  String get deckName => 'Name';

  @override
  String get deckDoes => 'What it does';

  @override
  String get deckAccent => 'Accent';

  @override
  String get deckRename => 'Rename';

  @override
  String get deckNewLayout => 'Start a new one from';

  @override
  String get deckBlank => 'Blank';

  @override
  String get deckPresenter => 'Presenter';

  @override
  String get deckLandscapeFromPortrait => 'Make landscape from portrait';

  @override
  String get deckMade => 'Done, have a look in Landscape';

  @override
  String deckUseComputers(String name) {
    return 'Use the one on $name';
  }

  @override
  String deckSavedHere(String name) {
    return 'Saved on this phone for now. $name keeps its own until it can take this one.';
  }

  @override
  String get deckWidth => 'Width';

  @override
  String get deckHeight => 'Height';

  @override
  String get deckStartFromPortrait => 'Start from your portrait deck';

  @override
  String get deckStartEmpty => 'Start empty';

  @override
  String get remoteMiddle => 'Middle';

  @override
  String get remoteMiddleClick => 'Middle click';

  @override
  String get remoteSendText => 'Write';

  @override
  String get remoteSendTextCaption =>
      'Write here with your keyboard\'s swiping, words and corrections, then send it where the computer\'s cursor is.';

  @override
  String get remoteSendTextHint => 'A message, a search, a long line…';

  @override
  String get remoteSendTextGo => 'Send to the computer';

  @override
  String get settingsEdgeScroll => 'Scroll strip';

  @override
  String get settingsEdgeScrollCaption =>
      'One finger along the touchpad\'s right edge scrolls, for one-handed use.';

  @override
  String get settingsKeyboardSuggestions => 'Keyboard suggestions';

  @override
  String get settingsKeyboardSuggestionsCaption =>
      'Swiping and word suggestions on the Remote\'s keyboard. Off, each key goes as you press it.';

  @override
  String get deckGridTitle => 'Grid';

  @override
  String deckGridColumns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count columns',
      one: '1 column',
    );
    return '$_temp0';
  }

  @override
  String deckGridRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows',
      one: '1 row',
    );
    return '$_temp0';
  }

  @override
  String get deckGridBigger => 'Bigger tiles';

  @override
  String get deckGridSmaller => 'Smaller tiles';

  @override
  String get homeQuickMore => 'More';

  @override
  String get deckGauges => 'The computer now';

  @override
  String get deckStatCpu => 'CPU';

  @override
  String get deckStatRam => 'Memory';

  @override
  String get deckStatSwap => 'Swap';

  @override
  String get deckStatDisk => 'Disk';

  @override
  String get deckStatBattery => 'Battery';

  @override
  String get deckStatTemp => 'Temperature';

  @override
  String get deckStatDown => 'Download';

  @override
  String get deckStatUp => 'Upload';

  @override
  String get deckStatUptime => 'Uptime';

  @override
  String get deckThemeFluoro => 'Fluoro';

  @override
  String get deckThemePads => 'Pads';

  @override
  String get deckThemeCrystal => 'Crystal';

  @override
  String get ctlTextNotAllowed => 'Not sent: the phone didn\'t allow it';

  @override
  String smsAskTitle(String name) {
    return '$name wants to send a text';
  }

  @override
  String smsAskTo(String to) {
    return 'To $to';
  }

  @override
  String smsAskAlways(String name) {
    return 'Don\'t ask again for $name';
  }

  @override
  String get smsAskSend => 'Send';

  @override
  String get smsAskDont => 'Don\'t send';

  @override
  String get settingsBluetooth => 'Bluetooth without Wi-Fi';

  @override
  String get settingsBluetoothCaption =>
      'Notifications, the clipboard and small files. Uses more battery.';

  @override
  String get settingsBluetoothOff => 'Turn on Bluetooth on this phone.';

  @override
  String get settingsBluetoothDenied => 'Allow “Nearby devices” for Linksy.';

  @override
  String get settingsBluetoothUnpaired =>
      'Pair the computer in Android\'s Bluetooth settings first.';

  @override
  String get commonConnectedByBluetooth => 'Connected by Bluetooth';

  @override
  String get errorNeedsWifi =>
      'Bluetooth is too slow for this. Use the same Wi-Fi or the USB cable.';

  @override
  String get otherBuildMovedTitle => 'Notifications left this version';

  @override
  String get otherBuildTitle => 'This needs the Play Protect version';

  @override
  String get otherBuildBody =>
      'In some countries, Google Play Protect blocks installing apps that can read notifications or texts, so this version of Linksy no longer does. The Play Protect version does both. It installs over this one and keeps your devices and settings. Android will ask you to allow notification access again.';

  @override
  String get otherBuildInstall => 'Install the Play Protect Version';

  @override
  String get otherBuildHelp => 'If Google Blocks It';

  @override
  String get otherBuildKeep => 'Keep This Version';

  @override
  String get otherBuildAllow => 'Allow Linksy to install apps, then try again.';

  @override
  String get otherBuildSetting =>
      'Not in this version of Linksy. Tap to get the one that has it.';
}
