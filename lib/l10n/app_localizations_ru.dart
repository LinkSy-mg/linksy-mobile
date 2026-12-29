// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Linksy';

  @override
  String get onboardingWelcome => 'Добро пожаловать в Linksy';

  @override
  String get onboardingChooseLanguage => 'Выберите язык';

  @override
  String get onboardingLanguageHint => 'Его можно изменить позже в настройках.';

  @override
  String get onboardingContinue => 'Продолжить';

  @override
  String get onboardingSetUpTitle => 'Настройка Linksy';

  @override
  String get onboardingSetUpSubtitle =>
      'Выберите, что может делать Linksy. Ничего не покинет этот телефон, пока вы не разрешите.';

  @override
  String get onboardingNotifications => 'Уведомления';

  @override
  String get onboardingNotificationsDetail =>
      'О входящих файлах и о том, когда компьютер использует ваш экран, камеру или микрофон, — с кнопкой «Остановить».';

  @override
  String get onboardingCamera => 'Камера';

  @override
  String get onboardingCameraDetail =>
      'Сканирует QR-коды для сопряжения и, с вашего разрешения, позволяет компьютеру использовать её как веб-камеру.';

  @override
  String get onboardingAway => 'Вне дома';

  @override
  String get onboardingAwayDetail =>
      'Доступ к вашим компьютерам через интернет, когда вы не в одной сети Wi-Fi. Сквозное шифрование.';

  @override
  String get onboardingBackground => 'Работать в фоне';

  @override
  String get onboardingBackgroundDetail =>
      'Файлы и звонки работают, даже когда Linksy закрыт. Показывается тихое уведомление.';

  @override
  String get onboardingFolder => 'Открыть папку для компьютеров';

  @override
  String get onboardingFolderDetail =>
      'Ваши компьютеры смогут открыть выбранную вами папку в своём файловом менеджере.';

  @override
  String get onboardingPhotos => 'Папка для резервного копирования фото';

  @override
  String get onboardingPhotosDetail =>
      'Выберите папку камеры, чтобы копировать новые фото на компьютер. Включается для каждого компьютера отдельно.';

  @override
  String get onboardingLocate => 'Разрешить компьютерам находить этот телефон';

  @override
  String get onboardingLocateDetail =>
      'Компьютер может один раз спросить, где этот телефон. Ничего не сохраняется.';

  @override
  String get onboardingAllow => 'Разрешить';

  @override
  String get onboardingAllowed => 'Разрешено';

  @override
  String get onboardingChooseFolder => 'Выбрать';

  @override
  String onboardingFolderChosen(String folder) {
    return '«$folder»';
  }

  @override
  String get onboardingAnytime =>
      'Любой из этих пунктов можно включить или выключить в настройках в любое время.';

  @override
  String get onboardingStart => 'Начать пользоваться Linksy';

  @override
  String get onboardingBack => 'Назад';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get languageDone => 'Готово';

  @override
  String get ctlClipboardFileTooBig =>
      'В буфер обмена помещается только файл размером до 10 MB.';

  @override
  String get ctlClipboardCopyFailed => 'Не удалось поместить в буфер обмена';

  @override
  String get ctlLocateOff =>
      'Определение местоположения выключено в Linksy на этом телефоне';

  @override
  String get ctlTextsOff => 'SMS выключены в Linksy на этом телефоне';

  @override
  String get ctlYourComputer => 'ваш компьютер';

  @override
  String get ctlAnd => 'и';

  @override
  String ctlKeepingLocked(String names) {
    return '$names будут блокироваться, когда вы уходите';
  }

  @override
  String get ctlStayingConnected =>
      'Связь с вашими компьютерами поддерживается';

  @override
  String ctlTransferRequest(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name хочет отправить вам $count файла',
      many: '$name хочет отправить вам $count файлов',
      few: '$name хочет отправить вам $count файла',
      one: '$name хочет отправить вам $count файл',
    );
    return '$_temp0';
  }

  @override
  String get ctlClipboardEmpty => 'Буфер обмена пуст.';

  @override
  String get ctlClipboardTooMuch =>
      'В буфере обмена слишком много текста для отправки.';

  @override
  String get ctlPing => 'Сигнал';

  @override
  String ctlPingFrom(String name) {
    return 'От $name';
  }

  @override
  String get ctlTextTooMuch => 'Слишком много текста для отправки.';

  @override
  String get ctlDeclined => 'Отклонено';

  @override
  String get ctlScreenPermission =>
      'Для показа экрана нужно разрешение Android на его запись.';

  @override
  String get ctlCameraPermission =>
      'Чтобы работать как веб-камера, Linksy нужно разрешение на камеру.';

  @override
  String get ctlMicrophonePermission =>
      'Чтобы работать как микрофон, Linksy нужно разрешение на микрофон.';

  @override
  String get ctlTerminalTitle => 'Терминал';

  @override
  String get errorThatDevice => 'Это устройство';

  @override
  String get errorOtherDevice => 'Другое устройство';

  @override
  String get errorComputerOnCable => 'Компьютер на кабеле';

  @override
  String errorDeviceAt(String address) {
    return 'Устройство по адресу $address';
  }

  @override
  String errorUnreachable(String name) {
    return '$name: нет связи. Проверьте, что устройство включено и в этой сети.';
  }

  @override
  String errorDeclined(String name) {
    return '$name: запрос отклонён.';
  }

  @override
  String errorTimeout(String name) {
    return '$name: нет ответа вовремя.';
  }

  @override
  String errorNotPaired(String name) {
    return '$name: сопряжение больше не действует. Выполните сопряжение снова, чтобы делиться.';
  }

  @override
  String errorUnsupported(String name) {
    return '$name пока так не умеет.';
  }

  @override
  String errorNotFromAway(String name) {
    return '$name разрешает это только в той же сети. Владелец может разрешить для этого телефона всё вне дома.';
  }

  @override
  String get errorInvalid => 'Не получилось.';

  @override
  String get errorSomethingWrong => 'Что-то пошло не так.';

  @override
  String errorSomethingWrongDetail(String detail) {
    return 'Что-то пошло не так: $detail';
  }

  @override
  String get terminalRefusedComputer => 'Компьютер';

  @override
  String get terminalRefusedCode => 'Неверный код.';

  @override
  String terminalRefusedCodeTries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Неверный код, осталось $count попытки.',
      many: 'Неверный код, осталось $count попыток.',
      few: 'Неверный код, осталось $count попытки.',
      one: 'Неверный код, осталась $count попытка.',
    );
    return '$_temp0';
  }

  @override
  String terminalRefusedLocked(String name) {
    return 'Слишком много неверных кодов. Разблокируйте терминал на $name.';
  }

  @override
  String terminalRefusedOff(String name) {
    return 'На $name откройте страницу этого телефона и разрешите там терминал.';
  }

  @override
  String terminalRefusedAway(String name) {
    return '$name разрешает терминал только в той же сети, если там не включено «Разрешить всё вне дома».';
  }

  @override
  String terminalRefusedUnsupported(String name) {
    return '$name не может открыть терминал.';
  }

  @override
  String terminalRefusedLimit(String name) {
    return 'На $name для этого телефона уже запущено 8 терминалов. Сначала закройте один.';
  }

  @override
  String terminalRefusedDeclined(String name) {
    return '$name не разрешил.';
  }

  @override
  String modelDescription(String os, String kind) {
    return '$kind $os';
  }

  @override
  String get modelKindDesktop => 'Настольный компьютер';

  @override
  String get modelKindLaptop => 'Ноутбук';

  @override
  String get modelKindPhone => 'Телефон';

  @override
  String get modelKindTablet => 'Планшет';

  @override
  String get modelOsUnknown => 'Неизвестно';

  @override
  String get deviceNothingOfKind => 'Здесь пока ничего нет.';

  @override
  String deviceBattery(int level) {
    return '$level%';
  }

  @override
  String deviceBatteryCharging(int level) {
    return '$level%, заряжается';
  }

  @override
  String deviceReachableUntil(String day) {
    return 'Доступен вне дома до $day';
  }

  @override
  String get deviceLocksWhenLeave =>
      'Блокируется, когда вы уходите с этим телефоном';

  @override
  String get deviceBack => 'Назад';

  @override
  String get deviceMore => 'Ещё';

  @override
  String deviceShortId(String id) {
    return 'ID $id';
  }

  @override
  String get deviceChangePicture => 'Сменить картинку';

  @override
  String get deviceAddPicture => 'Добавить картинку';

  @override
  String get deviceRemovePicture => 'Удалить картинку';

  @override
  String get deviceForgetThis => 'Забыть это устройство';

  @override
  String deviceForgetTitle(String name) {
    return 'Забыть $name?';
  }

  @override
  String get deviceForgetBody =>
      'Чтобы снова делиться с ним, понадобится новое сопряжение. Его история на этом телефоне тоже будет удалена.';

  @override
  String get deviceForget => 'Забыть';

  @override
  String get deviceCancel => 'Отмена';

  @override
  String get deviceSendFiles => 'Отправить файлы';

  @override
  String get deviceSendFilesCaption => 'Фото, документы, что угодно';

  @override
  String get deviceClipboard => 'Буфер обмена';

  @override
  String get deviceClipboardCaption => 'Отправить скопированное';

  @override
  String get devicePing => 'Сигнал';

  @override
  String get devicePingCaption => 'Пусть прозвенит';

  @override
  String get deviceRemote => 'Пульт';

  @override
  String get deviceRemoteCaption => 'Тачпад и слайды';

  @override
  String get deviceRinging => 'Звонит…';

  @override
  String get deviceFindIt => 'Найти';

  @override
  String get deviceTapToStop => 'Нажмите, чтобы остановить';

  @override
  String get deviceFindItCaption => 'Громкий звонок';

  @override
  String get devicePrevious => 'Предыдущий';

  @override
  String get devicePause => 'Пауза';

  @override
  String get devicePlay => 'Воспроизвести';

  @override
  String get deviceNext => 'Следующий';

  @override
  String deviceAllowOn(String name) {
    return 'Разрешите на $name…';
  }

  @override
  String get deviceSeeScreen => 'Его экран';

  @override
  String get deviceSeeScreenCaption =>
      'Смотрите здесь или управляйте касаниями';

  @override
  String get deviceWatch => 'Смотреть';

  @override
  String get deviceControl => 'Управлять';

  @override
  String get deviceTerminal => 'Терминал';

  @override
  String deviceTerminalShell(String name) {
    return 'Командная оболочка на $name, защищённая кодом';
  }

  @override
  String deviceTerminalsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Открыто $count терминала',
      many: 'Открыто $count терминалов',
      few: 'Открыто $count терминала',
      one: 'Открыт $count терминал',
    );
    return '$_temp0';
  }

  @override
  String get deviceFilterAll => 'Все';

  @override
  String get deviceFilterFiles => 'Файлы';

  @override
  String get deviceFilterClipboard => 'Буфер';

  @override
  String get deviceFilterLinks => 'Ссылки';

  @override
  String get deviceFilterShowAll => 'Показать всё';

  @override
  String get deviceFilterShowFiles => 'Показать файлы';

  @override
  String get deviceFilterShowClipboard => 'Показать буфер обмена';

  @override
  String get deviceFilterShowLinks => 'Показать ссылки';

  @override
  String get deviceActivity => 'История';

  @override
  String deviceReadyWhenAsks(String name) {
    return 'Готов, когда $name попросит';
  }

  @override
  String get deviceWebcam => 'Веб-камера';

  @override
  String get deviceInUseNow => 'Используется';

  @override
  String get deviceControls => 'Настройки';

  @override
  String get deviceMicrophone => 'Микрофон';

  @override
  String get deviceStop => 'Стоп';

  @override
  String get deviceSecondDisplay => 'Второй экран';

  @override
  String get deviceShowingNow => 'Показывает';

  @override
  String deviceReadySize(int width, int height) {
    return 'Готов · $width × $height';
  }

  @override
  String get devicePhoneAs => 'Этот телефон как';

  @override
  String deviceStartedOn(String name) {
    return 'Запускается на $name';
  }

  @override
  String get deviceFasterOverUsb => 'Через USB-кабель быстрее и стабильнее.';

  @override
  String get deviceBackUpPhotos => 'Копировать фото';

  @override
  String devicePhotosGoTo(String name) {
    return 'Новые фото попадут в папку «Изображения» на $name';
  }

  @override
  String devicePhotosDeclined(String name) {
    return '$name не принимает фото. Включите там «Импортировать фото с телефонов».';
  }

  @override
  String devicePhotosFrom(String folder) {
    return 'Из $folder';
  }

  @override
  String get devicePhotosFromCamera => 'Из папки камеры';

  @override
  String devicePhotosLast(String time) {
    return 'последний раз $time';
  }

  @override
  String get deviceGetClipboard => 'Получать его буфер обмена';

  @override
  String deviceGetClipboardDetail(String name) {
    return 'Текст, скопированный на $name, появляется здесь, пока есть связь';
  }

  @override
  String get deviceSyncClipboard => 'Синхронизировать буфер обмена';

  @override
  String deviceSyncClipboardOn(String name) {
    return 'Включено на $name. Текст, скопированный там, появляется здесь. То, что вы копируете здесь, уходит туда, когда вы открываете Linksy или нажимаете «Отправить буфер обмена» в быстрых настройках.';
  }

  @override
  String deviceSyncClipboardOff(String name) {
    return 'Выключено. Включите в Linksy на $name: на странице этого телефона, затем «Настройки».';
  }

  @override
  String get deviceAwayAll => 'Разрешить всё вне дома';

  @override
  String get deviceAwayAllOn =>
      'Вне дома тоже: этот экран, веб-камера, микрофон и файлы';

  @override
  String get deviceAwayAllOff =>
      'Вне дома: буфер обмена, ссылки, файлы, звонок, фото и управление';

  @override
  String get deviceNothingShared => 'Пока ничего не отправлено';

  @override
  String deviceNothingSharedBody(String name) {
    return 'Здесь появятся файлы, текст из буфера обмена и сигналы между этим телефоном и $name.';
  }

  @override
  String activityItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count объекта',
      many: '$count объектов',
      few: '$count объекта',
      one: '$count объект',
    );
    return '$_temp0';
  }

  @override
  String activityQuoted(String text) {
    return '«$text»';
  }

  @override
  String get activityClipboardText => 'Текст из буфера обмена';

  @override
  String get activityPing => 'Сигнал';

  @override
  String get activityYourScreen => 'Ваш экран';

  @override
  String get activityYourCamera => 'Ваша камера';

  @override
  String get activitySecondDisplay => 'Второй экран';

  @override
  String get activityLink => 'Ссылка';

  @override
  String get activityRangThisPhone => 'Звонок на этот телефон';

  @override
  String get activityRangIt => 'Звонок на устройство';

  @override
  String get activityTouchpadKeyboard => 'Тачпад и клавиатура';

  @override
  String get activityItsScreen => 'Его экран';

  @override
  String get activityYourMicrophone => 'Ваш микрофон';

  @override
  String get activityWhereThisPhone => 'Где этот телефон';

  @override
  String get activityWatchingNow => 'Просмотр идёт';

  @override
  String get activityWatched => 'Просмотрен';

  @override
  String get activityInUseWebcam => 'Работает как веб-камера';

  @override
  String get activityUsedWebcam => 'Работала как веб-камера';

  @override
  String get activityBeingControlled => 'Сейчас под управлением';

  @override
  String get activityWatchedControlled => 'Просмотр и управление';

  @override
  String get activityWatchedFromPhone => 'Просмотрен с этого телефона';

  @override
  String get activityInUseNow => 'Используется';

  @override
  String get activityWasTouchpad => 'Этот телефон был его тачпадом';

  @override
  String get activityWasSecondDisplay => 'Этот телефон был его вторым экраном';

  @override
  String get activityLinkReceived => 'Ссылка получена';

  @override
  String get activityOpenedOnComputer => 'Открыта на компьютере';

  @override
  String get activityInUseMicrophone => 'Работает как микрофон';

  @override
  String get activityUsedMicrophone => 'Работал как микрофон';

  @override
  String get activityNotTold => 'Не сообщено';

  @override
  String get activityToldWhere => 'Сообщено, где этот телефон';

  @override
  String get activityAskedToFind => 'Запрос найти этот телефон';

  @override
  String get activityToFindIt => 'Чтобы найти его';

  @override
  String get activityDeclined => 'Отклонено';

  @override
  String get activityFailed => 'Ошибка';

  @override
  String get activityInProgress => 'Выполняется';

  @override
  String get activityReconnecting =>
      'Связь потеряна, продолжится, когда вернётся';

  @override
  String get activityCopiedHere => 'Скопировано сюда';

  @override
  String get activityReceived => 'Получено';

  @override
  String get activitySent => 'Отправлено';

  @override
  String get activityStop => 'Остановить';

  @override
  String get activityCancel => 'Отменить';

  @override
  String get activityCopyAgain => 'Скопировать снова';

  @override
  String get activityCopied => 'Скопировано';

  @override
  String get activityCopyLink => 'Копировать ссылку';

  @override
  String get activityLinkCopied => 'Ссылка скопирована';

  @override
  String get activityNoAppForLink =>
      'Здесь нет приложения, которое откроет эту ссылку.';

  @override
  String activityFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String activityFileMissing(String name) {
    return '$name больше нет на месте.';
  }

  @override
  String activityNoAppForFile(String name) {
    return 'На этом телефоне нет приложения, которое откроет $name.';
  }

  @override
  String get activityWaitingForYou => 'Ждём, пока вы примете…';

  @override
  String get activityWaitingForDevice => 'Ждём, пока устройство примет…';

  @override
  String activityWaitingFor(String name) {
    return 'Ждём, пока $name примет…';
  }

  @override
  String activityProgress(String done, String total) {
    return '$done из $total';
  }

  @override
  String get homeSettings => 'Настройки';

  @override
  String get homeYourDevices => 'Ваши устройства';

  @override
  String get homeNearbyNotPaired => 'Рядом, без сопряжения';

  @override
  String get homeAddDevice => 'Добавить устройство';

  @override
  String homeVisible(String name) {
    return '$name виден в этой сети Wi-Fi';
  }

  @override
  String get homeUpdateTitle => 'Обновите Linksy, чтобы оставаться на связи';

  @override
  String get homeUpdateBody =>
      'Ваши компьютеры используют более новую версию Linksy, чем это приложение.';

  @override
  String get homeGetUpdate => 'Обновить';

  @override
  String get homeSendFiles => 'Отправить файлы';

  @override
  String get homePair => 'Связать';

  @override
  String get homeStepOpen => 'Откройте Linksy на компьютере';

  @override
  String get homeStepChoose => 'Выберите «Добавить устройство»';

  @override
  String get homeStepScan => 'Отсканируйте его этим телефоном';

  @override
  String get homeConnectTitle => 'Подключите\nпервое устройство';

  @override
  String get homeConnectSubtitle =>
      'Напрямую через ваш Wi-Fi. Без аккаунта и облака.';

  @override
  String get pairingAddDevice => 'Добавить устройство';

  @override
  String get pairingAddDeviceHint =>
      'На другом устройстве откройте Linksy и выберите «Добавить устройство».';

  @override
  String get pairingScanQr => 'Сканировать QR-код';

  @override
  String get pairingScanQrCaption => 'Быстрее всего. Ничего не надо вводить.';

  @override
  String get pairingByAddress => 'Связать по адресу';

  @override
  String get pairingByAddressCaption => 'Если другое устройство не находится.';

  @override
  String pairingWith(String name) {
    return 'Сопряжение с $name…';
  }

  @override
  String get pairingWithOtherDevice => 'Сопряжение с другим устройством…';

  @override
  String get pairingAddressHint =>
      'Адрес указан в настройках Linksy на другом устройстве.';

  @override
  String pairingPortHint(String port) {
    return 'Порт $port, если не указать другой.';
  }

  @override
  String get pairingPair => 'Связать';

  @override
  String pairingWantsToPair(String name) {
    return '$name хочет связаться';
  }

  @override
  String pairingPairWith(String name) {
    return 'Сопряжение с $name';
  }

  @override
  String get pairingCodeHint => 'На обоих экранах должен быть этот код.';

  @override
  String pairingCodeLabel(String code) {
    return 'Код $code';
  }

  @override
  String get pairingCodesMatch => 'Коды совпадают';

  @override
  String get scanNeedsCamera =>
      'Чтобы отсканировать код сопряжения, Linksy нужна камера. Разрешите её или свяжитесь по адресу.';

  @override
  String get scanCameraUnavailable => 'Камера недоступна.';

  @override
  String get scanFlashlight => 'Фонарик';

  @override
  String get scanTitle => 'Отсканируйте код';

  @override
  String get scanWrongCode =>
      'Это не код Linksy. На компьютере откройте Linksy → Pair with QR Code.';

  @override
  String get scanHint =>
      'На компьютере откройте Linksy и выберите «Добавить устройство».';

  @override
  String get shareSheetPutOnClipboard => 'В буфер обмена';

  @override
  String shareSheetSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправить $count файла',
      many: 'Отправить $count файлов',
      few: 'Отправить $count файла',
      one: 'Отправить $count файл',
    );
    return '$_temp0';
  }

  @override
  String get shareSheetOpenOnComputer => 'Открыть на компьютере';

  @override
  String get shareSheetSendToClipboard => 'Отправить в буфер обмена';

  @override
  String get shareSheetNoClipboardFiles =>
      'Ни один из ваших компьютеров пока не принимает файлы в буфер обмена. Обновите там Linksy.';

  @override
  String get shareSheetNoComputers =>
      'Сначала свяжите компьютер, а потом делитесь с ним из любого приложения.';

  @override
  String get shareSheetSendFileInstead => 'Лучше отправить файл';

  @override
  String get shareSheetClipboardInstead =>
      'Лучше поместить в буфер обмена компьютера';

  @override
  String get shareSheetOpenLinkInstead => 'Лучше открыть ссылку';

  @override
  String get shareSheetSendAsTextInstead =>
      'Лучше отправить текстом в буфер обмена';

  @override
  String shareSheetPuttingOnClipboard(String name) {
    return 'Помещаем в буфер обмена $name';
  }

  @override
  String get shareSheetPuttingOnClipboardUnnamed =>
      'Помещаем в буфер обмена компьютера';

  @override
  String shareSheetOpened(String name) {
    return 'Открыто на $name';
  }

  @override
  String get shareSheetOpenedUnnamed => 'Открыто на компьютере';

  @override
  String shareSheetSentToClipboard(String name) {
    return 'Отправлено в буфер обмена $name';
  }

  @override
  String get shareSheetSentToClipboardUnnamed =>
      'Отправлено в буфер обмена компьютера';

  @override
  String shareSheetSentALink(String name) {
    return '$name отправил ссылку';
  }

  @override
  String get shareSheetOpen => 'Открыть';

  @override
  String get shareSheetCopyLink => 'Копировать ссылку';

  @override
  String get shareSheetLinkCopied => 'Ссылка скопирована';

  @override
  String incomingSendingYou(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$name отправляет вам $_temp0';
  }

  @override
  String incomingTotal(String size) {
    return 'Всего $size';
  }

  @override
  String incomingMore(int count) {
    return '+ ещё $count';
  }

  @override
  String get incomingAccept => 'Принять';

  @override
  String get appInvalidPairingLink =>
      'Эта ссылка для сопряжения недействительна.';

  @override
  String appPairingFailed(String reason) {
    return 'Сопряжение не удалось: $reason';
  }

  @override
  String appCouldntPair(String name, String reason) {
    return 'Не удалось связаться с $name: $reason';
  }

  @override
  String appPairedWith(String name) {
    return 'Связано с $name';
  }

  @override
  String appNotification(String name, String text) {
    return '$name: $text';
  }

  @override
  String appCopiedText(String name) {
    return 'Скопирован текст с $name';
  }

  @override
  String appCopiedFile(String file, String name) {
    return 'Скопирован $file с $name';
  }

  @override
  String get appCouldntStart => 'Не удалось запустить Linksy';

  @override
  String get commonDismiss => 'Скрыть';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonDecline => 'Отклонить';

  @override
  String get commonClose => 'Закрыть';

  @override
  String get commonNotNow => 'Не сейчас';

  @override
  String get commonConnected => 'Подключено';

  @override
  String get commonNearby => 'Рядом';

  @override
  String get commonNotNearby => 'Не рядом';

  @override
  String get commonUsbCable => 'USB-кабель';

  @override
  String get commonAwayFromHome => 'Вне дома';

  @override
  String get commonSameWifi => 'Та же сеть Wi-Fi';

  @override
  String get commonConnectedByUsb => 'Подключено по USB';

  @override
  String get commonConnectedAway => 'Подключено вне дома';

  @override
  String commonBattery(int level) {
    return 'Батарея $level процентов';
  }

  @override
  String commonBatteryCharging(int level) {
    return 'Батарея $level процентов, заряжается';
  }

  @override
  String formatBytesSmall(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count байта',
      many: '$count байт',
      few: '$count байта',
      one: '$count байт',
    );
    return '$_temp0';
  }

  @override
  String formatSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count секунды',
      many: 'Осталось $count секунд',
      few: 'Осталось $count секунды',
      one: 'Осталась $count секунда',
    );
    return '$_temp0';
  }

  @override
  String formatMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count минуты',
      many: 'Осталось $count минут',
      few: 'Осталось $count минуты',
      one: 'Осталась $count минута',
    );
    return '$_temp0';
  }

  @override
  String formatHoursLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось около $count часа',
      many: 'Осталось около $count часов',
      few: 'Осталось около $count часов',
      one: 'Осталось около $count часа',
    );
    return '$_temp0';
  }

  @override
  String get formatToday => 'Сегодня';

  @override
  String get formatYesterday => 'Вчера';

  @override
  String get formatPhone => 'Телефон';

  @override
  String get settingsBack => 'Назад';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsSearch => 'Поиск в настройках';

  @override
  String settingsNothingMatches(String query) {
    return 'Ничего не найдено по запросу «$query»';
  }

  @override
  String get settingsRecommended => 'Рекомендуем';

  @override
  String get settingsReceiving => 'Получение';

  @override
  String get settingsFiles => 'Файлы';

  @override
  String get settingsSaveLocation => 'Куда сохранять';

  @override
  String settingsSaveLocationUse(String path) {
    return 'Использовать $path';
  }

  @override
  String get settingsSaveLocationPath => 'Загрузки › Linksy';

  @override
  String get settingsAcceptFromMyDevices => 'Принимать с моих устройств';

  @override
  String get settingsAcceptFromMyDevicesCaption =>
      'Файлы со связанных устройств приходят без вопросов.';

  @override
  String get settingsConnection => 'Подключение';

  @override
  String get settingsWays => 'Как он связывается с компьютерами';

  @override
  String get settingsStayConnected => 'Оставаться на связи';

  @override
  String get settingsStayConnectedCaption =>
      'Быстрее обмен с устройствами рядом. Расходует больше заряда.';

  @override
  String get settingsKeepRunning => 'Работать в фоне';

  @override
  String get settingsKeepRunningCaption =>
      'Файлы, копирование фото и звонки работают, даже когда Linksy закрыт. Показывается тихое уведомление.';

  @override
  String get settingsStartAtBoot => 'Запускать вместе с телефоном';

  @override
  String get settingsStartAtBootCaption =>
      'После перезагрузки компьютеры видят этот телефон, даже если Linksy не открыт. Показывает тихое уведомление.';

  @override
  String get settingsAwayFromHome => 'Вне дома';

  @override
  String get settingsAwayFromHomeCaption =>
      'Доступ к вашим компьютерам через интернет, когда вы не в одной сети, — в течение недели после последней встречи в ней. Сквозное шифрование.';

  @override
  String get settingsRelay => 'Релейный сервер';

  @override
  String get settingsRelayDefault => 'Релей Linksy';

  @override
  String get settingsRelayCaption =>
      'Адрес релея, который вы разместили сами, например https://relay.example.com. Оставьте пустым, чтобы использовать релей Linksy. Задайте один и тот же релей на всех устройствах.';

  @override
  String get settingsWithYourComputers => 'С вашими компьютерами';

  @override
  String get settingsPauseMusic => 'Пауза музыки при звонках';

  @override
  String get settingsPauseMusicCaption =>
      'Ваши компьютеры ставят воспроизведение на паузу, пока идёт вызов или разговор, и продолжают после.';

  @override
  String get settingsBrowseFiles => 'Доступ компьютеров к файлам';

  @override
  String get settingsFilesFolder => 'Выбранная папка';

  @override
  String get settingsFilesAll => 'Все файлы';

  @override
  String get settingsFilesAllCaption =>
      'Ваши компьютеры могут открыть любой файл на этом телефоне.';

  @override
  String get settingsFilesAllAllow =>
      'Разрешите Linksy «Доступ ко всем файлам» в настройках Android.';

  @override
  String get settingsBrowseFilesChoose =>
      'Выберите папку, которую компьютеры смогут открыть в файловом менеджере, например «Документы» (Android не разрешает «Загрузки»).';

  @override
  String settingsSharesFolder(String folder) {
    return 'Открыта папка «$folder». Нажмите, чтобы выбрать другую.';
  }

  @override
  String get settingsPicture => 'Картинка этого телефона';

  @override
  String get settingsPictureChoose =>
      'Ваши компьютеры показывают её для этого телефона. Нажмите, чтобы выбрать.';

  @override
  String get settingsPictureChange =>
      'Ваши компьютеры показывают её для этого телефона. Нажмите, чтобы сменить.';

  @override
  String get settingsPictureRemove => 'Удалить';

  @override
  String get settingsLocate => 'Разрешить компьютерам находить этот телефон';

  @override
  String get settingsLocateCaption =>
      'Компьютер может один раз спросить, где этот телефон, чтобы найти его. Ничего не сохраняется и не отслеживается. Работает, пока Linksy открыт.';

  @override
  String get settingsLocatePermission =>
      'Для этого Linksy нужно разрешение на геолокацию.';

  @override
  String get settingsTexts => 'SMS на компьютерах';

  @override
  String get settingsTextsCaption =>
      'Сопряжённые компьютеры могут читать ваши SMS. SMS, которое компьютер хочет отправить, ждёт здесь вашего согласия.';

  @override
  String get settingsTextsPermission =>
      'Разрешите SMS для Linksy в настройках приложения. Если Android не показывает запрос, откройте там меню ⋮ и сначала выберите «Разрешить ограниченные настройки».';

  @override
  String get settingsPhotoFolder => 'Папка с фото';

  @override
  String get settingsPhotoFolderChoose =>
      'Выберите папку камеры (DCIM › Camera), чтобы копировать фото на компьютер.';

  @override
  String settingsPhotoFolderBacksUp(String folder) {
    return 'Копируется «$folder». Включайте для каждого компьютера на его странице.';
  }

  @override
  String get settingsThisApp => 'Это приложение';

  @override
  String get settingsPermissions => 'Разрешения';

  @override
  String get settingsDemo => 'Демо';

  @override
  String get settingsDemoCaption =>
      'Имитация устройств, пока ядро Linksy не подключено. Эти кнопки запускают то, что сделало бы другое устройство.';

  @override
  String get settingsDemoReceiveFiles => 'Получить файлы';

  @override
  String get settingsDemoReceivePairing => 'Получить запрос на сопряжение';

  @override
  String get settingsDemoReceiveClipboard => 'Получить текст в буфер обмена';

  @override
  String get settingsTagline =>
      'Ваши устройства на связи.\nБез аккаунта и облака.';

  @override
  String get settingsNameTitle => 'Имя этого телефона';

  @override
  String get settingsNameCaption => 'Это имя видят ваши другие устройства.';

  @override
  String get settingsSave => 'Сохранить';

  @override
  String get settingsCancel => 'Отмена';

  @override
  String settingsRename(String name) {
    return 'Переименовать $name';
  }

  @override
  String settingsThisPhone(String shortId) {
    return 'Этот телефон · $shortId';
  }

  @override
  String get settingsPermissionsRow => 'Уведомления и камера';

  @override
  String get settingsPermissionsWhat =>
      'Что Linksy запрашивает у Android и зачем.';

  @override
  String get settingsPermissionsBoth => 'Оба разрешены.';

  @override
  String settingsPermissionsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Разрешено $count из 2. Нажмите, чтобы разрешить остальные.',
      many: 'Разрешено $count из 2. Нажмите, чтобы разрешить остальные.',
      few: 'Разрешено $count из 2. Нажмите, чтобы разрешить остальные.',
      one: 'Разрешено $count из 2. Нажмите, чтобы разрешить остальные.',
    );
    return '$_temp0';
  }

  @override
  String get permissionsTitle => 'Разрешения';

  @override
  String get permissionsIntro =>
      'Linksy просит только то, что нужно, и любое из этого можно изменить позже в настройках.';

  @override
  String get permissionsNotifications => 'Уведомления';

  @override
  String get permissionsNotificationsWhy =>
      'Показывают, когда компьютер видит ваш экран или использует камеру, с кнопкой, чтобы это остановить.';

  @override
  String get permissionsCamera => 'Камера';

  @override
  String get permissionsCameraWhy =>
      'Сканирует QR-код сопряжения и, с вашего разрешения, позволяет компьютеру использовать этот телефон как веб-камеру.';

  @override
  String get permissionsAllow => 'Разрешить';

  @override
  String get permissionsAllowed => 'Разрешено';

  @override
  String get permissionsDone => 'Готово';

  @override
  String get remoteBack => 'Назад';

  @override
  String get remoteTitle => 'Пульт';

  @override
  String remoteAllowOn(String name) {
    return 'Разрешите на $name';
  }

  @override
  String remoteAsks(String name) {
    return 'Linksy на $name спрашивает, может ли этот телефон двигать указатель и печатать.';
  }

  @override
  String get remoteFailed => 'Не получилось';

  @override
  String get remoteStopped => 'Пульт отключён';

  @override
  String remoteEndedBy(String name) {
    return '$name завершил сеанс.';
  }

  @override
  String get remoteTryAgain => 'Повторить';

  @override
  String get remoteTouchpad => 'Тачпад';

  @override
  String get remoteSlides => 'Слайды';

  @override
  String get remoteTouchpadHint =>
      'Ведите одним пальцем, коснитесь для щелчка\nДвумя пальцами — прокрутка, касание двумя — правый щелчок';

  @override
  String get remoteDragHint =>
      'Двойное касание и сдвиг — перетаскивание, касание — отпустить';

  @override
  String get remoteDragging =>
      'Перетаскивание. Поднимите палец и продолжайте, коснитесь, чтобы отпустить';

  @override
  String get remoteLeftClick => 'Левый щелчок';

  @override
  String get remoteRightClick => 'Правый щелчок';

  @override
  String get remoteKeyboard => 'Клавиатура';

  @override
  String get remoteNextSlide => 'Следующий слайд';

  @override
  String get remoteNext => 'Далее';

  @override
  String get remotePreviousSlide => 'Предыдущий слайд';

  @override
  String get remoteSlideBack => 'Назад';

  @override
  String get remoteStartShow => 'Начать (F5)';

  @override
  String get remoteEndShow => 'Завершить (Esc)';

  @override
  String get remoteVolumeHint =>
      'Громкость вниз: далее · Громкость вверх: назад. Экран не гаснет.';

  @override
  String get remoteBrowser => 'Браузер';

  @override
  String get remoteWebBack => 'Назад';

  @override
  String get remoteWebForward => 'Вперёд';

  @override
  String get remoteWebReload => 'Обновить';

  @override
  String get remoteWebHome => 'Домой';

  @override
  String get remoteWebNewTab => 'Новая вкладка';

  @override
  String get remoteWebCloseTab => 'Закрыть вкладку';

  @override
  String get remoteWebNextTab => 'Следующая вкладка';

  @override
  String get remoteWebPrevTab => 'Предыдущая вкладка';

  @override
  String get remoteWebAddress => 'Адрес';

  @override
  String get remoteWebHint =>
      'Управляет браузером на переднем плане компьютера.';

  @override
  String get remoteFirstSlide => 'Первый';

  @override
  String get remoteLastSlide => 'Последний';

  @override
  String get remoteBlackScreen => 'Чёрный экран';

  @override
  String get remoteWhiteScreen => 'Белый экран';

  @override
  String get remoteFromHere => 'С текущего';

  @override
  String get remoteModHint =>
      'Касание: вместе со следующей клавишей. Удержание: нажать отдельно.';

  @override
  String get switchTitle => 'Перейти к';

  @override
  String get switchHere => 'Здесь';

  @override
  String get switchOpen => 'Открыто';

  @override
  String get settingsPointerSpeed => 'Скорость тачпада';

  @override
  String get settingsPointerSpeedCaption =>
      'Насколько сдвигается указатель компьютера при том же жесте';

  @override
  String get ringTitle => 'Я здесь!';

  @override
  String ringLookingFor(String name) {
    return '$name ищет этот телефон.';
  }

  @override
  String get ringFoundIt => 'Нашёл';

  @override
  String get webcamBack => 'Назад';

  @override
  String get webcamTitle => 'Веб-камера';

  @override
  String webcamLiveOn(String name) {
    return 'В эфире на $name';
  }

  @override
  String get webcamStopSemantic => 'Остановить веб-камеру';

  @override
  String get webcamStop => 'Стоп';

  @override
  String get webcamBadgeLive => 'ЭФИР';

  @override
  String get webcamBadgeLock => 'AE/AF ЗАФИКС.';

  @override
  String get webcamBadgeManualFocus => 'MF';

  @override
  String get webcamBadgeTorch => 'ФОНАРИК';

  @override
  String get webcamFacingFront => 'Фронтальная';

  @override
  String get webcamFacingBack => 'Основная';

  @override
  String get webcamTorch => 'Фонарик';

  @override
  String get webcamPortrait => 'Портрет';

  @override
  String get webcamLandscape => 'Альбом';

  @override
  String get webcamLocked => 'Зафиксировано';

  @override
  String get webcamLock => 'Фиксировать';

  @override
  String get webcamTabLight => 'Свет';

  @override
  String get webcamTabFocus => 'Фокус';

  @override
  String get webcamTabColor => 'Цвет';

  @override
  String get webcamTabStream => 'Поток';

  @override
  String get webcamBrightness => 'Яркость';

  @override
  String webcamExposureValue(String value) {
    return '$value EV';
  }

  @override
  String get webcamExposureAuto => 'Эта камера сама настраивает экспозицию.';

  @override
  String get webcamLockExposure => 'Фиксировать экспозицию';

  @override
  String get webcamLockExposureDetail =>
      'Сохраняет текущую яркость. Удерживайте палец на изображении, чтобы зафиксировать точку.';

  @override
  String get webcamFocus => 'Фокус';

  @override
  String get webcamFocusFixed => 'У этой камеры фиксированный фокус.';

  @override
  String get webcamFocusSpotDetail =>
      'Держится там, где вы коснулись. Дважды коснитесь изображения для автофокуса.';

  @override
  String get webcamFocusManualDetail => 'Настраивается вручную ниже.';

  @override
  String get webcamFocusAutoDetail =>
      'Следует за изображением. Коснитесь, чтобы сфокусироваться на точке.';

  @override
  String get webcamFocusAuto => 'Авто';

  @override
  String get webcamFocusSpot => 'Точка';

  @override
  String get webcamFocusManual => 'Вручную';

  @override
  String get webcamDistance => 'Расстояние';

  @override
  String get webcamFar => 'Далеко';

  @override
  String get webcamNear => 'Близко';

  @override
  String get webcamWbAuto => 'Авто';

  @override
  String get webcamWbDaylight => 'Дневной свет';

  @override
  String get webcamWbCloudy => 'Облачно';

  @override
  String get webcamWbShade => 'Тень';

  @override
  String get webcamWbIncandescent => 'Тёплый свет';

  @override
  String get webcamWbFluorescent => 'Офисный свет';

  @override
  String get webcamWhiteBalance => 'Баланс белого';

  @override
  String get webcamLockColors => 'Фиксировать цвета';

  @override
  String get webcamLockColorsDetail => 'Цвета не меняются вместе с освещением.';

  @override
  String get webcamOrientation => 'Ориентация';

  @override
  String get webcamOrientationPortraitDetail =>
      'Высокая картинка с полосами по бокам, для приложений, которым она нужна.';

  @override
  String get webcamOrientationLandscapeDetail =>
      'Заполняет кадр и остаётся ровной, как бы ни стоял телефон.';

  @override
  String get webcamFrameRate => 'Частота кадров';

  @override
  String get webcamFps60Detail =>
      'Плавнее движение; больше трафика и расхода заряда.';

  @override
  String get webcamFps30Detail => 'Стабильно для видеозвонков.';

  @override
  String get webcamFpsOnly30 => 'Эта камера снимает до 30 fps.';

  @override
  String webcamFps(String fps) {
    return '$fps fps';
  }

  @override
  String get webcamResolution => 'Разрешение';

  @override
  String get webcamResolution1080Detail =>
      'Full HD для большого экрана; больше трафика.';

  @override
  String get webcamResolution720Detail => 'HD, в самый раз для видеозвонков.';

  @override
  String get webcamResolutionOnly720 => 'Эта камера передаёт 720p.';

  @override
  String get webcamQuality => 'Качество';

  @override
  String webcamQualitySaverDetail(String mbps) {
    return '$mbps Mbps, для загруженного Wi-Fi.';
  }

  @override
  String webcamQualityHighDetail(String mbps) {
    return '$mbps Mbps, максимум деталей.';
  }

  @override
  String webcamQualityStandardDetail(String mbps) {
    return '$mbps Mbps, чётко для видеозвонков.';
  }

  @override
  String get webcamQualitySaver => 'Экономное';

  @override
  String get webcamQualityStandard => 'Стандартное';

  @override
  String get webcamQualityHigh => 'Высокое';

  @override
  String get webcamStabilization => 'Стабилизация';

  @override
  String get webcamStabilizationDetail => 'Сглаживает дрожание рук.';

  @override
  String get webcamMirror => 'Зеркальный предпросмотр';

  @override
  String get webcamMirrorDetail =>
      'Только на этом телефоне; компьютер получает незеркальное изображение.';

  @override
  String get webcamFormat => 'Формат';

  @override
  String webcamFormatValue(String width, String height, String fps) {
    return '$width×$height · $fps fps · H.264';
  }

  @override
  String get webcamReset => 'Сбросить';

  @override
  String webcamResetSetting(String setting) {
    return 'Сбросить: $setting';
  }

  @override
  String webcamZoomTo(String zoom) {
    return 'Масштаб $zoom';
  }

  @override
  String sharingScreenRequestTitle(String name) {
    return '$name хочет видеть ваш экран';
  }

  @override
  String sharingScreenRequestDetail(String name) {
    return 'Всё, что на экране этого телефона, будет видно на $name, пока вы не остановите. Далее Android попросит подтвердить.';
  }

  @override
  String sharingControlRequestTitle(String name) {
    return '$name хочет управлять вашим экраном';
  }

  @override
  String sharingControlRequestDetail(String name) {
    return '$name видит экран этого телефона и может нажимать, проводить и печатать на нём, пока вы не остановите. Далее Android попросит подтвердить.';
  }

  @override
  String sharingCameraRequestTitle(String name) {
    return '$name хочет использовать вашу камеру';
  }

  @override
  String sharingCameraRequestDetail(String name) {
    return '$name получает камеру этого телефона как веб-камеру, пока вы не остановите. Масштаб, фокус, свет, объективы и поворот — в Linksy, пока она работает.';
  }

  @override
  String sharingInputRequestTitle(String name) {
    return '$name хочет использовать этот телефон как тачпад';
  }

  @override
  String get sharingInputRequestDetail =>
      'Странно: компьютеры такое не запрашивают. Не разрешайте.';

  @override
  String sharingMicrophoneRequestTitle(String name) {
    return '$name хочет использовать ваш микрофон';
  }

  @override
  String sharingMicrophoneRequestDetail(String name) {
    return '$name слышит микрофон этого телефона, пока вы не остановите, — как микрофон для любых его приложений. Далее Android попросит подтвердить.';
  }

  @override
  String sharingDisplayRequestTitle(String name) {
    return '$name хочет использовать этот экран как второй дисплей';
  }

  @override
  String sharingDisplayRequestDetail(String name) {
    return 'Этот телефон показывает экран $name во весь экран. Касайтесь, чтобы щёлкать и перетаскивать; прокручивайте двумя пальцами. Вернитесь назад, чтобы остановить.';
  }

  @override
  String get sharingAllow => 'Разрешить';

  @override
  String get sharingDontAllow => 'Не разрешать';

  @override
  String get sharingProtectionHint =>
      'Верхняя панель или уведомления на компьютере чёрные? Их скрывает защита Android при показе экрана. Включите «Отключить защиту при демонстрации экрана» в параметрах разработчика и начните показ снова.';

  @override
  String get sharingGotIt => 'Понятно';

  @override
  String get sharingDeveloperOptions => 'Для разработчиков';

  @override
  String sharingControlling(String name) {
    return '$name управляет вашим экраном';
  }

  @override
  String sharingUsingCamera(String name) {
    return '$name использует вашу камеру';
  }

  @override
  String sharingUsingMicrophone(String name) {
    return '$name использует ваш микрофон';
  }

  @override
  String sharingScreenWith(String name) {
    return 'Ваш экран виден на $name';
  }

  @override
  String get sharingTapForCameraControls => 'Нажмите для настроек камеры';

  @override
  String get sharingSwitchCamera => 'Сменить камеру';

  @override
  String get sharingStopSharing => 'Прекратить показ';

  @override
  String get sharingStop => 'Стоп';

  @override
  String get sharingCameraControls => 'Настройки камеры';

  @override
  String displaySecondHint(String name) {
    return 'Второй экран $name · вернитесь назад, чтобы остановить';
  }

  @override
  String displayControlHint(String name) {
    return 'Экран $name · касание — щелчок · вернитесь назад, чтобы остановить';
  }

  @override
  String displayWatchHint(String name) {
    return 'Экран $name · вернитесь назад, чтобы остановить';
  }

  @override
  String get displayChooseScreen => 'Выбрать экран';

  @override
  String displayChooseOn(String name) {
    return 'Выберите экран на $name…';
  }

  @override
  String terminalTabClosed(String title) {
    return '«$title» закрыт';
  }

  @override
  String terminalTabEnded(String title, String name) {
    return '«$title» завершён на $name';
  }

  @override
  String get terminalCloseTitle => 'Закрыть этот терминал?';

  @override
  String terminalCloseDetail(String name) {
    return 'Оболочка на $name завершится вместе со всем, что в ней ещё работает. Чтобы вернуться к ней позже, оставьте её работать.';
  }

  @override
  String get terminalKeepRunning => 'Оставить работать';

  @override
  String get terminalClose => 'Закрыть';

  @override
  String get terminalTheComputer => 'компьютер';

  @override
  String get terminalDetached => 'Отключён';

  @override
  String terminalDetachedDetail(String name) {
    return 'Всё ещё работает на $name. Подключитесь снова, чтобы увидеть его; код будет запрошен заново.';
  }

  @override
  String get terminalReattach => 'Подключиться';

  @override
  String terminalOn(String name) {
    return 'Терминал на $name';
  }

  @override
  String terminalDetachedOn(String name) {
    return 'Отключён · работает на $name';
  }

  @override
  String terminalOpeningOn(String name) {
    return 'Открывается на $name…';
  }

  @override
  String get terminalWaitingForCode => 'Ожидание кода';

  @override
  String get terminalEnded => 'Завершён';

  @override
  String get terminalBack => 'Назад';

  @override
  String get terminalTitle => 'Терминал';

  @override
  String get terminalMenu => 'Меню терминала';

  @override
  String get terminalDetachMenu => 'Оставить работать (отключиться)';

  @override
  String terminalCloseTab(String title) {
    return 'Закрыть $title';
  }

  @override
  String get terminalNew => 'Новый терминал';

  @override
  String terminalShellOn(String name) {
    return 'Оболочка на $name';
  }

  @override
  String get terminalShellDetail =>
      'Работает от вашего имени на компьютере, в домашней папке. При каждом открытии запрашивает код терминала, заданный там.';

  @override
  String get terminalStillRunning => 'ЕЩЁ РАБОТАЮТ';

  @override
  String terminalReattachTab(String title) {
    return 'Подключиться к $title';
  }

  @override
  String terminalStarted(String time) {
    return 'Запущен в $time';
  }

  @override
  String get terminalKeyLeft => 'Влево';

  @override
  String get terminalKeyUp => 'Вверх';

  @override
  String get terminalKeyDown => 'Вниз';

  @override
  String get terminalKeyRight => 'Вправо';

  @override
  String get terminalCodeTitle => 'Код терминала';

  @override
  String terminalCodeDetail(String name) {
    return 'Код, заданный на $name в разделе Настройки › Терминал. Linksy его не хранит.';
  }

  @override
  String get terminalCodePassphrase => 'Парольная фраза';

  @override
  String get terminalCodeDigitsHint => '6 цифр или больше';

  @override
  String get terminalCodeUseDigits => 'Цифры';

  @override
  String get terminalCodeUseLetters => 'Буквы';

  @override
  String get terminalOpening => 'Открывается…';

  @override
  String get terminalOpen => 'Открыть терминал';

  @override
  String get settingsAppearance => 'Оформление';

  @override
  String get settingsThemeSystem => 'Как в системе';

  @override
  String get settingsThemeLight => 'Светлое';

  @override
  String get settingsThemeDark => 'Тёмное';

  @override
  String usbConnectedTo(String name) {
    return 'Подключено к $name по USB-кабелю';
  }

  @override
  String get usbConnecting => 'Подключение по USB-кабелю…';

  @override
  String get usbPairTitle => 'К кабелю подключён компьютер';

  @override
  String get usbPairBody =>
      'Он ещё не связан с этим телефоном. Связать по кабелю? На обоих экранах появится код для сравнения.';

  @override
  String get usbPairAction => 'Связать';

  @override
  String get sendPhotos => 'Фото и видео';

  @override
  String get sendPhotosCaption => 'Из галереи, сразу несколько';

  @override
  String get sendFiles => 'Файлы';

  @override
  String get sendFilesCaption => 'Документы и всё остальное';

  @override
  String activityPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фото',
      many: '$count фото',
      few: '$count фото',
      one: '$count фото',
    );
    return '$_temp0';
  }

  @override
  String activityVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count видео',
      many: '$count видео',
      few: '$count видео',
      one: '$count видео',
    );
    return '$_temp0';
  }

  @override
  String activityPhotosVideos(int count) {
    return 'Фото и видео: $count';
  }

  @override
  String get transfersTitle => 'Передачи';

  @override
  String get transfersWaiting => 'Ожидание';

  @override
  String transfersFilesDone(int done, int total) {
    return '$done из $total файлов';
  }

  @override
  String transfersTo(String name) {
    return 'На $name';
  }

  @override
  String transfersFrom(String name) {
    return 'С $name';
  }

  @override
  String get transfersAllDone => 'Всё готово';

  @override
  String transfersBubble(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла в пути',
      many: '$count файлов в пути',
      few: '$count файла в пути',
      one: '$count файл в пути',
    );
    return '$_temp0';
  }

  @override
  String get newsTitle => 'Что нового';

  @override
  String newsHeading(String version) {
    return 'Что нового в Linksy $version';
  }

  @override
  String newsAllChanges(String version) {
    return 'Все изменения в $version';
  }

  @override
  String get newsContinue => 'Продолжить';

  @override
  String get newsStar => 'Поставить Linksy звезду на GitHub';

  @override
  String get newsStarCaption =>
      'Linksy — свободная программа с открытым кодом. Звезда на GitHub помогает другим её найти.';

  @override
  String get news024PrivateTitle => 'Незаметен в любой сети';

  @override
  String get news024PrivateBody =>
      'В Wi-Fi кафе или офиса посторонние больше не видят имя этого телефона. Ваши компьютеры по-прежнему его находят, а «Добавить устройство» показывает его новому.';

  @override
  String get news024UpdateTitle => 'Обновление одним касанием';

  @override
  String get news024UpdateBody =>
      'Когда выходит новая версия, «Обновить сейчас» скачивает и проверяет её, а Android устанавливает.';

  @override
  String get news024NewsTitle => 'Новое — прямо здесь';

  @override
  String get news024NewsBody =>
      'Каждое обновление теперь показывает, что изменилось, при первом запуске. Это есть и в настройках.';

  @override
  String updateAvailable(String version) {
    return 'Доступен Linksy $version';
  }

  @override
  String updateBody(String current) {
    return 'Сейчас установлена $current. Linksy скачивает обновление и проверяет его, затем Android просит установить.';
  }

  @override
  String get updateNow => 'Обновить сейчас';

  @override
  String get updateLater => 'Позже';

  @override
  String updateWhatChanged(String version) {
    return 'Что нового в $version';
  }

  @override
  String get updateToInstall => 'Будет установлено';

  @override
  String updateDownloading(String percent) {
    return 'Загрузка, $percent%';
  }

  @override
  String get updateInstalling => 'Android устанавливает…';

  @override
  String updateNewest(String version) {
    return 'Linksy $version — последняя версия.';
  }

  @override
  String get updateCheck => 'Проверить обновления';

  @override
  String get updateFailedNetwork =>
      'Загрузка не завершилась. Проверьте подключение и попробуйте снова.';

  @override
  String get updateFailedCheck =>
      'Файл не совпадает с контрольной суммой выпуска, поэтому он не установлен.';

  @override
  String get updateAllow =>
      'Разрешите Linksy устанавливать приложения, затем снова нажмите «Обновить сейчас».';

  @override
  String updateFailedInstall(String message) {
    return 'Android не установил обновление: $message';
  }

  @override
  String get settingsMediaNotice => 'Музыка в уведомлениях';

  @override
  String get settingsMediaNoticeCaption =>
      'То, что играет на ваших компьютерах, появляется в уведомлениях телефона, с кнопками.';

  @override
  String get settingsReverseScroll => 'Обратная прокрутка';

  @override
  String get settingsReverseScrollCaption =>
      'Прокрутка двумя пальцами в другую сторону — на тачпаде и на экране компьютера.';

  @override
  String get remoteNumbers => 'Цифры';

  @override
  String get remoteBackspace => 'Удалить';

  @override
  String get remoteEnter => 'Ввод';

  @override
  String get deviceBack10 => 'Назад на 10 секунд';

  @override
  String get deviceForward10 => 'Вперёд на 10 секунд';

  @override
  String get news025MediaTitle => 'Музыка компьютера в уведомлениях';

  @override
  String get news025MediaBody =>
      'То, что он играет, видно в уведомлениях: воспроизведение, переключение, 10 секунд назад или вперёд и полоса перемотки. И на его странице.';

  @override
  String get news025NumbersTitle => 'Цифры на пульте для презентаций';

  @override
  String get news025NumbersBody =>
      'Введите номер слайда и нажмите Ввод, чтобы перейти к нему. Клавиатура там тоже работает.';

  @override
  String get news025RemoteTitle => 'Надёжнее пульт';

  @override
  String get news025RemoteBody =>
      'Заглавные буквы больше не оставляют Shift зажатым на компьютере, а прокрутку двумя пальцами можно развернуть (Настройки).';

  @override
  String get deviceMute => 'Без звука';

  @override
  String get deviceUnmute => 'Включить звук';

  @override
  String deviceVolume(String percent) {
    return 'Громкость $percent %';
  }

  @override
  String get news026VolumeTitle => 'Громкость компьютера';

  @override
  String get news026VolumeBody =>
      'Меняйте её на странице компьютера или кнопками громкости этого телефона, пока страница открыта.';

  @override
  String get transfersNone => 'Сейчас ничего не передаётся';

  @override
  String get transfersNoneBody =>
      'Здесь появятся файлы, которые вы отправляете или получаете, с их скоростью.';

  @override
  String get transfersRecent => 'Недавние';

  @override
  String transfersFastMovie(int seconds) {
    return 'Фильм на 1 ГБ каждые $seconds с';
  }

  @override
  String transfersFastPhotos(int count) {
    return 'Около $count фото в секунду';
  }

  @override
  String transfersFastSongs(int count) {
    return '$count песен в секунду';
  }

  @override
  String get news026TransfersTitle => 'Передачи всегда под рукой';

  @override
  String get news026TransfersBody =>
      'Кнопка слева внизу в любой момент открывает передачи: файлы бегут с реальной скоростью, видно продвижение каждого и что недавно пришло и ушло.';

  @override
  String get islandSeeMore => 'Показать ещё';

  @override
  String get transfersRouteDirect => 'Wi-Fi Direct';

  @override
  String get transfersRouteDirectSetup => 'Подключение Wi-Fi Direct';

  @override
  String transfersDirectFinding(String name) {
    return 'Поиск $name';
  }

  @override
  String get transfersDirectConnecting => 'Подключение';

  @override
  String get transfersDirectLinking => 'Связывание';

  @override
  String get news028DirectTitle => 'Wi-Fi Direct для больших файлов';

  @override
  String get news028DirectBody =>
      'Файлы от 256 МБ идут прямо на компьютер по отдельному Wi-Fi-соединению, гораздо быстрее, чем через роутер. Нужен Linksy 0.9.9 на компьютере.';

  @override
  String get news028BackgroundTitle => 'Большие файлы — в фоне';

  @override
  String get news028BackgroundBody =>
      'Длинные видео начинают отправляться сразу, а передача продолжается при выключенном экране, с прогрессом в панели уведомлений.';

  @override
  String get settingsDirect => 'Wi-Fi Direct для больших файлов';

  @override
  String get settingsDirectCaption =>
      'Быстрее, напрямую на другое устройство. Выкл.: всегда через ваш Wi-Fi.';

  @override
  String get settingsLogs => 'Журнал';

  @override
  String get settingsLogsCaption =>
      'Что происходило недавно, для отчёта об ошибке';

  @override
  String get logsPrivacy =>
      'Журнал хранится только на этом телефоне и никуда не отправляется: скопируйте его сами, когда сообщаете о проблеме.';

  @override
  String get logsThisPhone => 'Этот телефон';

  @override
  String get logsEvents => 'Что происходило';

  @override
  String get logsCopy => 'Копировать';

  @override
  String get logsCopied => 'Скопировано';

  @override
  String get logsEmpty =>
      'Пока пусто. Здесь появятся подключения, передачи и шаги Wi-Fi Direct.';

  @override
  String get news029PhonesTitle => 'Wi-Fi Direct между телефонами';

  @override
  String get news029PhonesBody =>
      'Большие файлы между двумя телефонами теперь идут напрямую, без роутера. На обоих нужен Linksy 0.2.9. Это можно выключить в настройках.';

  @override
  String get news029LogsTitle => 'Журнал';

  @override
  String get news029LogsBody =>
      'Настройки › Журнал показывает этот телефон и что происходило недавно, чтобы скопировать в отчёт об ошибке. Журнал хранится только на этом телефоне.';

  @override
  String pairingUpdateOlder(String name) {
    return 'Обновите Linksy на $name, и сопряжение станет ещё безопаснее.';
  }

  @override
  String get settingsPhoneNotifications =>
      'Показывать уведомления этого телефона';

  @override
  String get settingsPhoneNotificationsCaption =>
      'На ваших компьютерах, с ответом на сообщения.';

  @override
  String get settingsPhoneNotificationsAllow =>
      'Android ещё не разрешил это. Нажмите, чтобы разрешить доступ к уведомлениям.';

  @override
  String get noticeAccessTitle => 'Разрешите доступ к уведомлениям';

  @override
  String get noticeAccessGreyed =>
      'Android делает этот переключатель серым для приложений, установленных из интернета. Чтобы разрешить:';

  @override
  String get noticeAccessStepInfo => 'Откройте «О приложении» для Linksy.';

  @override
  String get noticeAccessStepRestricted =>
      'Нажмите ⋮ вверху справа, затем «Разрешить настройки с ограниченным доступом».';

  @override
  String get noticeAccessStepAgain =>
      'Снова откройте «Доступ к уведомлениям» и включите Linksy.';

  @override
  String get noticeAccessPlain =>
      'Включите Linksy в разделе «Доступ к уведомлениям» Android и вернитесь.';

  @override
  String get commonOpenAppInfo => 'Открыть «О приложении»';

  @override
  String get batteryGuide => 'Чтобы Linksy не закрывался';

  @override
  String batteryGuideCaption(String maker) {
    return 'Что изменить на этом телефоне $maker';
  }

  @override
  String batteryIntro(String maker) {
    return 'Чтобы экономить батарею, некоторые телефоны закрывают приложения в фоне, и Linksy пропускает файлы и уведомления. На этом телефоне $maker:';
  }

  @override
  String get batteryAutostart => 'О приложении › Автозапуск: вкл.';

  @override
  String get batteryXiaomiSaver =>
      'О приложении › Контроль активности: Нет ограничений.';

  @override
  String get batteryLockRecents =>
      'В недавних приложениях удерживайте Linksy и нажмите на замок, чтобы он не закрывался при очистке.';

  @override
  String get batterySamsungUnrestricted =>
      'О приложении › Батарея: Не ограничено.';

  @override
  String get batterySamsungSleeping =>
      'Настройки › Батарея › Ограничения фонового использования: уберите Linksy из спящих и глубоко спящих приложений.';

  @override
  String get batteryOppoBackground =>
      'О приложении › Использование батареи: разрешите работу в фоне, на переднем плане и автозапуск.';

  @override
  String get batteryVivoBackground =>
      'Настройки › Батарея › Энергопотребление в фоне: разрешите Linksy.';

  @override
  String get batteryHuaweiLaunch =>
      'Настройки › Батарея › Запуск приложений › Linksy: управлять вручную, включив автозапуск, косвенный запуск и работу в фоне.';

  @override
  String get batteryUnrestricted =>
      'О приложении › Расход заряда батареи: Без ограничений.';

  @override
  String get batteryKeepRunning =>
      'В Linksy: Настройки › Подключение › Работать в фоне.';

  @override
  String get batteryNames =>
      'Названия немного отличаются в разных версиях Android.';

  @override
  String get updatePlayProtect =>
      'Linksy может показывать ваши уведомления на компьютерах, поэтому Play Защита может остановить установку. Тогда:';

  @override
  String get updateProtectStep1 => 'Play Маркет › ваше фото › Play Защита › ⚙.';

  @override
  String get updateProtectStep2 =>
      'Отключите «Проверять приложения с помощью Play Защиты».';

  @override
  String get updateProtectStep3 =>
      'Снова нажмите «Обновить сейчас», а потом включите проверку.';

  @override
  String get news032NotificationsTitle => 'Ваши уведомления на компьютере';

  @override
  String get news032NotificationsBody =>
      'Сообщения и другие уведомления появляются на сопряжённых компьютерах, с ответом. Включите в Настройки › С вашими компьютерами. Если Android делает переключатель серым: О приложении › ⋮ › Разрешить настройки с ограниченным доступом.';

  @override
  String get news032BatteryTitle => 'Чтобы Linksy не закрывался';

  @override
  String get news032BatteryBody =>
      'Настройки › Подключение › Чтобы Linksy не закрывался: что изменить на телефоне вашей марки, чтобы Linksy работал в фоне.';

  @override
  String get settingsReduceMotion => 'Уменьшить движение';

  @override
  String get settingsReduceMotionCaption =>
      'Экраны появляются плавно, а не выезжают, а кнопки тускнеют, а не сжимаются.';

  @override
  String get deviceDeck => 'Пульт';

  @override
  String deviceDeckCaption(String name) {
    return 'Ваши кнопки для $name';
  }

  @override
  String get deckEdit => 'Изменить';

  @override
  String get deckDone => 'Готово';

  @override
  String deckAsking(String name) {
    return 'Спрашиваем у $name, что может пульт…';
  }

  @override
  String deckAway(String name) {
    return '$name не подключён. Пульт заработает, как только подключится.';
  }

  @override
  String deckNothingOffered(String name) {
    return '$name пока ничего не разрешает пульту. Включите действия в Linksy на компьютере.';
  }

  @override
  String get deckEmptyPage =>
      'Здесь пока пусто. Нажмите «Изменить», затем «Добавить».';

  @override
  String get deckAdd => 'Добавить';

  @override
  String get deckAddTitle => 'Добавить на пульт';

  @override
  String get deckUnavailable => 'Недоступно';

  @override
  String get deckGroupMedia => 'Медиа';

  @override
  String get deckGroupSound => 'Звук';

  @override
  String get deckGroupSystem => 'Система';

  @override
  String get deckGroupCommands => 'Команды';

  @override
  String get deckKindButton => 'Кнопка';

  @override
  String get deckKindToggle => 'Вкл. или выкл.';

  @override
  String get deckKindSlider => 'Ползунок';

  @override
  String get deckSize => 'Размер';

  @override
  String get deckSizeSmall => 'Маленькая';

  @override
  String get deckSizeWide => 'Широкая';

  @override
  String get deckSizeTall => 'Высокая';

  @override
  String get deckSizeBig => 'Большая';

  @override
  String get deckSizeRow => 'Вся строка';

  @override
  String get deckColor => 'Цвет';

  @override
  String get deckIcon => 'Значок';

  @override
  String get deckRemove => 'Убрать с пульта';

  @override
  String get deckNewPage => 'Новая страница';

  @override
  String get deckRemovePage => 'Удалить эту страницу';

  @override
  String get deckMoveHint =>
      'Удерживайте кнопку и перетащите, чтобы переместить.';

  @override
  String get settingsGallery => 'Фото на ваших компьютерах';

  @override
  String get settingsGalleryCaption =>
      'Ваши компьютеры могут просматривать фото и видео этого телефона и сохранять выбранные.';

  @override
  String get settingsGalleryDenied =>
      'Разрешите Linksy видеть ваши фото в настройках Android.';

  @override
  String get deckGroupNetwork => 'Сеть';

  @override
  String get deckGroupPower => 'Питание';

  @override
  String get deckThemeTitle => 'Тема';

  @override
  String deckThemeAsMade(String name) {
    return 'Как на $name';
  }

  @override
  String get deckThemesShared => 'И на компьютере';

  @override
  String get deckThemesPhone => 'Только на этом телефоне';

  @override
  String get deckThemeStock => 'Стандартная';

  @override
  String get deckThemeDots => 'Точечная матрица';

  @override
  String get deckThemeEink => 'E-Ink';

  @override
  String get deckThemeTerm => 'Терминал';

  @override
  String get deckThemePixel => 'Пиксели';

  @override
  String get deckThemeSignal => 'Signal';

  @override
  String get deckThemeGlass => 'Стекло';

  @override
  String get deckThemeMidnight => 'Полночь';

  @override
  String deckNotAvailable(String name) {
    return 'Недоступно на $name';
  }

  @override
  String get deckAwayShort => 'Не подключён';

  @override
  String deckAwayNote(String name) {
    return '$name не подключён. Кнопки заработают, как только он подключится.';
  }

  @override
  String get deckNothingPlaying => 'Ничего не играет';

  @override
  String get deckPickPlayer => 'Каким плеером управлять';

  @override
  String get deckDisplay => 'Отображение';

  @override
  String get deckFullScreen => 'Во весь экран';

  @override
  String get deckFullScreenCaption =>
      'Скрывает строку состояния и панель навигации. Проведите от края, чтобы их увидеть.';

  @override
  String get deckSwipeForMenu => 'Проведите сверху вниз, чтобы открыть меню';

  @override
  String get deckFromPhone => 'С этого телефона';

  @override
  String get deckShortcut => 'Сочетание клавиш';

  @override
  String get deckTypeText => 'Ввести текст';

  @override
  String get deckOpenLink => 'Открыть ссылку';

  @override
  String get deckKeys => 'Клавиши';

  @override
  String get deckKeyHint => 'Клавиша: T, F5, Tab, Left…';

  @override
  String get deckTextHint => 'Что ввести на компьютере';

  @override
  String get deckLinkHint => 'Адрес, например example.com';

  @override
  String get deckSetUpFirst => 'Сначала настройте: удерживайте, чтобы изменить';

  @override
  String get deckShow => 'Показывать';

  @override
  String get deckShowBoth => 'Значок и название';

  @override
  String get deckShowIcon => 'Значок';

  @override
  String get deckShowName => 'Название';

  @override
  String get deckLookSize => 'Размер содержимого';

  @override
  String get deckSmall => 'Мелкий';

  @override
  String get deckMedium => 'Средний';

  @override
  String get deckLarge => 'Крупный';

  @override
  String get deckRealCovers => 'Обложки как есть';

  @override
  String get deckRealCoversCaption => 'Без точек и пикселей темы';

  @override
  String deckNoLayouts(String name) {
    return 'У $name пока нет пульта для этого телефона. Создайте его в Linksy на компьютере.';
  }

  @override
  String get news034TurnOnBody =>
      'Включите их с карточки на главном экране, и «Входящие» и «Галерея» на компьютере заполнятся сами.';

  @override
  String get news034SaveTitle => 'Выбирайте, куда сохранять файлы';

  @override
  String get news034SaveBody =>
      'Настройки › Файлы › Куда сохранять: нажмите, чтобы выбрать другую папку для полученных файлов.';

  @override
  String get news033DeckTitle => 'Пульт: кнопки для компьютера';

  @override
  String get news033DeckBody =>
      'Воспроизведение, громкость, без звука, Wi-Fi и ваши команды, расставленные в Linksy на компьютере, под рукой здесь: его страница › Управлять › Пульт. Удерживайте название пульта, чтобы сменить его вид. Нужен новейший Linksy на компьютере.';

  @override
  String get news033PhotosTitle => 'Ваши фото на компьютере';

  @override
  String get news033PhotosBody =>
      'Галерея компьютера листает фото и видео этого телефона постранично и сохраняет выбранные. Настройки › Файлы › Фото на ваших компьютерах.';

  @override
  String get news033MessagesTitle => 'Прежние сообщения';

  @override
  String get news033MessagesBody =>
      'На компьютере переписка показывает и прежние сообщения, а «Ответить» работает ещё сутки после того, как уведомление исчезло.';

  @override
  String get onboardingMessages => 'Сообщения на ваших компьютерах';

  @override
  String get onboardingMessagesDetail =>
      'Читайте сообщения и уведомления и отвечайте на них во «Входящих» на компьютере.';

  @override
  String get onboardingGalleryDetail =>
      'Просматривайте фото и видео с этого телефона в «Галерее» на компьютере. Когда Android спросит, выберите «Разрешить все».';

  @override
  String get homeTurnOnTitle => 'Ваши сообщения и фото на компьютерах';

  @override
  String get homeTurnOnBody =>
      'Они будут во «Входящих» и «Галерее» на компьютере.';

  @override
  String get homeTurnOnMessages => 'Включить сообщения';

  @override
  String get homeTurnOnPhotos => 'Включить фото';

  @override
  String turnOnAskMessages(String name) {
    return '$name просит показывать сообщения этого телефона';
  }

  @override
  String turnOnAskPhotos(String name) {
    return '$name просит показывать фото этого телефона';
  }

  @override
  String get turnOnNow => 'Включить';

  @override
  String get settingsDemoAsk => 'Компьютер попросит об этом через 4 секунды';

  @override
  String get noticeAccessStepSwitch =>
      'Откройте «Доступ к уведомлениям» и включите Linksy. Если переключатель серый, всё равно нажмите на него: Android откажет, и только после этого станет возможен следующий шаг.';

  @override
  String get noticeAccessOpen => 'Открыть «Доступ к уведомлениям»';

  @override
  String get phoneClipboard => 'Отправить буфер обмена';

  @override
  String phoneClipboardCaption(String name) {
    return 'Скопированное здесь попадёт на $name';
  }

  @override
  String get phoneNoteHint => 'Заметка или ссылка';

  @override
  String get phoneSend => 'Отправить';

  @override
  String phoneFind(String name) {
    return 'Найти $name';
  }

  @override
  String get phoneFindCaption => 'Громко звонит, даже в беззвучном режиме';

  @override
  String get phoneWhere => 'Где он?';

  @override
  String get phoneWhereCaption => 'Запрашивает местоположение один раз';

  @override
  String phoneWhereRefused(String name, String reason) {
    return '$name не сообщил, где он: $reason';
  }

  @override
  String get phoneFromThis => 'С этого телефона';

  @override
  String get phonePhotos => 'Фото и видео';

  @override
  String get phonePhotosCaption => 'По дням или альбомам';

  @override
  String get phoneAllowPhotos => 'Разрешить фото';

  @override
  String get phoneAllowPhotosCaption =>
      'Это нужно Linksy, чтобы показать здесь ваши фото. Ничего не уйдёт, пока вы не отправите.';

  @override
  String get phoneFiles => 'Файлы и папки';

  @override
  String get phoneFilesCaption => 'Через выбор файлов Android';

  @override
  String get phoneChooseFiles => 'Выбрать файлы';

  @override
  String get phoneChooseFolder => 'Выбрать папку';

  @override
  String get phoneApps => 'Приложения';

  @override
  String get phoneAppsCaption => 'Отправить или обновить приложение';

  @override
  String get phoneAppsNote =>
      'Данные и входы приложения не переносятся. Приложения, проверяющие лицензию или аккаунт, могут не запуститься.';

  @override
  String get phoneAppsSearch => 'Поиск приложений';

  @override
  String get phoneSortName => 'Имя';

  @override
  String get phoneSortSize => 'Размер';

  @override
  String phoneAppNotThere(String name) {
    return 'Нет на $name';
  }

  @override
  String get phoneAppUpdate => 'Обновить (там старее)';

  @override
  String get phoneAppSame => 'Уже там';

  @override
  String get phoneAppNewer => 'Там новее';

  @override
  String phoneAppOtherSigner(String name) {
    return 'На $name оно от другого разработчика. Android не может его обновить, только заменить, а это удалит его данные.';
  }

  @override
  String get phoneAllAlbums => 'Все';

  @override
  String get phoneNoPhotos => 'Здесь пока нет фото';

  @override
  String get phoneNoApps => 'Нет приложений для отправки';

  @override
  String phoneSelected(int count, String size) {
    return 'Выбрано: $count · $size';
  }

  @override
  String phoneSendTo(String name) {
    return 'Отправить на $name';
  }

  @override
  String get phoneClear => 'Очистить';

  @override
  String get routeDirect => 'Прямая связь';

  @override
  String get routeLan => 'Та же сеть';

  @override
  String get routeAway => 'Через интернет · расходует мобильные данные';

  @override
  String get routeUsb => 'Кабель';

  @override
  String routeAbout(String time) {
    return 'около $time';
  }

  @override
  String get routeSettingUp => 'Настройка прямой связи…';

  @override
  String routeNotDirect(String reason) {
    return 'Прямая связь не удалась: $reason. Отправка через сеть.';
  }

  @override
  String warnNoRoom(String name, String free, String size) {
    return 'На $name свободно $free, а это $size';
  }

  @override
  String warnWillAsk(String name) {
    return '$name спросит, прежде чем принять';
  }

  @override
  String warnCantInstall(String name) {
    return '$name должен сначала разрешить установку из Linksy';
  }

  @override
  String warnCantInstallHow(String name) {
    return 'На $name: Настройки Android › Приложения › Специальный доступ › Установка неизвестных приложений › Linksy.';
  }

  @override
  String get mobileDataTitle => 'Отправить через интернет?';

  @override
  String mobileDataAsk(String size) {
    return 'Отправка пойдёт через интернет и израсходует около $size мобильных данных.';
  }

  @override
  String phoneInstallAsk(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Установить приложения ($count) с $name?',
      one: 'Установить приложение с $name?',
    );
    return '$_temp0';
  }

  @override
  String get phoneAppNew => 'Новое';

  @override
  String get phoneAppUpdateShort => 'Обновление';

  @override
  String get phoneInstall => 'Установить';

  @override
  String get phoneInstallAllowBody =>
      'Android один раз спросит разрешение, чтобы Linksy мог устанавливать приложения. Включите «Разрешить из этого источника» и вернитесь.';

  @override
  String get phoneInstallAllow => 'Разрешить установку';

  @override
  String phoneInstalled(String app) {
    return '$app установлено';
  }

  @override
  String phoneInstallCancelled(String app) {
    return '$app не установлено';
  }

  @override
  String phoneInstallMismatch(String app, String name) {
    return '$app не соответствует описанию от $name, поэтому не установлено.';
  }

  @override
  String phoneInstallOtherSigner(String app) {
    return '$app на этом телефоне от другого разработчика. Android не может его обновить.';
  }

  @override
  String phoneInstallFailed(String app, String reason) {
    return '$app не установлено: $reason';
  }

  @override
  String get news035PhonesTitle => 'Два телефона, без компьютера';

  @override
  String get news035PhonesBody =>
      'Откройте сопряжённый телефон: отправьте скопированное, заметку или ссылку, заставьте его зазвонить или выберите фото и файлы по дням.';

  @override
  String get news035AppsTitle => 'Отправляйте приложения на другой телефон';

  @override
  String get news035AppsBody =>
      'Linksy покажет, чего там нет или что устарело, а Android спросит перед установкой. Данные и входы не переносятся.';

  @override
  String get phoneNote => 'Заметка';

  @override
  String get phoneWhereShort => 'Где';

  @override
  String get phoneShelfPhotos => 'Фото';

  @override
  String get phoneSeeAll => 'Показать все';

  @override
  String get phoneSelectDay => 'Выбрать день';

  @override
  String get phoneHistory => 'История';

  @override
  String get deviceSnap => 'Снимок';

  @override
  String snapSent(String name) {
    return 'Снимок отправлен на $name';
  }

  @override
  String copySent(String name) {
    return 'Скопировано на $name';
  }

  @override
  String get usbConnectCable => 'Подключить по USB-кабелю';

  @override
  String get settingsSendCopied => 'Отправлять скопированное';

  @override
  String get settingsSendCopiedCaption =>
      'Каждый раз, когда вы возвращаетесь в Linksy, скопированное уходит на подключённые компьютеры. Пароли тоже, поэтому при сомнениях оставьте выключенным.';

  @override
  String get doctorTitle => 'Почему не виден компьютер?';

  @override
  String get doctorCaption => 'Находит причину и подсказывает, что делать';

  @override
  String get doctorAllGood => 'На этом телефоне всё в порядке';

  @override
  String get doctorAllGoodDetail =>
      'Если компьютер всё равно не виден, возможно, мешает его брандмауэр или на нём не запущен Linksy.';

  @override
  String get doctorWifi => 'Wi-Fi не подключён';

  @override
  String get doctorWifiDetail => 'Подключитесь к той же сети, что и компьютер.';

  @override
  String get doctorHeard => 'В этой сети не слышно устройств';

  @override
  String get doctorHeardDetail =>
      'Компьютер может спать или быть в другой сети, либо этот роутер разделяет устройства, как гостевые сети.';

  @override
  String get doctorVpn => 'Включён VPN';

  @override
  String get doctorVpnDetail =>
      'Он может скрывать компьютер от телефона. Выключите его или разрешите локальные сети.';

  @override
  String get doctorBattery => 'Экономия заряда может останавливать Linksy';

  @override
  String doctorBatteryDetail(String maker) {
    return 'Телефоны $maker могут закрывать Linksy в фоне.';
  }

  @override
  String get doctorPowerSave => 'Включена экономия заряда';

  @override
  String get doctorPowerSaveDetail =>
      'Она ограничивает работу Linksy при выключенном экране.';

  @override
  String get doctorDataSaver => 'Включена экономия трафика';

  @override
  String get doctorDataSaverDetail =>
      'Она может мешать Linksy подключаться в фоне.';

  @override
  String get doctorOpenSettings => 'Открыть настройки';

  @override
  String get doctorShowHow => 'Показать как';

  @override
  String get doctorCheckAgain => 'Проверить снова';

  @override
  String get news035DeckTitle => 'Собирайте панель на телефоне';

  @override
  String get news035DeckBody =>
      'Нажмите на карандаш или удерживайте плитку. Перетаскивайте её, меняйте размер, остальные подвинутся. Поверните телефон для горизонтальной панели.';

  @override
  String get news035SnapTitle => 'Снимок на компьютер';

  @override
  String get news035SnapBody =>
      'Сделайте снимок со страницы компьютера или из быстрых настроек, и он сразу окажется там, готовый к вставке.';

  @override
  String get news035CopyTitle => 'Копировать на компьютер';

  @override
  String get news035CopyBody =>
      'Выделите текст в любом приложении и выберите «Копировать на компьютер». А если что-то не подключается, Настройки › Подключение объяснят почему.';

  @override
  String get controlsNoDnd =>
      'Сначала разрешите Linksy доступ к режиму «Не беспокоить» на телефоне';

  @override
  String get controlsNoFlashlight => 'Фонарик сейчас недоступен';

  @override
  String get controlsDenied => 'Android не разрешил это';

  @override
  String get snapNoCamera => 'Linksy нужно разрешение на камеру';

  @override
  String snapAsked(String name) {
    return 'Сделайте снимок для $name';
  }

  @override
  String get settingsComputerNotifications => 'Уведомления компьютера';

  @override
  String get settingsComputerNotificationsCaption =>
      'Показывает их здесь, если включить это и на компьютере для этого телефона';

  @override
  String get settingsDndAccess => 'Доступ к «Не беспокоить»';

  @override
  String get settingsDndAccessCaption =>
      'Позволяет компьютерам менять здесь «Не беспокоить»';

  @override
  String get settingsDndAccessOn => 'Разрешено: компьютеры могут это менять';

  @override
  String get settingsTurnTaps => 'Поворачивать касания в альбомной';

  @override
  String get settingsTurnTapsCaption =>
      'Только если касания с компьютера попадают не туда при горизонтальном телефоне';

  @override
  String get deckDiscardTitle => 'Отменить изменения?';

  @override
  String get deckDiscard => 'Отменить';

  @override
  String get deckKeepEditing => 'Продолжить';

  @override
  String get deckUndo => 'Отменить';

  @override
  String get deckRedo => 'Повторить';

  @override
  String get deckCopy => 'Копия';

  @override
  String get deckPage => 'Страница';

  @override
  String deckPageN(int n) {
    return 'Страница $n';
  }

  @override
  String deckPages(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n страниц',
      many: '$n страниц',
      few: '$n страницы',
      one: '1 страница',
    );
    return '$_temp0';
  }

  @override
  String get deckRemoveShort => 'Убрать';

  @override
  String get deckNoRoom => 'Здесь нет места';

  @override
  String get deckFillForMe => 'Заполнить';

  @override
  String get deckTryIt => 'Попробовать';

  @override
  String get deckLayouts => 'Макеты';

  @override
  String get deckPortrait => 'Портрет';

  @override
  String get deckLandscape => 'Ландшафт';

  @override
  String get deckAddSearch => 'Найти, что он умеет';

  @override
  String get deckLive => 'Живые плитки';

  @override
  String get deckSuggested => 'Предложения';

  @override
  String get deckMusic => 'Музыка';

  @override
  String get deckClock => 'Часы';

  @override
  String get deckName => 'Название';

  @override
  String get deckDoes => 'Что делает';

  @override
  String get deckAccent => 'Акцент';

  @override
  String get deckRename => 'Переименовать';

  @override
  String get deckNewLayout => 'Начать новый из';

  @override
  String get deckBlank => 'Пустой';

  @override
  String get deckPresenter => 'Докладчик';

  @override
  String get deckLandscapeFromPortrait => 'Сделать ландшафт из портрета';

  @override
  String get deckMade => 'Готово, посмотрите в Ландшафте';

  @override
  String deckUseComputers(String name) {
    return 'Использовать с $name';
  }

  @override
  String deckSavedHere(String name) {
    return 'Пока сохранено на этом телефоне. $name хранит свой, пока не сможет принять этот.';
  }

  @override
  String get deckWidth => 'Ширина';

  @override
  String get deckHeight => 'Высота';

  @override
  String get deckStartFromPortrait => 'Начать с портретной панели';

  @override
  String get deckStartEmpty => 'Начать с пустой';

  @override
  String get remoteMiddle => 'Средняя';

  @override
  String get remoteMiddleClick => 'Средний щелчок';

  @override
  String get remoteSendText => 'Написать';

  @override
  String get remoteSendTextCaption =>
      'Пишите здесь с непрерывным вводом, подсказками и исправлениями клавиатуры, затем отправьте туда, где курсор компьютера.';

  @override
  String get remoteSendTextHint => 'Сообщение, поиск, длинная строка…';

  @override
  String get remoteSendTextGo => 'Отправить на компьютер';

  @override
  String get settingsEdgeScroll => 'Полоса прокрутки';

  @override
  String get settingsEdgeScrollCaption =>
      'Один палец вдоль правого края тачпада прокручивает — удобно одной рукой.';

  @override
  String get settingsKeyboardSuggestions => 'Подсказки клавиатуры';

  @override
  String get settingsKeyboardSuggestionsCaption =>
      'Непрерывный ввод и подсказки слов на клавиатуре пульта. Если выключено, каждая клавиша отправляется сразу при нажатии.';

  @override
  String get deckGridTitle => 'Сетка';

  @override
  String deckGridColumns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count столбцов',
      few: '$count столбца',
      one: '$count столбец',
    );
    return '$_temp0';
  }

  @override
  String deckGridRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count строк',
      few: '$count строки',
      one: '$count строка',
    );
    return '$_temp0';
  }

  @override
  String get deckGridBigger => 'Плитки крупнее';

  @override
  String get deckGridSmaller => 'Плитки мельче';

  @override
  String get homeQuickMore => 'Ещё';

  @override
  String get deckGauges => 'Компьютер сейчас';

  @override
  String get deckStatCpu => 'Процессор';

  @override
  String get deckStatRam => 'Память';

  @override
  String get deckStatSwap => 'Подкачка';

  @override
  String get deckStatDisk => 'Диск';

  @override
  String get deckStatBattery => 'Батарея';

  @override
  String get deckStatTemp => 'Температура';

  @override
  String get deckStatDown => 'Загрузка';

  @override
  String get deckStatUp => 'Отдача';

  @override
  String get deckStatUptime => 'Работает';

  @override
  String get deckThemeFluoro => 'Флуоро';

  @override
  String get deckThemePads => 'Пэды';

  @override
  String get deckThemeCrystal => 'Кристалл';

  @override
  String get ctlTextNotAllowed => 'Не отправлено: телефон не разрешил';

  @override
  String smsAskTitle(String name) {
    return '$name хочет отправить SMS';
  }

  @override
  String smsAskTo(String to) {
    return 'Кому: $to';
  }

  @override
  String smsAskAlways(String name) {
    return 'Больше не спрашивать для $name';
  }

  @override
  String get smsAskSend => 'Отправить';

  @override
  String get smsAskDont => 'Не отправлять';

  @override
  String get settingsBluetooth => 'Bluetooth без Wi-Fi';

  @override
  String get settingsBluetoothCaption =>
      'Уведомления, буфер обмена и небольшие файлы. Больше расход заряда.';

  @override
  String get settingsBluetoothOff => 'Включите Bluetooth на этом телефоне.';

  @override
  String get settingsBluetoothDenied =>
      'Разрешите Linksy доступ к «Устройствам поблизости».';

  @override
  String get settingsBluetoothUnpaired =>
      'Сначала создайте пару с компьютером в настройках Bluetooth Android.';

  @override
  String get commonConnectedByBluetooth => 'Подключено по Bluetooth';

  @override
  String get errorNeedsWifi =>
      'Bluetooth слишком медленный для этого. Используйте одну сеть Wi-Fi или USB-кабель.';

  @override
  String get otherBuildMovedTitle => 'В этой версии больше нет уведомлений';

  @override
  String get otherBuildTitle => 'Для этого нужна версия Play Protect';

  @override
  String get otherBuildBody =>
      'В некоторых странах Google Play Protect блокирует установку приложений, которые могут читать уведомления или SMS, поэтому эта версия Linksy больше этого не делает. Версия Play Protect умеет и то и другое. Она устанавливается поверх этой и сохраняет ваши устройства и настройки. Android снова попросит разрешить доступ к уведомлениям.';

  @override
  String get otherBuildInstall => 'Установить версию Play Protect';

  @override
  String get otherBuildHelp => 'Если Google её блокирует';

  @override
  String get otherBuildKeep => 'Оставить эту версию';

  @override
  String get otherBuildAllow =>
      'Разрешите Linksy устанавливать приложения и попробуйте снова.';

  @override
  String get otherBuildSetting =>
      'Этого нет в данной версии Linksy. Нажмите, чтобы получить нужную.';
}
