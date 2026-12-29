// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Linksy';

  @override
  String get onboardingWelcome => 'Bienvenue dans Linksy';

  @override
  String get onboardingChooseLanguage => 'Choisissez votre langue';

  @override
  String get onboardingLanguageHint =>
      'Vous pourrez la changer plus tard dans les Réglages.';

  @override
  String get onboardingContinue => 'Continuer';

  @override
  String get onboardingSetUpTitle => 'Configurer Linksy';

  @override
  String get onboardingSetUpSubtitle =>
      'Choisissez ce que Linksy peut faire. Rien ne quitte ce téléphone sans votre accord.';

  @override
  String get onboardingNotifications => 'Notifications';

  @override
  String get onboardingNotificationsDetail =>
      'Fichiers reçus, et quand un ordinateur utilise votre écran, votre caméra ou votre micro, avec un bouton pour arrêter.';

  @override
  String get onboardingCamera => 'Caméra';

  @override
  String get onboardingCameraDetail =>
      'Scanne les QR codes d’association, et permet à un ordinateur de l’utiliser comme webcam si vous l’autorisez.';

  @override
  String get onboardingAway => 'Hors de chez vous';

  @override
  String get onboardingAwayDetail =>
      'Accédez à vos ordinateurs par Internet quand vous n’êtes pas sur le même Wi-Fi. Chiffré de bout en bout.';

  @override
  String get onboardingBackground => 'Continuer en arrière-plan';

  @override
  String get onboardingBackgroundDetail =>
      'Les fichiers et les appels fonctionnent même quand Linksy est fermé. Affiche une notification discrète.';

  @override
  String get onboardingFolder => 'Partager un dossier avec les ordinateurs';

  @override
  String get onboardingFolderDetail =>
      'Vos ordinateurs peuvent ouvrir un dossier de votre choix dans leur app Fichiers.';

  @override
  String get onboardingPhotos => 'Dossier de sauvegarde des photos';

  @override
  String get onboardingPhotosDetail =>
      'Choisissez le dossier de l’appareil photo pour sauvegarder les nouvelles photos sur un ordinateur. À activer pour chaque ordinateur.';

  @override
  String get onboardingLocate =>
      'Permettre aux ordinateurs de localiser ce téléphone';

  @override
  String get onboardingLocateDetail =>
      'Un ordinateur peut demander où se trouve ce téléphone, une fois. Rien n’est conservé.';

  @override
  String get onboardingAllow => 'Autoriser';

  @override
  String get onboardingAllowed => 'Autorisé';

  @override
  String get onboardingChooseFolder => 'Choisir';

  @override
  String onboardingFolderChosen(String folder) {
    return '« $folder »';
  }

  @override
  String get onboardingAnytime =>
      'Vous pouvez activer ou désactiver chacun de ces éléments à tout moment dans les Réglages.';

  @override
  String get onboardingStart => 'Commencer avec Linksy';

  @override
  String get onboardingBack => 'Retour';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get languageDone => 'OK';

  @override
  String get ctlClipboardFileTooBig =>
      'Le presse-papiers n’accepte qu’un fichier de 10 MB maximum.';

  @override
  String get ctlClipboardCopyFailed =>
      'Impossible de le mettre dans le presse-papiers';

  @override
  String get ctlLocateOff =>
      'La localisation est désactivée dans Linksy sur ce téléphone';

  @override
  String get ctlTextsOff =>
      'Les SMS sont désactivés dans Linksy sur ce téléphone';

  @override
  String get ctlYourComputer => 'votre ordinateur';

  @override
  String get ctlAnd => 'et';

  @override
  String ctlKeepingLocked(String names) {
    return '$names se verrouillent quand vous partez';
  }

  @override
  String get ctlStayingConnected => 'Connecté à vos ordinateurs';

  @override
  String ctlTransferRequest(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name veut vous envoyer $count fichiers',
      one: '$name veut vous envoyer un fichier',
    );
    return '$_temp0';
  }

  @override
  String get ctlClipboardEmpty => 'Le presse-papiers est vide.';

  @override
  String get ctlClipboardTooMuch =>
      'Le presse-papiers contient trop de texte à envoyer.';

  @override
  String get ctlPing => 'Ping';

  @override
  String ctlPingFrom(String name) {
    return 'De $name';
  }

  @override
  String get ctlTextTooMuch => 'Ce texte est trop long à envoyer.';

  @override
  String get ctlDeclined => 'Refusé';

  @override
  String get ctlScreenPermission =>
      'Pour partager l’écran, Android doit autoriser sa capture.';

  @override
  String get ctlCameraPermission =>
      'Linksy a besoin de l’autorisation Caméra pour servir de webcam.';

  @override
  String get ctlMicrophonePermission =>
      'Linksy a besoin de l’autorisation Micro pour servir de micro.';

  @override
  String get ctlTerminalTitle => 'Terminal';

  @override
  String get errorThatDevice => 'Cet appareil';

  @override
  String get errorOtherDevice => 'L’autre appareil';

  @override
  String get errorComputerOnCable => 'L’ordinateur relié par câble';

  @override
  String errorDeviceAt(String address) {
    return 'L’appareil à l’adresse $address';
  }

  @override
  String errorUnreachable(String name) {
    return '$name est injoignable. Vérifiez qu’il est allumé et sur ce réseau.';
  }

  @override
  String errorDeclined(String name) {
    return '$name a refusé.';
  }

  @override
  String errorTimeout(String name) {
    return '$name n’a pas répondu à temps.';
  }

  @override
  String errorNotPaired(String name) {
    return '$name n’est plus associé. Associez-le à nouveau pour partager.';
  }

  @override
  String errorUnsupported(String name) {
    return '$name ne sait pas encore faire ça.';
  }

  @override
  String errorNotFromAway(String name) {
    return '$name ne l’autorise que sur le même réseau. Son propriétaire peut tout autoriser à distance pour ce téléphone.';
  }

  @override
  String get errorInvalid => 'Ça n’a pas marché.';

  @override
  String get errorSomethingWrong => 'Un problème est survenu.';

  @override
  String errorSomethingWrongDetail(String detail) {
    return 'Un problème est survenu : $detail';
  }

  @override
  String get terminalRefusedComputer => 'L’ordinateur';

  @override
  String get terminalRefusedCode => 'Code incorrect.';

  @override
  String terminalRefusedCodeTries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Code incorrect, $count essais restants.',
      one: 'Code incorrect, 1 essai restant.',
    );
    return '$_temp0';
  }

  @override
  String terminalRefusedLocked(String name) {
    return 'Trop de codes incorrects. Déverrouillez le terminal sur $name.';
  }

  @override
  String terminalRefusedOff(String name) {
    return 'Sur $name, ouvrez la page de ce téléphone et autorisez-y le terminal.';
  }

  @override
  String terminalRefusedAway(String name) {
    return '$name n’autorise le terminal que sur le même réseau, sauf si « Tout autoriser à distance » y est activé.';
  }

  @override
  String terminalRefusedUnsupported(String name) {
    return '$name ne peut pas ouvrir de terminal.';
  }

  @override
  String terminalRefusedLimit(String name) {
    return '8 terminaux tournent déjà sur $name pour ce téléphone. Fermez-en un d’abord.';
  }

  @override
  String terminalRefusedDeclined(String name) {
    return '$name ne l’a pas autorisé.';
  }

  @override
  String modelDescription(String os, String kind) {
    return '$kind $os';
  }

  @override
  String get modelKindDesktop => 'Ordinateur de bureau';

  @override
  String get modelKindLaptop => 'Ordinateur portable';

  @override
  String get modelKindPhone => 'Téléphone';

  @override
  String get modelKindTablet => 'Tablette';

  @override
  String get modelOsUnknown => 'inconnu';

  @override
  String get deviceNothingOfKind => 'Rien de ce type pour l’instant.';

  @override
  String deviceBattery(int level) {
    return '$level %';
  }

  @override
  String deviceBatteryCharging(int level) {
    return '$level %, en charge';
  }

  @override
  String deviceReachableUntil(String day) {
    return 'Accessible à distance jusqu’au $day';
  }

  @override
  String get deviceLocksWhenLeave =>
      'Se verrouille quand vous partez avec ce téléphone';

  @override
  String get deviceBack => 'Retour';

  @override
  String get deviceMore => 'Plus';

  @override
  String deviceShortId(String id) {
    return 'ID $id';
  }

  @override
  String get deviceChangePicture => 'Changer l’image';

  @override
  String get deviceAddPicture => 'Ajouter une image';

  @override
  String get deviceRemovePicture => 'Supprimer l’image';

  @override
  String get deviceForgetThis => 'Oublier cet appareil';

  @override
  String deviceForgetTitle(String name) {
    return 'Oublier $name ?';
  }

  @override
  String get deviceForgetBody =>
      'Il faudra l’associer à nouveau pour partager avec lui. Son activité sur ce téléphone est aussi effacée.';

  @override
  String get deviceForget => 'Oublier';

  @override
  String get deviceCancel => 'Annuler';

  @override
  String get deviceSendFiles => 'Envoyer des fichiers';

  @override
  String get deviceSendFilesCaption => 'Photos, documents, tout';

  @override
  String get deviceClipboard => 'Presse-papiers';

  @override
  String get deviceClipboardCaption => 'Envoyez ce que vous avez copié';

  @override
  String get devicePing => 'Ping';

  @override
  String get devicePingCaption => 'Le faire tinter';

  @override
  String get deviceRemote => 'Télécommande';

  @override
  String get deviceRemoteCaption => 'Pavé tactile et diapos';

  @override
  String get deviceRinging => 'Sonnerie…';

  @override
  String get deviceFindIt => 'Le retrouver';

  @override
  String get deviceTapToStop => 'Touchez pour arrêter';

  @override
  String get deviceFindItCaption => 'Le faire sonner fort';

  @override
  String get devicePrevious => 'Précédent';

  @override
  String get devicePause => 'Pause';

  @override
  String get devicePlay => 'Lecture';

  @override
  String get deviceNext => 'Suivant';

  @override
  String deviceAllowOn(String name) {
    return 'Autorisez-le sur $name…';
  }

  @override
  String get deviceSeeScreen => 'Voir son écran';

  @override
  String get deviceSeeScreenCaption =>
      'Regardez-le ici, ou contrôlez-le au toucher';

  @override
  String get deviceWatch => 'Regarder';

  @override
  String get deviceControl => 'Contrôler';

  @override
  String get deviceTerminal => 'Terminal';

  @override
  String deviceTerminalShell(String name) {
    return 'Un shell sur $name, protégé par son code';
  }

  @override
  String deviceTerminalsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count terminaux ouverts',
      one: '1 terminal ouvert',
    );
    return '$_temp0';
  }

  @override
  String get deviceFilterAll => 'Tout';

  @override
  String get deviceFilterFiles => 'Fichiers';

  @override
  String get deviceFilterClipboard => 'Presse-papiers';

  @override
  String get deviceFilterLinks => 'Liens';

  @override
  String get deviceFilterShowAll => 'Tout afficher';

  @override
  String get deviceFilterShowFiles => 'Afficher les fichiers';

  @override
  String get deviceFilterShowClipboard => 'Afficher le presse-papiers';

  @override
  String get deviceFilterShowLinks => 'Afficher les liens';

  @override
  String get deviceActivity => 'Activité';

  @override
  String deviceReadyWhenAsks(String name) {
    return 'Prêt quand $name le demande';
  }

  @override
  String get deviceWebcam => 'Webcam';

  @override
  String get deviceInUseNow => 'En cours d’utilisation';

  @override
  String get deviceControls => 'Réglages';

  @override
  String get deviceMicrophone => 'Micro';

  @override
  String get deviceStop => 'Arrêter';

  @override
  String get deviceSecondDisplay => 'Second écran';

  @override
  String get deviceShowingNow => 'Affichage en cours';

  @override
  String deviceReadySize(int width, int height) {
    return 'Prêt · $width × $height';
  }

  @override
  String get devicePhoneAs => 'Ce téléphone comme';

  @override
  String deviceStartedOn(String name) {
    return 'Se lance depuis $name';
  }

  @override
  String get deviceFasterOverUsb =>
      'Plus rapide et plus stable avec un câble USB.';

  @override
  String get deviceBackUpPhotos => 'Sauvegarder les photos';

  @override
  String devicePhotosGoTo(String name) {
    return 'Les nouvelles photos vont dans le dossier Images de $name';
  }

  @override
  String devicePhotosDeclined(String name) {
    return '$name n’accepte pas les photos. Activez-y « Importer les photos des téléphones ».';
  }

  @override
  String devicePhotosFrom(String folder) {
    return 'Depuis $folder';
  }

  @override
  String get devicePhotosFromCamera => 'Depuis le dossier de l’appareil photo';

  @override
  String devicePhotosLast(String time) {
    return 'dernière : $time';
  }

  @override
  String get deviceGetClipboard => 'Recevoir son presse-papiers';

  @override
  String deviceGetClipboardDetail(String name) {
    return 'Le texte copié sur $name arrive ici tant que vous êtes connecté';
  }

  @override
  String get deviceSyncClipboard => 'Synchroniser le presse-papiers';

  @override
  String deviceSyncClipboardOn(String name) {
    return 'Activé, sur $name. Le texte copié là-bas arrive ici. Ce que vous copiez ici y part quand vous ouvrez Linksy ou touchez Envoyer le presse-papiers dans les réglages rapides.';
  }

  @override
  String deviceSyncClipboardOff(String name) {
    return 'Désactivé. Activez-le dans Linksy sur $name : sur la page de ce téléphone, puis Réglages.';
  }

  @override
  String get deviceAwayAll => 'Tout autoriser à distance';

  @override
  String get deviceAwayAllOn =>
      'À distance aussi : cet écran, la webcam, le micro et les fichiers';

  @override
  String get deviceAwayAllOff =>
      'À distance : presse-papiers, liens, fichiers, sonnerie, photos et commandes';

  @override
  String get deviceNothingShared => 'Rien de partagé pour l’instant';

  @override
  String deviceNothingSharedBody(String name) {
    return 'Les fichiers, le texte copié et les pings entre ce téléphone et $name s’affichent ici.';
  }

  @override
  String activityItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments',
      one: '1 élément',
    );
    return '$_temp0';
  }

  @override
  String activityQuoted(String text) {
    return '« $text »';
  }

  @override
  String get activityClipboardText => 'Texte du presse-papiers';

  @override
  String get activityPing => 'Ping';

  @override
  String get activityYourScreen => 'Votre écran';

  @override
  String get activityYourCamera => 'Votre caméra';

  @override
  String get activitySecondDisplay => 'Second écran';

  @override
  String get activityLink => 'Lien';

  @override
  String get activityRangThisPhone => 'A fait sonner ce téléphone';

  @override
  String get activityRangIt => 'Sonnerie envoyée';

  @override
  String get activityTouchpadKeyboard => 'Pavé tactile et clavier';

  @override
  String get activityItsScreen => 'Son écran';

  @override
  String get activityYourMicrophone => 'Votre micro';

  @override
  String get activityWhereThisPhone => 'Position de ce téléphone';

  @override
  String get activityWatchingNow => 'Visionnage en cours';

  @override
  String get activityWatched => 'Regardé';

  @override
  String get activityInUseWebcam => 'Utilisée comme webcam';

  @override
  String get activityUsedWebcam => 'A servi de webcam';

  @override
  String get activityBeingControlled => 'Contrôlé en ce moment';

  @override
  String get activityWatchedControlled => 'Regardé et contrôlé';

  @override
  String get activityWatchedFromPhone => 'Regardé depuis ce téléphone';

  @override
  String get activityInUseNow => 'En cours d’utilisation';

  @override
  String get activityWasTouchpad => 'Ce téléphone a servi de pavé tactile';

  @override
  String get activityWasSecondDisplay => 'Ce téléphone a servi de second écran';

  @override
  String get activityLinkReceived => 'Lien reçu';

  @override
  String get activityOpenedOnComputer => 'Ouvert sur l’ordinateur';

  @override
  String get activityInUseMicrophone => 'Utilisé comme micro';

  @override
  String get activityUsedMicrophone => 'A servi de micro';

  @override
  String get activityNotTold => 'Non communiquée';

  @override
  String get activityToldWhere => 'Position de ce téléphone communiquée';

  @override
  String get activityAskedToFind => 'A demandé à retrouver ce téléphone';

  @override
  String get activityToFindIt => 'Pour le retrouver';

  @override
  String get activityDeclined => 'Refusé';

  @override
  String get activityFailed => 'Échec';

  @override
  String get activityInProgress => 'En cours';

  @override
  String get activityReconnecting => 'Connexion perdue, reprise dès son retour';

  @override
  String get activityCopiedHere => 'Copié ici';

  @override
  String get activityReceived => 'Reçu';

  @override
  String get activitySent => 'Envoyé';

  @override
  String get activityStop => 'Arrêter';

  @override
  String get activityCancel => 'Annuler';

  @override
  String get activityCopyAgain => 'Copier à nouveau';

  @override
  String get activityCopied => 'Copié';

  @override
  String get activityCopyLink => 'Copier le lien';

  @override
  String get activityLinkCopied => 'Lien copié';

  @override
  String get activityNoAppForLink => 'Aucune app ici n’ouvre ce lien.';

  @override
  String activityFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return '$_temp0';
  }

  @override
  String activityFileMissing(String name) {
    return '$name n’est plus là.';
  }

  @override
  String activityNoAppForFile(String name) {
    return 'Aucune app sur ce téléphone n’ouvre $name.';
  }

  @override
  String get activityWaitingForYou => 'En attente de votre accord…';

  @override
  String get activityWaitingForDevice =>
      'En attente de l’accord de l’appareil…';

  @override
  String activityWaitingFor(String name) {
    return 'En attente de l’accord de $name…';
  }

  @override
  String activityProgress(String done, String total) {
    return '$done sur $total';
  }

  @override
  String get homeSettings => 'Réglages';

  @override
  String get homeYourDevices => 'Vos appareils';

  @override
  String get homeNearbyNotPaired => 'À proximité, non associés';

  @override
  String get homeAddDevice => 'Ajouter un appareil';

  @override
  String homeVisible(String name) {
    return '$name est visible sur ce Wi-Fi';
  }

  @override
  String get homeUpdateTitle => 'Mettez Linksy à jour pour rester connecté';

  @override
  String get homeUpdateBody =>
      'Vos ordinateurs utilisent une version de Linksy plus récente que cette app.';

  @override
  String get homeGetUpdate => 'Obtenir la mise à jour';

  @override
  String get homeSendFiles => 'Envoyer des fichiers';

  @override
  String get homePair => 'Associer';

  @override
  String get homeStepOpen => 'Ouvrez Linksy sur votre ordinateur';

  @override
  String get homeStepChoose => 'Choisissez « Ajouter un appareil »';

  @override
  String get homeStepScan => 'Scannez-le avec ce téléphone';

  @override
  String get homeConnectTitle => 'Connectez votre\npremier appareil';

  @override
  String get homeConnectSubtitle =>
      'Directement par votre Wi-Fi. Sans compte, sans cloud.';

  @override
  String get pairingAddDevice => 'Ajouter un appareil';

  @override
  String get pairingAddDeviceHint =>
      'Sur l’autre appareil, ouvrez Linksy et choisissez « Ajouter un appareil ».';

  @override
  String get pairingScanQr => 'Scanner le QR code';

  @override
  String get pairingScanQrCaption => 'Le plus rapide. Rien à taper.';

  @override
  String get pairingByAddress => 'Associer par adresse';

  @override
  String get pairingByAddressCaption =>
      'Quand l’autre appareil est introuvable.';

  @override
  String pairingWith(String name) {
    return 'Association avec $name…';
  }

  @override
  String get pairingWithOtherDevice => 'Association avec l’autre appareil…';

  @override
  String get pairingAddressHint =>
      'Elle figure dans les Préférences de Linksy sur l’autre appareil.';

  @override
  String pairingPortHint(String port) {
    return 'Port $port, sauf si vous en indiquez un autre.';
  }

  @override
  String get pairingPair => 'Associer';

  @override
  String pairingWantsToPair(String name) {
    return '$name veut s’associer';
  }

  @override
  String pairingPairWith(String name) {
    return 'Associer avec $name';
  }

  @override
  String get pairingCodeHint => 'Les deux écrans doivent afficher ce code.';

  @override
  String pairingCodeLabel(String code) {
    return 'Code $code';
  }

  @override
  String get pairingCodesMatch => 'Les codes correspondent';

  @override
  String get scanNeedsCamera =>
      'Linksy a besoin de la caméra pour scanner le code d’association. Autorisez-la, ou associez par adresse.';

  @override
  String get scanCameraUnavailable => 'La caméra n’est pas disponible.';

  @override
  String get scanFlashlight => 'Lampe torche';

  @override
  String get scanTitle => 'Scannez le code';

  @override
  String get scanWrongCode =>
      'Ce n’est pas un code Linksy. Sur votre ordinateur, ouvrez Linksy → Pair with QR Code.';

  @override
  String get scanHint =>
      'Sur votre ordinateur, ouvrez Linksy et choisissez « Ajouter un appareil ».';

  @override
  String get shareSheetPutOnClipboard => 'Mettre dans un presse-papiers';

  @override
  String shareSheetSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyer $count fichiers',
      one: 'Envoyer un fichier',
    );
    return '$_temp0';
  }

  @override
  String get shareSheetOpenOnComputer => 'Ouvrir sur un ordinateur';

  @override
  String get shareSheetSendToClipboard => 'Envoyer vers un presse-papiers';

  @override
  String get shareSheetNoClipboardFiles =>
      'Aucun de vos ordinateurs n’accepte encore de fichiers dans son presse-papiers. Mettez-y Linksy à jour.';

  @override
  String get shareSheetNoComputers =>
      'Associez d’abord un ordinateur, puis partagez-lui du contenu depuis n’importe quelle app.';

  @override
  String get shareSheetSendFileInstead => 'Envoyer plutôt le fichier';

  @override
  String get shareSheetClipboardInstead =>
      'Le mettre plutôt dans le presse-papiers de l’ordinateur';

  @override
  String get shareSheetOpenLinkInstead => 'Ouvrir plutôt le lien';

  @override
  String get shareSheetSendAsTextInstead =>
      'Envoyer plutôt en texte vers le presse-papiers';

  @override
  String shareSheetPuttingOnClipboard(String name) {
    return 'Envoi vers le presse-papiers de $name';
  }

  @override
  String get shareSheetPuttingOnClipboardUnnamed =>
      'Envoi vers le presse-papiers de l’ordinateur';

  @override
  String shareSheetOpened(String name) {
    return 'Ouvert sur $name';
  }

  @override
  String get shareSheetOpenedUnnamed => 'Ouvert sur l’ordinateur';

  @override
  String shareSheetSentToClipboard(String name) {
    return 'Envoyé dans le presse-papiers de $name';
  }

  @override
  String get shareSheetSentToClipboardUnnamed =>
      'Envoyé dans le presse-papiers de l’ordinateur';

  @override
  String shareSheetSentALink(String name) {
    return '$name a envoyé un lien';
  }

  @override
  String get shareSheetOpen => 'Ouvrir';

  @override
  String get shareSheetCopyLink => 'Copier le lien';

  @override
  String get shareSheetLinkCopied => 'Lien copié';

  @override
  String incomingSendingYou(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: 'un fichier',
    );
    return '$name vous envoie $_temp0';
  }

  @override
  String incomingTotal(String size) {
    return '$size au total';
  }

  @override
  String incomingMore(int count) {
    return '+ $count autres';
  }

  @override
  String get incomingAccept => 'Accepter';

  @override
  String get appInvalidPairingLink => 'Ce lien d’association n’est pas valide.';

  @override
  String appPairingFailed(String reason) {
    return 'Échec de l’association : $reason';
  }

  @override
  String appCouldntPair(String name, String reason) {
    return 'Impossible de s’associer avec $name : $reason';
  }

  @override
  String appPairedWith(String name) {
    return 'Associé avec $name';
  }

  @override
  String appNotification(String name, String text) {
    return '$name : $text';
  }

  @override
  String appCopiedText(String name) {
    return 'Texte copié depuis $name';
  }

  @override
  String appCopiedFile(String file, String name) {
    return '$file copié depuis $name';
  }

  @override
  String get appCouldntStart => 'Linksy n’a pas pu démarrer';

  @override
  String get commonDismiss => 'Ignorer';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonDecline => 'Refuser';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonNotNow => 'Pas maintenant';

  @override
  String get commonConnected => 'Connecté';

  @override
  String get commonNearby => 'À proximité';

  @override
  String get commonNotNearby => 'Pas à proximité';

  @override
  String get commonUsbCable => 'Câble USB';

  @override
  String get commonAwayFromHome => 'Hors de chez vous';

  @override
  String get commonSameWifi => 'Même Wi-Fi';

  @override
  String get commonConnectedByUsb => 'Connecté par USB';

  @override
  String get commonConnectedAway => 'Connecté à distance';

  @override
  String commonBattery(int level) {
    return 'Batterie à $level pour cent';
  }

  @override
  String commonBatteryCharging(int level) {
    return 'Batterie à $level pour cent, en charge';
  }

  @override
  String formatBytesSmall(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count octets',
      one: '$count octet',
    );
    return '$_temp0';
  }

  @override
  String formatSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes restantes',
      one: '1 seconde restante',
    );
    return '$_temp0';
  }

  @override
  String formatMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes restantes',
      one: '1 minute restante',
    );
    return '$_temp0';
  }

  @override
  String formatHoursLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'environ $count heures restantes',
      one: 'environ 1 heure restante',
    );
    return '$_temp0';
  }

  @override
  String get formatToday => 'Aujourd’hui';

  @override
  String get formatYesterday => 'Hier';

  @override
  String get formatPhone => 'Téléphone';

  @override
  String get settingsBack => 'Retour';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsSearch => 'Rechercher dans les réglages';

  @override
  String settingsNothingMatches(String query) {
    return 'Rien ne correspond à « $query »';
  }

  @override
  String get settingsRecommended => 'Recommandé';

  @override
  String get settingsReceiving => 'Réception';

  @override
  String get settingsFiles => 'Fichiers';

  @override
  String get settingsSaveLocation => 'Emplacement d’enregistrement';

  @override
  String settingsSaveLocationUse(String path) {
    return 'Utiliser $path';
  }

  @override
  String get settingsSaveLocationPath => 'Téléchargements › Linksy';

  @override
  String get settingsAcceptFromMyDevices => 'Accepter de mes appareils';

  @override
  String get settingsAcceptFromMyDevicesCaption =>
      'Les fichiers des appareils associés arrivent sans demande.';

  @override
  String get settingsConnection => 'Connexion';

  @override
  String get settingsWays => 'Comment il joint vos ordinateurs';

  @override
  String get settingsStayConnected => 'Rester connecté';

  @override
  String get settingsStayConnectedCaption =>
      'Partage plus rapide avec les appareils proches. Consomme plus de batterie.';

  @override
  String get settingsKeepRunning => 'Continuer en arrière-plan';

  @override
  String get settingsKeepRunningCaption =>
      'Les fichiers, la sauvegarde des photos et les appels fonctionnent même quand Linksy est fermé. Affiche une notification discrète.';

  @override
  String get settingsStartAtBoot => 'Démarrer avec le téléphone';

  @override
  String get settingsStartAtBootCaption =>
      'Après un redémarrage, vos ordinateurs voient ce téléphone sans ouvrir Linksy. Affiche une notification discrète.';

  @override
  String get settingsAwayFromHome => 'Hors de chez vous';

  @override
  String get settingsAwayFromHomeCaption =>
      'Accédez à vos ordinateurs par Internet quand vous n’êtes pas sur le même réseau, pendant une semaine après votre dernière connexion locale. Chiffré de bout en bout.';

  @override
  String get settingsRelay => 'Serveur relais';

  @override
  String get settingsRelayDefault => 'Celui de Linksy';

  @override
  String get settingsRelayCaption =>
      'L’adresse d’un relais que vous hébergez, comme https://relay.example.com. Laissez vide pour celui de Linksy. Réglez le même relais sur chaque appareil.';

  @override
  String get settingsWithYourComputers => 'Avec vos ordinateurs';

  @override
  String get settingsPauseMusic =>
      'Mettre la musique en pause pendant les appels';

  @override
  String get settingsPauseMusicCaption =>
      'Vos ordinateurs mettent en pause ce qui joue pendant qu’un appel sonne ou dure, puis reprennent ensuite.';

  @override
  String get settingsBrowseFiles =>
      'Permettre aux ordinateurs de parcourir les fichiers';

  @override
  String get settingsFilesFolder => 'Un dossier de votre choix';

  @override
  String get settingsFilesAll => 'Tous les fichiers';

  @override
  String get settingsFilesAllCaption =>
      'Vos ordinateurs peuvent ouvrir tous les fichiers de ce téléphone.';

  @override
  String get settingsFilesAllAllow =>
      'Autorisez « Accès à tous les fichiers » pour Linksy dans les réglages d’Android.';

  @override
  String get settingsBrowseFilesChoose =>
      'Choisissez un dossier que vos ordinateurs pourront ouvrir dans leur app Fichiers, comme Documents (Android n’autorise pas Download).';

  @override
  String settingsSharesFolder(String folder) {
    return 'Partage « $folder ». Touchez pour choisir un autre dossier.';
  }

  @override
  String get settingsPicture => 'Image de ce téléphone';

  @override
  String get settingsPictureChoose =>
      'Vos ordinateurs l’affichent pour ce téléphone. Touchez pour en choisir une.';

  @override
  String get settingsPictureChange =>
      'Vos ordinateurs l’affichent pour ce téléphone. Touchez pour la changer.';

  @override
  String get settingsPictureRemove => 'Supprimer';

  @override
  String get settingsLocate =>
      'Permettre aux ordinateurs de localiser ce téléphone';

  @override
  String get settingsLocateCaption =>
      'Un ordinateur peut demander où se trouve ce téléphone, une fois, pour le retrouver. Rien n’est conservé ni suivi. Fonctionne quand Linksy est ouvert.';

  @override
  String get settingsLocatePermission =>
      'Linksy a besoin de l’autorisation de localisation pour cela.';

  @override
  String get settingsTexts => 'SMS sur les ordinateurs';

  @override
  String get settingsTextsCaption =>
      'Les ordinateurs associés peuvent lire vos SMS. Un SMS qu\'ils veulent envoyer attend votre accord ici.';

  @override
  String get settingsTextsPermission =>
      'Autorisez les SMS pour Linksy dans les paramètres de l\'application. Si Android n\'affiche aucune demande, ouvrez le menu ⋮ et choisissez d\'abord Autoriser les paramètres restreints.';

  @override
  String get settingsPhotoFolder => 'Dossier photos';

  @override
  String get settingsPhotoFolderChoose =>
      'Choisissez le dossier de l’appareil photo (DCIM › Camera) pour sauvegarder les photos sur un ordinateur.';

  @override
  String settingsPhotoFolderBacksUp(String folder) {
    return 'Sauvegarde « $folder ». Activez-la pour chaque ordinateur, sur sa page.';
  }

  @override
  String get settingsThisApp => 'Cette app';

  @override
  String get settingsPermissions => 'Autorisations';

  @override
  String get settingsDemo => 'Démo';

  @override
  String get settingsDemoCaption =>
      'Appareils simulés tant que le cœur de Linksy n’est pas connecté. Ces actions lancent ce qu’un autre appareil ferait.';

  @override
  String get settingsDemoReceiveFiles => 'Recevoir des fichiers';

  @override
  String get settingsDemoReceivePairing => 'Recevoir une demande d’association';

  @override
  String get settingsDemoReceiveClipboard => 'Recevoir du texte copié';

  @override
  String get settingsTagline =>
      'Vos appareils, connectés.\nSans compte, sans cloud.';

  @override
  String get settingsNameTitle => 'Nommer ce téléphone';

  @override
  String get settingsNameCaption => 'Vos autres appareils voient ce nom.';

  @override
  String get settingsSave => 'Enregistrer';

  @override
  String get settingsCancel => 'Annuler';

  @override
  String settingsRename(String name) {
    return 'Renommer $name';
  }

  @override
  String settingsThisPhone(String shortId) {
    return 'Ce téléphone · $shortId';
  }

  @override
  String get settingsPermissionsRow => 'Notifications et caméra';

  @override
  String get settingsPermissionsWhat =>
      'Ce que Linksy demande à Android, et pourquoi.';

  @override
  String get settingsPermissionsBoth => 'Les deux sont autorisées.';

  @override
  String settingsPermissionsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sur 2 autorisées. Touchez pour autoriser le reste.',
      one: '$count sur 2 autorisée. Touchez pour autoriser le reste.',
    );
    return '$_temp0';
  }

  @override
  String get permissionsTitle => 'Autorisations';

  @override
  String get permissionsIntro =>
      'Linksy ne demande que ce dont il a besoin, et vous pouvez modifier chacune de ces autorisations plus tard dans les Réglages.';

  @override
  String get permissionsNotifications => 'Notifications';

  @override
  String get permissionsNotificationsWhy =>
      'Indique quand un ordinateur voit votre écran ou utilise votre caméra, avec un bouton pour arrêter.';

  @override
  String get permissionsCamera => 'Caméra';

  @override
  String get permissionsCameraWhy =>
      'Scanne le QR code d’association, et permet à un ordinateur d’utiliser ce téléphone comme webcam si vous l’autorisez.';

  @override
  String get permissionsAllow => 'Autoriser';

  @override
  String get permissionsAllowed => 'Autorisé';

  @override
  String get permissionsDone => 'OK';

  @override
  String get remoteBack => 'Retour';

  @override
  String get remoteTitle => 'Télécommande';

  @override
  String remoteAllowOn(String name) {
    return 'Autorisez-le sur $name';
  }

  @override
  String remoteAsks(String name) {
    return 'Linksy sur $name demande si ce téléphone peut déplacer son pointeur et taper du texte.';
  }

  @override
  String get remoteFailed => 'Ça n’a pas marché';

  @override
  String get remoteStopped => 'La télécommande s’est arrêtée';

  @override
  String remoteEndedBy(String name) {
    return '$name y a mis fin.';
  }

  @override
  String get remoteTryAgain => 'Réessayer';

  @override
  String get remoteTouchpad => 'Pavé tactile';

  @override
  String get remoteSlides => 'Diapos';

  @override
  String get remoteTouchpadHint =>
      'Déplacez avec un doigt, touchez pour cliquer\nDeux doigts pour défiler, touchez à deux doigts pour un clic droit';

  @override
  String get remoteDragHint =>
      'Touchez deux fois et glissez pour faire glisser, touchez pour lâcher';

  @override
  String get remoteDragging =>
      'Glissement en cours. Levez le doigt pour continuer, touchez pour lâcher';

  @override
  String get remoteLeftClick => 'Clic gauche';

  @override
  String get remoteRightClick => 'Clic droit';

  @override
  String get remoteKeyboard => 'Clavier';

  @override
  String get remoteNextSlide => 'Diapo suivante';

  @override
  String get remoteNext => 'Suivante';

  @override
  String get remotePreviousSlide => 'Diapo précédente';

  @override
  String get remoteSlideBack => 'Précédente';

  @override
  String get remoteStartShow => 'Lancer (F5)';

  @override
  String get remoteEndShow => 'Quitter (Esc)';

  @override
  String get remoteVolumeHint =>
      'Volume bas : suivante · Volume haut : précédente. L’écran reste allumé.';

  @override
  String get remoteBrowser => 'Navigateur';

  @override
  String get remoteWebBack => 'Précédent';

  @override
  String get remoteWebForward => 'Suivant';

  @override
  String get remoteWebReload => 'Actualiser';

  @override
  String get remoteWebHome => 'Accueil';

  @override
  String get remoteWebNewTab => 'Nouvel onglet';

  @override
  String get remoteWebCloseTab => 'Fermer l’onglet';

  @override
  String get remoteWebNextTab => 'Onglet suivant';

  @override
  String get remoteWebPrevTab => 'Onglet précédent';

  @override
  String get remoteWebAddress => 'Adresse';

  @override
  String get remoteWebHint =>
      'Agit sur le navigateur au premier plan de l’ordinateur.';

  @override
  String get remoteFirstSlide => 'Première';

  @override
  String get remoteLastSlide => 'Dernière';

  @override
  String get remoteBlackScreen => 'Écran noir';

  @override
  String get remoteWhiteScreen => 'Écran blanc';

  @override
  String get remoteFromHere => 'Depuis ici';

  @override
  String get remoteModHint =>
      'Touchez : avec la touche suivante. Maintenez : seule.';

  @override
  String get switchTitle => 'Passer à';

  @override
  String get switchHere => 'Ici';

  @override
  String get switchOpen => 'Ouvert';

  @override
  String get settingsPointerSpeed => 'Vitesse du pavé tactile';

  @override
  String get settingsPointerSpeedCaption =>
      'Jusqu’où va le pointeur de l’ordinateur pour un même geste';

  @override
  String get ringTitle => 'Je suis là !';

  @override
  String ringLookingFor(String name) {
    return '$name cherche ce téléphone.';
  }

  @override
  String get ringFoundIt => 'Trouvé';

  @override
  String get webcamBack => 'Retour';

  @override
  String get webcamTitle => 'Webcam';

  @override
  String webcamLiveOn(String name) {
    return 'En direct sur $name';
  }

  @override
  String get webcamStopSemantic => 'Arrêter la webcam';

  @override
  String get webcamStop => 'Arrêter';

  @override
  String get webcamBadgeLive => 'EN DIRECT';

  @override
  String get webcamBadgeLock => 'VERROU AE/AF';

  @override
  String get webcamBadgeManualFocus => 'MF';

  @override
  String get webcamBadgeTorch => 'TORCHE';

  @override
  String get webcamFacingFront => 'Avant';

  @override
  String get webcamFacingBack => 'Arrière';

  @override
  String get webcamTorch => 'Torche';

  @override
  String get webcamPortrait => 'Portrait';

  @override
  String get webcamLandscape => 'Paysage';

  @override
  String get webcamLocked => 'Verrouillé';

  @override
  String get webcamLock => 'Verrouiller';

  @override
  String get webcamTabLight => 'Lumière';

  @override
  String get webcamTabFocus => 'Mise au point';

  @override
  String get webcamTabColor => 'Couleur';

  @override
  String get webcamTabStream => 'Flux';

  @override
  String get webcamBrightness => 'Luminosité';

  @override
  String webcamExposureValue(String value) {
    return '$value EV';
  }

  @override
  String get webcamExposureAuto => 'Cette caméra règle l’exposition elle-même.';

  @override
  String get webcamLockExposure => 'Verrouiller l’exposition';

  @override
  String get webcamLockExposureDetail =>
      'Garde la luminosité actuelle. Maintenez l’image pour verrouiller sur un point.';

  @override
  String get webcamFocus => 'Mise au point';

  @override
  String get webcamFocusFixed => 'Cette caméra a une mise au point fixe.';

  @override
  String get webcamFocusSpotDetail =>
      'Fixée là où vous avez touché. Touchez deux fois l’image pour revenir en auto.';

  @override
  String get webcamFocusManualDetail => 'Réglée à la main ci-dessous.';

  @override
  String get webcamFocusAutoDetail =>
      'Suit l’image. Touchez-la pour faire la mise au point sur un point.';

  @override
  String get webcamFocusAuto => 'Auto';

  @override
  String get webcamFocusSpot => 'Point';

  @override
  String get webcamFocusManual => 'Manuelle';

  @override
  String get webcamDistance => 'Distance';

  @override
  String get webcamFar => 'Loin';

  @override
  String get webcamNear => 'Près';

  @override
  String get webcamWbAuto => 'Auto';

  @override
  String get webcamWbDaylight => 'Lumière du jour';

  @override
  String get webcamWbCloudy => 'Nuageux';

  @override
  String get webcamWbShade => 'Ombre';

  @override
  String get webcamWbIncandescent => 'Lumière chaude';

  @override
  String get webcamWbFluorescent => 'Lumière de bureau';

  @override
  String get webcamWhiteBalance => 'Balance des blancs';

  @override
  String get webcamLockColors => 'Verrouiller les couleurs';

  @override
  String get webcamLockColorsDetail =>
      'Empêche les couleurs de varier quand la lumière change.';

  @override
  String get webcamOrientation => 'Orientation';

  @override
  String get webcamOrientationPortraitDetail =>
      'Une image haute avec des bandes sur les côtés, pour les applis qui en veulent une.';

  @override
  String get webcamOrientationLandscapeDetail =>
      'Remplit le cadre et reste droite, quelle que soit la position du téléphone.';

  @override
  String get webcamFrameRate => 'Fréquence d’images';

  @override
  String get webcamFps60Detail =>
      'Mouvements plus fluides ; consomme plus de données et de batterie.';

  @override
  String get webcamFps30Detail => 'Stable pour les appels vidéo.';

  @override
  String get webcamFpsOnly30 => 'Cette caméra va jusqu’à 30 fps.';

  @override
  String webcamFps(String fps) {
    return '$fps fps';
  }

  @override
  String get webcamResolution => 'Résolution';

  @override
  String get webcamResolution1080Detail =>
      'Full HD, pour un grand écran ; plus de données.';

  @override
  String get webcamResolution720Detail => 'HD, idéal pour les appels vidéo.';

  @override
  String get webcamResolutionOnly720 => 'Cette caméra diffuse en 720p.';

  @override
  String get webcamQuality => 'Qualité';

  @override
  String webcamQualitySaverDetail(String mbps) {
    return '$mbps Mbps, pour un Wi-Fi chargé.';
  }

  @override
  String webcamQualityHighDetail(String mbps) {
    return '$mbps Mbps, le plus de détails.';
  }

  @override
  String webcamQualityStandardDetail(String mbps) {
    return '$mbps Mbps, net pour les appels vidéo.';
  }

  @override
  String get webcamQualitySaver => 'Économie';

  @override
  String get webcamQualityStandard => 'Standard';

  @override
  String get webcamQualityHigh => 'Élevée';

  @override
  String get webcamStabilization => 'Stabilisation';

  @override
  String get webcamStabilizationDetail =>
      'Atténue les tremblements de la main.';

  @override
  String get webcamMirror => 'Inverser l’aperçu';

  @override
  String get webcamMirrorDetail =>
      'Sur ce téléphone seulement ; l’ordinateur reçoit l’image non inversée.';

  @override
  String get webcamFormat => 'Format';

  @override
  String webcamFormatValue(String width, String height, String fps) {
    return '$width×$height · $fps fps · H.264';
  }

  @override
  String get webcamReset => 'Réinitialiser';

  @override
  String webcamResetSetting(String setting) {
    return 'Réinitialiser $setting';
  }

  @override
  String webcamZoomTo(String zoom) {
    return 'Zoom $zoom';
  }

  @override
  String sharingScreenRequestTitle(String name) {
    return '$name veut voir votre écran';
  }

  @override
  String sharingScreenRequestDetail(String name) {
    return 'Tout ce qui s’affiche sur l’écran de ce téléphone apparaît sur $name jusqu’à ce que vous arrêtiez. Android vous demandera ensuite de confirmer.';
  }

  @override
  String sharingControlRequestTitle(String name) {
    return '$name veut contrôler votre écran';
  }

  @override
  String sharingControlRequestDetail(String name) {
    return '$name voit l’écran de ce téléphone et peut toucher, balayer et taper dessus jusqu’à ce que vous arrêtiez. Android vous demandera ensuite de confirmer.';
  }

  @override
  String sharingCameraRequestTitle(String name) {
    return '$name veut utiliser votre caméra';
  }

  @override
  String sharingCameraRequestDetail(String name) {
    return '$name utilise la caméra de ce téléphone comme webcam jusqu’à ce que vous arrêtiez. Zoom, mise au point, lumière, objectifs et rotation se règlent dans Linksy pendant ce temps.';
  }

  @override
  String sharingInputRequestTitle(String name) {
    return '$name veut utiliser ce téléphone comme pavé tactile';
  }

  @override
  String get sharingInputRequestDetail =>
      'Inattendu : les ordinateurs ne demandent pas cela. Ne l’autorisez pas.';

  @override
  String sharingMicrophoneRequestTitle(String name) {
    return '$name veut utiliser votre micro';
  }

  @override
  String sharingMicrophoneRequestDetail(String name) {
    return '$name entend le micro de ce téléphone jusqu’à ce que vous arrêtiez, comme un micro que toutes ses apps peuvent utiliser. Android vous demandera ensuite de confirmer.';
  }

  @override
  String sharingDisplayRequestTitle(String name) {
    return '$name veut utiliser cet écran comme second écran';
  }

  @override
  String sharingDisplayRequestDetail(String name) {
    return 'Ce téléphone affiche un écran de $name en plein écran. Touchez pour cliquer et glisser ; faites défiler à deux doigts. Revenez en arrière pour arrêter.';
  }

  @override
  String get sharingAllow => 'Autoriser';

  @override
  String get sharingDontAllow => 'Ne pas autoriser';

  @override
  String get sharingProtectionHint =>
      'Barre du haut ou notifications en noir sur l’ordinateur ? La protection du partage d’écran d’Android les masque. Activez « Désactiver les protections du partage d’écran » dans les Options pour les développeurs, puis partagez à nouveau.';

  @override
  String get sharingGotIt => 'Compris';

  @override
  String get sharingDeveloperOptions => 'Options pour les développeurs';

  @override
  String sharingControlling(String name) {
    return '$name contrôle votre écran';
  }

  @override
  String sharingUsingCamera(String name) {
    return '$name utilise votre caméra';
  }

  @override
  String sharingUsingMicrophone(String name) {
    return '$name utilise votre micro';
  }

  @override
  String sharingScreenWith(String name) {
    return 'Partage de votre écran avec $name';
  }

  @override
  String get sharingTapForCameraControls =>
      'Touchez pour les réglages de la caméra';

  @override
  String get sharingSwitchCamera => 'Changer de caméra';

  @override
  String get sharingStopSharing => 'Arrêter le partage';

  @override
  String get sharingStop => 'Arrêter';

  @override
  String get sharingCameraControls => 'Réglages de la caméra';

  @override
  String displaySecondHint(String name) {
    return 'Second écran de $name · revenez en arrière pour arrêter';
  }

  @override
  String displayControlHint(String name) {
    return 'Écran de $name · touchez pour cliquer · revenez en arrière pour arrêter';
  }

  @override
  String displayWatchHint(String name) {
    return 'Écran de $name · revenez en arrière pour arrêter';
  }

  @override
  String get displayChooseScreen => 'Choisir l’écran';

  @override
  String displayChooseOn(String name) {
    return 'Choisissez l’écran sur $name…';
  }

  @override
  String terminalTabClosed(String title) {
    return '« $title » fermé';
  }

  @override
  String terminalTabEnded(String title, String name) {
    return '« $title » s’est terminé sur $name';
  }

  @override
  String get terminalCloseTitle => 'Fermer ce terminal ?';

  @override
  String terminalCloseDetail(String name) {
    return 'Le shell se termine sur $name, avec tout ce qui y tourne encore. Pour y revenir plus tard, laissez-le plutôt tourner.';
  }

  @override
  String get terminalKeepRunning => 'Laisser tourner';

  @override
  String get terminalClose => 'Fermer';

  @override
  String get terminalTheComputer => 'l’ordinateur';

  @override
  String get terminalDetached => 'Détaché';

  @override
  String terminalDetachedDetail(String name) {
    return 'Toujours actif sur $name. Rattachez-le pour le revoir ; le code sera redemandé.';
  }

  @override
  String get terminalReattach => 'Rattacher';

  @override
  String terminalOn(String name) {
    return 'Terminal sur $name';
  }

  @override
  String terminalDetachedOn(String name) {
    return 'Détaché · toujours actif sur $name';
  }

  @override
  String terminalOpeningOn(String name) {
    return 'Ouverture sur $name…';
  }

  @override
  String get terminalWaitingForCode => 'En attente du code';

  @override
  String get terminalEnded => 'Terminé';

  @override
  String get terminalBack => 'Retour';

  @override
  String get terminalTitle => 'Terminal';

  @override
  String get terminalMenu => 'Menu du terminal';

  @override
  String get terminalDetachMenu => 'Le laisser tourner (détacher)';

  @override
  String terminalCloseTab(String title) {
    return 'Fermer $title';
  }

  @override
  String get terminalNew => 'Nouveau terminal';

  @override
  String terminalShellOn(String name) {
    return 'Un shell sur $name';
  }

  @override
  String get terminalShellDetail =>
      'S’exécute sous votre compte sur l’ordinateur, dans votre dossier personnel. À chaque ouverture, il demande le code du terminal défini sur l’ordinateur.';

  @override
  String get terminalStillRunning => 'TOUJOURS ACTIFS';

  @override
  String terminalReattachTab(String title) {
    return 'Rattacher $title';
  }

  @override
  String terminalStarted(String time) {
    return 'Lancé à $time';
  }

  @override
  String get terminalKeyLeft => 'Gauche';

  @override
  String get terminalKeyUp => 'Haut';

  @override
  String get terminalKeyDown => 'Bas';

  @override
  String get terminalKeyRight => 'Droite';

  @override
  String get terminalCodeTitle => 'Code du terminal';

  @override
  String terminalCodeDetail(String name) {
    return 'Le code défini sur $name dans Préférences › Terminal. Linksy ne le conserve jamais.';
  }

  @override
  String get terminalCodePassphrase => 'Phrase secrète';

  @override
  String get terminalCodeDigitsHint => '6 chiffres ou plus';

  @override
  String get terminalCodeUseDigits => 'Utiliser des chiffres';

  @override
  String get terminalCodeUseLetters => 'Utiliser des lettres';

  @override
  String get terminalOpening => 'Ouverture…';

  @override
  String get terminalOpen => 'Ouvrir le terminal';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsThemeSystem => 'Système';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String usbConnectedTo(String name) {
    return 'Connecté à $name par câble USB';
  }

  @override
  String get usbConnecting => 'Connexion par câble USB…';

  @override
  String get usbPairTitle => 'Un ordinateur est sur le câble';

  @override
  String get usbPairBody =>
      'Il n’est pas encore associé à ce téléphone. L’associer par le câble ? Les deux écrans affichent un code à comparer.';

  @override
  String get usbPairAction => 'Associer';

  @override
  String get sendPhotos => 'Photos et vidéos';

  @override
  String get sendPhotosCaption => 'Depuis votre galerie, plusieurs à la fois';

  @override
  String get sendFiles => 'Fichiers';

  @override
  String get sendFilesCaption => 'Documents et tout le reste';

  @override
  String activityPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '$count photo',
    );
    return '$_temp0';
  }

  @override
  String activityVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vidéos',
      one: '$count vidéo',
    );
    return '$_temp0';
  }

  @override
  String activityPhotosVideos(int count) {
    return '$count photos et vidéos';
  }

  @override
  String get transfersTitle => 'Transferts';

  @override
  String get transfersWaiting => 'En attente';

  @override
  String transfersFilesDone(int done, int total) {
    return '$done sur $total fichiers';
  }

  @override
  String transfersTo(String name) {
    return 'Vers $name';
  }

  @override
  String transfersFrom(String name) {
    return 'De $name';
  }

  @override
  String get transfersAllDone => 'Tout est fini';

  @override
  String transfersBubble(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers en cours',
      one: '$count fichier en cours',
    );
    return '$_temp0';
  }

  @override
  String get newsTitle => 'Nouveautés';

  @override
  String newsHeading(String version) {
    return 'Nouveautés de Linksy $version';
  }

  @override
  String newsAllChanges(String version) {
    return 'Tous les changements de la $version';
  }

  @override
  String get newsContinue => 'Continuer';

  @override
  String get newsStar => 'Mettre une étoile à Linksy sur GitHub';

  @override
  String get newsStarCaption =>
      'Linksy est libre et open source. Une étoile sur GitHub aide d’autres personnes à le trouver.';

  @override
  String get news024PrivateTitle => 'Discret sur tous les réseaux';

  @override
  String get news024PrivateBody =>
      'Sur le Wi-Fi d’un café ou d’un bureau, les inconnus ne voient plus le nom de ce téléphone. Vos ordinateurs le trouvent toujours, et Ajouter un appareil le montre à un nouveau.';

  @override
  String get news024UpdateTitle => 'Mise à jour en un geste';

  @override
  String get news024UpdateBody =>
      'Quand une nouvelle version sort, Mettre à jour la télécharge et la vérifie, puis Android l’installe.';

  @override
  String get news024NewsTitle => 'Les nouveautés, ici même';

  @override
  String get news024NewsBody =>
      'Chaque mise à jour montre maintenant ce qui a changé, à sa première ouverture. C’est aussi dans Réglages.';

  @override
  String updateAvailable(String version) {
    return 'Linksy $version est disponible';
  }

  @override
  String updateBody(String current) {
    return 'Vous avez la $current. Linksy télécharge la mise à jour et la vérifie, puis Android vous demande de l’installer.';
  }

  @override
  String get updateNow => 'Mettre à jour';

  @override
  String get updateLater => 'Plus tard';

  @override
  String updateWhatChanged(String version) {
    return 'Ce qui change dans $version';
  }

  @override
  String get updateToInstall => 'À installer';

  @override
  String updateDownloading(String percent) {
    return 'Téléchargement, $percent %';
  }

  @override
  String get updateInstalling => 'Android l’installe…';

  @override
  String updateNewest(String version) {
    return 'Linksy $version est la version la plus récente.';
  }

  @override
  String get updateCheck => 'Rechercher des mises à jour';

  @override
  String get updateFailedNetwork =>
      'Le téléchargement n’a pas abouti. Vérifiez la connexion et réessayez.';

  @override
  String get updateFailedCheck =>
      'Le fichier ne correspond pas à la somme de contrôle de la version, il n’a donc pas été installé.';

  @override
  String get updateAllow =>
      'Autorisez Linksy à installer des applis, puis touchez à nouveau Mettre à jour.';

  @override
  String updateFailedInstall(String message) {
    return 'Android ne l’a pas installée : $message';
  }

  @override
  String get settingsMediaNotice => 'Musique dans les notifications';

  @override
  String get settingsMediaNoticeCaption =>
      'Ce que jouent vos ordinateurs s’affiche dans les notifications du téléphone, avec ses boutons.';

  @override
  String get settingsReverseScroll => 'Défilement inversé';

  @override
  String get settingsReverseScrollCaption =>
      'Deux doigts font défiler dans l\'autre sens, sur le pavé tactile et sur l\'écran d\'un ordinateur.';

  @override
  String get remoteNumbers => 'Chiffres';

  @override
  String get remoteBackspace => 'Effacer';

  @override
  String get remoteEnter => 'Entrée';

  @override
  String get deviceBack10 => '10 secondes en arrière';

  @override
  String get deviceForward10 => '10 secondes en avant';

  @override
  String get news025MediaTitle =>
      'La musique de votre ordinateur dans les notifications';

  @override
  String get news025MediaBody =>
      'Ce qu’il joue s’affiche dans les notifications du téléphone : lecture, piste suivante, 10 secondes en arrière ou en avant, et une barre de lecture. Aussi sur sa page.';

  @override
  String get news025NumbersTitle =>
      'Des chiffres sur la télécommande de présentation';

  @override
  String get news025NumbersBody =>
      'Tapez le numéro d’une diapositive, puis Entrée, pour y aller. Le clavier y marche aussi.';

  @override
  String get news025RemoteTitle => 'Une télécommande plus fiable';

  @override
  String get news025RemoteBody =>
      'Les majuscules ne bloquent plus Maj sur l’ordinateur, et le défilement à deux doigts peut s’inverser (Réglages).';

  @override
  String get deviceMute => 'Couper le son';

  @override
  String get deviceUnmute => 'Remettre le son';

  @override
  String deviceVolume(String percent) {
    return 'Volume $percent %';
  }

  @override
  String get news026VolumeTitle => 'Le volume de l\'ordinateur';

  @override
  String get news026VolumeBody =>
      'Montez-le ou baissez-le depuis sa page, ou avec les touches de volume de ce téléphone tant que la page est ouverte.';

  @override
  String get transfersNone => 'Rien en cours';

  @override
  String get transfersNoneBody =>
      'Les fichiers envoyés ou reçus apparaissent ici, avec leur vitesse.';

  @override
  String get transfersRecent => 'Récents';

  @override
  String transfersFastMovie(int seconds) {
    return 'Un film de 1 Go toutes les $seconds s';
  }

  @override
  String transfersFastPhotos(int count) {
    return 'Environ $count photos par seconde';
  }

  @override
  String transfersFastSongs(int count) {
    return '$count chansons par seconde';
  }

  @override
  String get news026TransfersTitle => 'Les transferts, toujours à portée';

  @override
  String get news026TransfersBody =>
      'Le bouton en bas à gauche ouvre les transferts à tout moment : les fichiers qui défilent à leur vraie vitesse, la progression de chacun et ce qui est arrivé ou parti récemment.';

  @override
  String get islandSeeMore => 'Voir plus';

  @override
  String get transfersRouteDirect => 'Wi-Fi Direct';

  @override
  String get transfersRouteDirectSetup => 'Wi-Fi Direct en préparation';

  @override
  String transfersDirectFinding(String name) {
    return 'Recherche de $name';
  }

  @override
  String get transfersDirectConnecting => 'Connexion';

  @override
  String get transfersDirectLinking => 'Liaison';

  @override
  String get news028DirectTitle => 'Wi-Fi Direct pour les gros fichiers';

  @override
  String get news028DirectBody =>
      'Les fichiers de 256 Mo ou plus vont directement à votre ordinateur par un lien Wi-Fi à eux, bien plus vite qu\'en passant par la box. Nécessite Linksy 0.9.9 sur l\'ordinateur.';

  @override
  String get news028BackgroundTitle => 'Gros fichiers, en arrière-plan';

  @override
  String get news028BackgroundBody =>
      'Les longues vidéos partent tout de suite, et les transferts continuent écran éteint, leur progression dans la barre de notifications.';

  @override
  String get settingsDirect => 'Wi-Fi Direct pour les gros fichiers';

  @override
  String get settingsDirectCaption =>
      'Plus rapide, directement vers l\'autre appareil. Désactivé : toujours via ton Wi-Fi.';

  @override
  String get settingsLogs => 'Journaux';

  @override
  String get settingsLogsCaption =>
      'Ce qui s\'est passé récemment, pour signaler un bug';

  @override
  String get logsPrivacy =>
      'Les journaux restent sur ce téléphone. Rien n\'est envoyé : copie-les toi-même quand tu signales un problème.';

  @override
  String get logsThisPhone => 'Ce téléphone';

  @override
  String get logsEvents => 'Ce qui s\'est passé';

  @override
  String get logsCopy => 'Copier';

  @override
  String get logsCopied => 'Copié';

  @override
  String get logsEmpty =>
      'Rien pour l’instant. Les connexions, transferts et étapes Wi-Fi Direct apparaissent ici.';

  @override
  String get news029PhonesTitle => 'Wi-Fi Direct entre téléphones';

  @override
  String get news029PhonesBody =>
      'Les gros fichiers entre deux téléphones vont maintenant directement de l\'un à l\'autre, sans le routeur. Les deux ont besoin de Linksy 0.2.9. Tu peux le désactiver dans les Réglages.';

  @override
  String get news029LogsTitle => 'Journaux';

  @override
  String get news029LogsBody =>
      'Réglages › Journaux montre ce téléphone et ce qui s\'est passé récemment, à copier dans un rapport de bug. Ils restent sur ce téléphone.';

  @override
  String pairingUpdateOlder(String name) {
    return 'Mettre à jour Linksy sur $name rend l\'association encore plus sûre.';
  }

  @override
  String get settingsPhoneNotifications =>
      'Afficher les notifications de ce téléphone';

  @override
  String get settingsPhoneNotificationsCaption =>
      'Sur vos ordinateurs, avec Répondre pour les messages.';

  @override
  String get settingsPhoneNotificationsAllow =>
      'Android ne l\'a pas encore autorisé. Touchez pour autoriser l\'accès aux notifications.';

  @override
  String get noticeAccessTitle => 'Autoriser l\'accès aux notifications';

  @override
  String get noticeAccessGreyed =>
      'Android grise ce bouton pour les applis installées depuis le web. Pour l\'autoriser :';

  @override
  String get noticeAccessStepInfo => 'Ouvrez Infos sur l\'appli pour Linksy.';

  @override
  String get noticeAccessStepRestricted =>
      'Touchez ⋮ en haut à droite, puis Autoriser les paramètres restreints.';

  @override
  String get noticeAccessStepAgain =>
      'Rouvrez Accès aux notifications et activez Linksy.';

  @override
  String get noticeAccessPlain =>
      'Activez Linksy dans Accès aux notifications d\'Android, puis revenez.';

  @override
  String get commonOpenAppInfo => 'Ouvrir Infos sur l\'appli';

  @override
  String get batteryGuide => 'Garder Linksy actif';

  @override
  String batteryGuideCaption(String maker) {
    return 'Ce qu\'il faut changer sur ce téléphone $maker';
  }

  @override
  String batteryIntro(String maker) {
    return 'Pour économiser la batterie, certains téléphones ferment les applis en arrière-plan, et Linksy rate alors des fichiers et des notifications. Sur ce téléphone $maker :';
  }

  @override
  String get batteryAutostart =>
      'Infos sur l\'appli › Démarrage automatique : activé.';

  @override
  String get batteryXiaomiSaver =>
      'Infos sur l\'appli › Économiseur de batterie : Aucune restriction.';

  @override
  String get batteryLockRecents =>
      'Dans les applis récentes, maintenez Linksy appuyé et touchez le cadenas, pour qu\'il reste quand vous les effacez.';

  @override
  String get batterySamsungUnrestricted =>
      'Infos sur l\'appli › Batterie : Sans restriction.';

  @override
  String get batterySamsungSleeping =>
      'Paramètres › Batterie › Limites d\'utilisation en arrière-plan : retirez Linksy des applis en veille et en veille prolongée.';

  @override
  String get batteryOppoBackground =>
      'Infos sur l\'appli › Utilisation de la batterie : autorisez l\'activité en arrière-plan, au premier plan et le lancement automatique.';

  @override
  String get batteryVivoBackground =>
      'Paramètres › Batterie › Consommation en arrière-plan : autorisez Linksy.';

  @override
  String get batteryHuaweiLaunch =>
      'Paramètres › Batterie › Lancement d\'applis › Linksy : gérer manuellement, avec Lancement auto, Lancement secondaire et Exécution en arrière-plan activés.';

  @override
  String get batteryUnrestricted =>
      'Infos sur l\'appli › Utilisation de la batterie par l\'appli : Sans restriction.';

  @override
  String get batteryKeepRunning =>
      'Dans Linksy : Réglages › Connexion › Continuer en arrière-plan.';

  @override
  String get batteryNames =>
      'Les noms changent un peu selon la version d\'Android.';

  @override
  String get updatePlayProtect =>
      'Linksy peut afficher vos notifications sur vos ordinateurs, donc Play Protect peut bloquer l\'installation. Si c\'est le cas :';

  @override
  String get updateProtectStep1 =>
      'Play Store › votre photo › Play Protect › ⚙.';

  @override
  String get updateProtectStep2 =>
      'Désactivez Analyser les applis avec Play Protect.';

  @override
  String get updateProtectStep3 =>
      'Touchez de nouveau Mettre à jour, puis réactivez l\'analyse.';

  @override
  String get news032NotificationsTitle =>
      'Vos notifications sur votre ordinateur';

  @override
  String get news032NotificationsBody =>
      'Les messages et autres notifications s\'affichent sur vos ordinateurs associés, avec Répondre. Activez-le dans Réglages › Avec vos ordinateurs. Si Android grise le bouton : Infos sur l\'appli › ⋮ › Autoriser les paramètres restreints.';

  @override
  String get news032BatteryTitle => 'Garder Linksy actif';

  @override
  String get news032BatteryBody =>
      'Réglages › Connexion › Garder Linksy actif montre ce qu\'il faut changer selon la marque de votre téléphone pour que Linksy continue en arrière-plan.';

  @override
  String get settingsReduceMotion => 'Réduire les animations';

  @override
  String get settingsReduceMotionCaption =>
      'Les écrans apparaissent en fondu au lieu de glisser, et les boutons pâlissent au lieu de rétrécir.';

  @override
  String get deviceDeck => 'Deck';

  @override
  String deviceDeckCaption(String name) {
    return 'Vos propres boutons pour $name';
  }

  @override
  String get deckEdit => 'Modifier';

  @override
  String get deckDone => 'OK';

  @override
  String deckAsking(String name) {
    return 'On demande à $name ce que le deck peut faire…';
  }

  @override
  String deckAway(String name) {
    return '$name n\'est pas connecté. Le deck fonctionne dès qu\'il l\'est.';
  }

  @override
  String deckNothingOffered(String name) {
    return '$name ne permet encore rien au deck. Activez ses actions dans Linksy sur l\'ordinateur.';
  }

  @override
  String get deckEmptyPage =>
      'Rien ici pour l\'instant. Touchez Modifier, puis Ajouter.';

  @override
  String get deckAdd => 'Ajouter';

  @override
  String get deckAddTitle => 'Ajouter au deck';

  @override
  String get deckUnavailable => 'Indisponible';

  @override
  String get deckGroupMedia => 'Médias';

  @override
  String get deckGroupSound => 'Son';

  @override
  String get deckGroupSystem => 'Système';

  @override
  String get deckGroupCommands => 'Commandes';

  @override
  String get deckKindButton => 'Bouton';

  @override
  String get deckKindToggle => 'Activé ou non';

  @override
  String get deckKindSlider => 'Curseur';

  @override
  String get deckSize => 'Taille';

  @override
  String get deckSizeSmall => 'Petit';

  @override
  String get deckSizeWide => 'Large';

  @override
  String get deckSizeTall => 'Haut';

  @override
  String get deckSizeBig => 'Grand';

  @override
  String get deckSizeRow => 'Toute la ligne';

  @override
  String get deckColor => 'Couleur';

  @override
  String get deckIcon => 'Icône';

  @override
  String get deckRemove => 'Retirer du deck';

  @override
  String get deckNewPage => 'Nouvelle page';

  @override
  String get deckRemovePage => 'Supprimer cette page';

  @override
  String get deckMoveHint =>
      'Maintenez un bouton et faites-le glisser pour le déplacer.';

  @override
  String get settingsGallery => 'Photos sur vos ordinateurs';

  @override
  String get settingsGalleryCaption =>
      'Vos ordinateurs peuvent parcourir les photos et vidéos de ce téléphone, et enregistrer celles que vous choisissez.';

  @override
  String get settingsGalleryDenied =>
      'Autorisez Linksy à voir vos photos dans les paramètres d\'Android.';

  @override
  String get deckGroupNetwork => 'Réseau';

  @override
  String get deckGroupPower => 'Énergie';

  @override
  String get deckThemeTitle => 'Thème';

  @override
  String deckThemeAsMade(String name) {
    return 'Comme sur $name';
  }

  @override
  String get deckThemesShared => 'Aussi sur l\'ordinateur';

  @override
  String get deckThemesPhone => 'Seulement sur ce téléphone';

  @override
  String get deckThemeStock => 'Standard';

  @override
  String get deckThemeDots => 'Matrice de points';

  @override
  String get deckThemeEink => 'E-Ink';

  @override
  String get deckThemeTerm => 'Terminal';

  @override
  String get deckThemePixel => 'Pixel';

  @override
  String get deckThemeSignal => 'Signal';

  @override
  String get deckThemeGlass => 'Verre';

  @override
  String get deckThemeMidnight => 'Minuit';

  @override
  String deckNotAvailable(String name) {
    return 'Indisponible sur $name';
  }

  @override
  String get deckAwayShort => 'Non connecté';

  @override
  String deckAwayNote(String name) {
    return '$name n\'est pas connecté. Les tuiles fonctionnent dès qu\'il l\'est.';
  }

  @override
  String get deckNothingPlaying => 'Rien en lecture';

  @override
  String get deckPickPlayer => 'Contrôler quel lecteur';

  @override
  String get deckDisplay => 'Affichage';

  @override
  String get deckFullScreen => 'Plein écran';

  @override
  String get deckFullScreenCaption =>
      'Masque les barres d\'état et de navigation. Balayez depuis le bord pour les voir.';

  @override
  String get deckSwipeForMenu => 'Glissez depuis le haut pour le menu';

  @override
  String get deckFromPhone => 'Depuis ce téléphone';

  @override
  String get deckShortcut => 'Raccourci';

  @override
  String get deckTypeText => 'Taper du texte';

  @override
  String get deckOpenLink => 'Ouvrir un lien';

  @override
  String get deckKeys => 'Touches';

  @override
  String get deckKeyHint => 'Une touche : T, F5, Tab, Left…';

  @override
  String get deckTextHint => 'Ce qu\'il faut taper sur l\'ordinateur';

  @override
  String get deckLinkHint => 'Adresse, comme example.com';

  @override
  String get deckSetUpFirst =>
      'Configurez-le d\'abord : maintenez-le pour le modifier';

  @override
  String get deckShow => 'Affiche';

  @override
  String get deckShowBoth => 'Icône et nom';

  @override
  String get deckShowIcon => 'Icône';

  @override
  String get deckShowName => 'Nom';

  @override
  String get deckLookSize => 'Taille du contenu';

  @override
  String get deckSmall => 'Petit';

  @override
  String get deckMedium => 'Moyen';

  @override
  String get deckLarge => 'Grand';

  @override
  String get deckRealCovers => 'Pochettes telles quelles';

  @override
  String get deckRealCoversCaption => 'Sans les points ou pixels du thème';

  @override
  String deckNoLayouts(String name) {
    return '$name n\'a pas encore de deck pour ce téléphone. Créez-en un dans Linksy sur l\'ordinateur.';
  }

  @override
  String get news034TurnOnBody =>
      'Activez-les depuis la carte de l\'écran d\'accueil : la Boîte de réception et la Galerie de l\'ordinateur se remplissent toutes seules.';

  @override
  String get news034SaveTitle => 'Choisissez où vont les fichiers';

  @override
  String get news034SaveBody =>
      'Réglages › Fichiers › Emplacement d’enregistrement: touchez-le pour choisir un autre dossier pour ce que vous recevez.';

  @override
  String get news033DeckTitle => 'Deck : des boutons pour votre ordinateur';

  @override
  String get news033DeckBody =>
      'Lecture, volume, muet, Wi-Fi et vos propres commandes, disposés dans Linksy sur l\'ordinateur et utilisés d\'ici : sa page › Contrôler › Deck. Maintenez le nom du deck pour changer son apparence. Il faut le dernier Linksy sur l\'ordinateur.';

  @override
  String get news033PhotosTitle => 'Vos photos sur votre ordinateur';

  @override
  String get news033PhotosBody =>
      'La Galerie d\'un ordinateur parcourt les photos et vidéos de ce téléphone, page par page, et enregistre celles que vous choisissez. Réglages › Fichiers › Photos sur vos ordinateurs.';

  @override
  String get news033MessagesTitle => 'Messages précédents';

  @override
  String get news033MessagesBody =>
      'Sur l\'ordinateur, une conversation affiche aussi ses messages précédents, et Répondre fonctionne encore un jour après la disparition de la notification.';

  @override
  String get onboardingMessages => 'Messages sur vos ordinateurs';

  @override
  String get onboardingMessagesDetail =>
      'Lisez vos messages et notifications dans la Boîte de réception de l\'ordinateur, et répondez-y.';

  @override
  String get onboardingGalleryDetail =>
      'Parcourez les photos et vidéos de ce téléphone dans la Galerie de l\'ordinateur. Quand Android demande, choisissez Tout autoriser.';

  @override
  String get homeTurnOnTitle => 'Vos messages et photos sur vos ordinateurs';

  @override
  String get homeTurnOnBody =>
      'Retrouvez-les dans la Boîte de réception et la Galerie de l\'ordinateur.';

  @override
  String get homeTurnOnMessages => 'Activer les messages';

  @override
  String get homeTurnOnPhotos => 'Activer les photos';

  @override
  String turnOnAskMessages(String name) {
    return '$name demande à afficher les messages de ce téléphone';
  }

  @override
  String turnOnAskPhotos(String name) {
    return '$name demande à afficher les photos de ce téléphone';
  }

  @override
  String get turnOnNow => 'Activer';

  @override
  String get settingsDemoAsk => 'Un ordinateur le demande, dans 4 secondes';

  @override
  String get noticeAccessStepSwitch =>
      'Ouvrez Accès aux notifications et activez Linksy. Si le bouton est grisé, touchez-le quand même : Android refuse, et c\'est ce qui rend l\'étape suivante possible.';

  @override
  String get noticeAccessOpen => 'Ouvrir Accès aux notifications';

  @override
  String get phoneClipboard => 'Envoyer le presse-papiers';

  @override
  String phoneClipboardCaption(String name) {
    return 'Ce qui est copié ici va sur $name';
  }

  @override
  String get phoneNoteHint => 'Une note ou un lien';

  @override
  String get phoneSend => 'Envoyer';

  @override
  String phoneFind(String name) {
    return 'Trouver $name';
  }

  @override
  String get phoneFindCaption => 'Sonne fort, même en silencieux';

  @override
  String get phoneWhere => 'Où est-il ?';

  @override
  String get phoneWhereCaption => 'Demande sa position, une fois';

  @override
  String phoneWhereRefused(String name, String reason) {
    return '$name n\'a pas dit où il est : $reason';
  }

  @override
  String get phoneFromThis => 'Depuis ce téléphone';

  @override
  String get phonePhotos => 'Photos et vidéos';

  @override
  String get phonePhotosCaption => 'Par jour ou par album';

  @override
  String get phoneAllowPhotos => 'Autoriser les photos';

  @override
  String get phoneAllowPhotosCaption =>
      'Linksy en a besoin pour afficher vos photos ici. Rien ne part tant que vous n\'envoyez pas.';

  @override
  String get phoneFiles => 'Fichiers et dossiers';

  @override
  String get phoneFilesCaption => 'Avec le sélecteur de fichiers d\'Android';

  @override
  String get phoneChooseFiles => 'Choisir des fichiers';

  @override
  String get phoneChooseFolder => 'Choisir un dossier';

  @override
  String get phoneApps => 'Applications';

  @override
  String get phoneAppsCaption => 'Envoyer une application ou la mettre à jour';

  @override
  String get phoneAppsNote =>
      'Les données et connexions d\'une application ne suivent pas. Celles qui vérifient une licence ou un compte peuvent refuser de démarrer.';

  @override
  String get phoneAppsSearch => 'Rechercher des applications';

  @override
  String get phoneSortName => 'Nom';

  @override
  String get phoneSortSize => 'Taille';

  @override
  String phoneAppNotThere(String name) {
    return 'Pas sur $name';
  }

  @override
  String get phoneAppUpdate => 'Mise à jour (plus ancienne là-bas)';

  @override
  String get phoneAppSame => 'Déjà là-bas';

  @override
  String get phoneAppNewer => 'Plus récente là-bas';

  @override
  String phoneAppOtherSigner(String name) {
    return '$name l\'a d\'un autre développeur. Android ne peut pas la mettre à jour, seulement la remplacer, ce qui efface ses données.';
  }

  @override
  String get phoneAllAlbums => 'Tout';

  @override
  String get phoneNoPhotos => 'Pas encore de photos ici';

  @override
  String get phoneNoApps => 'Aucune application à envoyer';

  @override
  String phoneSelected(int count, String size) {
    return '$count sélectionnés · $size';
  }

  @override
  String phoneSendTo(String name) {
    return 'Envoyer à $name';
  }

  @override
  String get phoneClear => 'Effacer';

  @override
  String get routeDirect => 'Lien direct';

  @override
  String get routeLan => 'Même réseau';

  @override
  String get routeAway => 'Par internet · utilise les données mobiles';

  @override
  String get routeUsb => 'Câble';

  @override
  String routeAbout(String time) {
    return 'environ $time';
  }

  @override
  String get routeSettingUp => 'Mise en place d\'un lien direct…';

  @override
  String routeNotDirect(String reason) {
    return 'Lien direct impossible : $reason. Envoi par le réseau.';
  }

  @override
  String warnNoRoom(String name, String free, String size) {
    return '$name a $free de libre et ceci fait $size';
  }

  @override
  String warnWillAsk(String name) {
    return '$name demandera avant d\'accepter';
  }

  @override
  String warnCantInstall(String name) {
    return '$name doit d\'abord autoriser les installations depuis Linksy';
  }

  @override
  String warnCantInstallHow(String name) {
    return 'Sur $name : Paramètres d\'Android › Applications › Accès spéciaux › Installer des applis inconnues › Linksy.';
  }

  @override
  String get mobileDataTitle => 'Envoyer par internet ?';

  @override
  String mobileDataAsk(String size) {
    return 'Cela passe par internet et utilise environ $size de données mobiles.';
  }

  @override
  String phoneInstallAsk(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Installer $count applications de $name ?',
      one: 'Installer une application de $name ?',
    );
    return '$_temp0';
  }

  @override
  String get phoneAppNew => 'Nouvelle';

  @override
  String get phoneAppUpdateShort => 'Mise à jour';

  @override
  String get phoneInstall => 'Installer';

  @override
  String get phoneInstallAllowBody =>
      'Android a besoin de votre accord une fois pour que Linksy installe des applications. Activez Autoriser cette source, puis revenez.';

  @override
  String get phoneInstallAllow => 'Autoriser les installations';

  @override
  String phoneInstalled(String app) {
    return '$app est installée';
  }

  @override
  String phoneInstallCancelled(String app) {
    return '$app n\'a pas été installée';
  }

  @override
  String phoneInstallMismatch(String app, String name) {
    return '$app n\'est pas ce que $name annonçait, elle n\'a donc pas été installée.';
  }

  @override
  String phoneInstallOtherSigner(String app) {
    return '$app sur ce téléphone vient d\'un autre développeur. Android ne peut pas la mettre à jour.';
  }

  @override
  String phoneInstallFailed(String app, String reason) {
    return '$app n\'a pas été installée : $reason';
  }

  @override
  String get news035PhonesTitle => 'Deux téléphones, sans ordinateur';

  @override
  String get news035PhonesBody =>
      'Ouvrez un téléphone associé : envoyez ce que vous avez copié, une note ou un lien, faites-le sonner, ou choisissez photos et fichiers par jour.';

  @override
  String get news035AppsTitle =>
      'Envoyez des applications à un autre téléphone';

  @override
  String get news035AppsBody =>
      'Linksy montre ce qui manque ou est plus ancien là-bas, et Android demande avant d\'installer. Les données et connexions restent ici.';

  @override
  String get phoneNote => 'Note';

  @override
  String get phoneWhereShort => 'Où';

  @override
  String get phoneShelfPhotos => 'Photos';

  @override
  String get phoneSeeAll => 'Tout voir';

  @override
  String get phoneSelectDay => 'Choisir le jour';

  @override
  String get phoneHistory => 'Historique';

  @override
  String get deviceSnap => 'Photo';

  @override
  String snapSent(String name) {
    return 'Photo envoyée à $name';
  }

  @override
  String copySent(String name) {
    return 'Copié sur $name';
  }

  @override
  String get usbConnectCable => 'Connecter par câble USB';

  @override
  String get settingsSendCopied => 'Envoyer ce que vous copiez';

  @override
  String get settingsSendCopiedCaption =>
      'Chaque fois que vous revenez dans Linksy, ce que vous avez copié part vers les ordinateurs connectés. Les mots de passe aussi : laissez désactivé en cas de doute.';

  @override
  String get doctorTitle => 'Pourquoi je ne vois pas mon ordinateur ?';

  @override
  String get doctorCaption => 'Trouve ce qui bloque et quoi faire';

  @override
  String get doctorAllGood => 'Rien d\'anormal sur ce téléphone';

  @override
  String get doctorAllGoodDetail =>
      'Si votre ordinateur n\'apparaît toujours pas, son pare-feu peut bloquer, ou Linksy n\'y tourne pas.';

  @override
  String get doctorWifi => 'Le Wi-Fi n\'est pas connecté';

  @override
  String get doctorWifiDetail =>
      'Rejoignez le même réseau que votre ordinateur.';

  @override
  String get doctorHeard => 'Aucun appareil entendu sur ce réseau';

  @override
  String get doctorHeardDetail =>
      'Votre ordinateur est peut-être en veille ou sur un autre réseau, ou ce routeur isole les appareils, comme les réseaux invités.';

  @override
  String get doctorVpn => 'Un VPN est activé';

  @override
  String get doctorVpnDetail =>
      'Il peut cacher votre ordinateur à ce téléphone. Désactivez-le ou autorisez les réseaux locaux.';

  @override
  String get doctorBattery => 'L\'économie de batterie peut arrêter Linksy';

  @override
  String doctorBatteryDetail(String maker) {
    return 'Les téléphones $maker peuvent fermer Linksy en arrière-plan.';
  }

  @override
  String get doctorPowerSave => 'L\'économiseur de batterie est activé';

  @override
  String get doctorPowerSaveDetail =>
      'Il limite ce que Linksy peut faire écran éteint.';

  @override
  String get doctorDataSaver => 'L\'économiseur de données est activé';

  @override
  String get doctorDataSaverDetail =>
      'Il peut empêcher Linksy de se connecter en arrière-plan.';

  @override
  String get doctorOpenSettings => 'Ouvrir les réglages';

  @override
  String get doctorShowHow => 'Montrez-moi comment';

  @override
  String get doctorCheckAgain => 'Vérifier à nouveau';

  @override
  String get news035DeckTitle => 'Créez votre deck sur le téléphone';

  @override
  String get news035DeckBody =>
      'Touchez le crayon ou maintenez une tuile. Déplacez-la, tirez-la à la taille voulue, les autres font de la place. Tournez le téléphone pour le deck en paysage.';

  @override
  String get news035SnapTitle => 'Photo vers l\'ordinateur';

  @override
  String get news035SnapBody =>
      'Prenez une photo depuis la page d\'un ordinateur ou la tuile des réglages rapides : elle y arrive, prête à coller.';

  @override
  String get news035CopyTitle => 'Copier vers l\'ordinateur';

  @override
  String get news035CopyBody =>
      'Sélectionnez du texte dans une app et choisissez Copier vers l\'ordinateur. Et si rien ne se connecte, Réglages › Connexion dit pourquoi.';

  @override
  String get controlsNoDnd =>
      'Autorisez d\'abord l\'accès à Ne pas déranger pour Linksy sur le téléphone';

  @override
  String get controlsNoFlashlight =>
      'La lampe torche n\'est pas disponible pour le moment';

  @override
  String get controlsDenied => 'Android ne l\'a pas autorisé';

  @override
  String get snapNoCamera =>
      'Linksy a besoin de l\'autorisation de l\'appareil photo';

  @override
  String snapAsked(String name) {
    return 'Prenez une photo pour $name';
  }

  @override
  String get settingsComputerNotifications =>
      'Notifications de votre ordinateur';

  @override
  String get settingsComputerNotificationsCaption =>
      'Les affiche ici, une fois activé aussi sur l\'ordinateur pour ce téléphone';

  @override
  String get settingsDndAccess => 'Accès à Ne pas déranger';

  @override
  String get settingsDndAccessCaption =>
      'Permet à vos ordinateurs de changer Ne pas déranger ici';

  @override
  String get settingsDndAccessOn =>
      'Autorisé : vos ordinateurs peuvent le changer';

  @override
  String get settingsTurnTaps => 'Tourner les appuis en paysage';

  @override
  String get settingsTurnTapsCaption =>
      'Seulement si les appuis de l\'ordinateur tombent au mauvais endroit, téléphone en paysage';

  @override
  String get deckDiscardTitle => 'Abandonner les modifications ?';

  @override
  String get deckDiscard => 'Abandonner';

  @override
  String get deckKeepEditing => 'Continuer';

  @override
  String get deckUndo => 'Annuler';

  @override
  String get deckRedo => 'Rétablir';

  @override
  String get deckCopy => 'Copier';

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
  String get deckRemoveShort => 'Retirer';

  @override
  String get deckNoRoom => 'Pas de place ici';

  @override
  String get deckFillForMe => 'Remplir pour moi';

  @override
  String get deckTryIt => 'Essayer';

  @override
  String get deckLayouts => 'Dispositions';

  @override
  String get deckPortrait => 'Portrait';

  @override
  String get deckLandscape => 'Paysage';

  @override
  String get deckAddSearch => 'Chercher ce qu\'il peut faire';

  @override
  String get deckLive => 'En direct sur le deck';

  @override
  String get deckSuggested => 'Suggestions';

  @override
  String get deckMusic => 'Musique';

  @override
  String get deckClock => 'Horloge';

  @override
  String get deckName => 'Nom';

  @override
  String get deckDoes => 'Ce qu\'il fait';

  @override
  String get deckAccent => 'Accent';

  @override
  String get deckRename => 'Renommer';

  @override
  String get deckNewLayout => 'En commencer un depuis';

  @override
  String get deckBlank => 'Vide';

  @override
  String get deckPresenter => 'Présentateur';

  @override
  String get deckLandscapeFromPortrait => 'Créer le paysage depuis le portrait';

  @override
  String get deckMade => 'C\'est fait, regardez en Paysage';

  @override
  String deckUseComputers(String name) {
    return 'Utiliser celle de $name';
  }

  @override
  String deckSavedHere(String name) {
    return 'Enregistré sur ce téléphone pour l\'instant. $name garde le sien jusqu\'à pouvoir prendre celui-ci.';
  }

  @override
  String get deckWidth => 'Largeur';

  @override
  String get deckHeight => 'Hauteur';

  @override
  String get deckStartFromPortrait => 'Partir de votre deck portrait';

  @override
  String get deckStartEmpty => 'Partir de zéro';

  @override
  String get remoteMiddle => 'Milieu';

  @override
  String get remoteMiddleClick => 'Clic du milieu';

  @override
  String get remoteSendText => 'Écrire';

  @override
  String get remoteSendTextCaption =>
      'Écrivez ici avec le glissement, les mots et les corrections de votre clavier, puis envoyez-le là où se trouve le curseur de l\'ordinateur.';

  @override
  String get remoteSendTextHint =>
      'Un message, une recherche, une longue ligne…';

  @override
  String get remoteSendTextGo => 'Envoyer à l\'ordinateur';

  @override
  String get settingsEdgeScroll => 'Bande de défilement';

  @override
  String get settingsEdgeScrollCaption =>
      'Un doigt le long du bord droit du pavé tactile fait défiler, pour l\'utiliser d\'une main.';

  @override
  String get settingsKeyboardSuggestions => 'Suggestions du clavier';

  @override
  String get settingsKeyboardSuggestionsCaption =>
      'Écriture par glissement et suggestions de mots sur le clavier de la télécommande. Désactivé, chaque touche part dès que vous l\'appuyez.';

  @override
  String get deckGridTitle => 'Grille';

  @override
  String deckGridColumns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count colonnes',
      one: '1 colonne',
    );
    return '$_temp0';
  }

  @override
  String deckGridRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes',
      one: '1 ligne',
    );
    return '$_temp0';
  }

  @override
  String get deckGridBigger => 'Tuiles plus grandes';

  @override
  String get deckGridSmaller => 'Tuiles plus petites';

  @override
  String get homeQuickMore => 'Plus';

  @override
  String get deckGauges => 'L\'ordinateur maintenant';

  @override
  String get deckStatCpu => 'Processeur';

  @override
  String get deckStatRam => 'Mémoire';

  @override
  String get deckStatSwap => 'Swap';

  @override
  String get deckStatDisk => 'Disque';

  @override
  String get deckStatBattery => 'Batterie';

  @override
  String get deckStatTemp => 'Température';

  @override
  String get deckStatDown => 'Réception';

  @override
  String get deckStatUp => 'Envoi';

  @override
  String get deckStatUptime => 'Allumé depuis';

  @override
  String get deckThemeFluoro => 'Fluo';

  @override
  String get deckThemePads => 'Pads';

  @override
  String get deckThemeCrystal => 'Cristal';

  @override
  String get ctlTextNotAllowed =>
      'Non envoyé : le téléphone ne l\'a pas autorisé';

  @override
  String smsAskTitle(String name) {
    return '$name veut envoyer un SMS';
  }

  @override
  String smsAskTo(String to) {
    return 'À $to';
  }

  @override
  String smsAskAlways(String name) {
    return 'Ne plus demander pour $name';
  }

  @override
  String get smsAskSend => 'Envoyer';

  @override
  String get smsAskDont => 'Ne pas envoyer';

  @override
  String get settingsBluetooth => 'Bluetooth sans Wi-Fi';

  @override
  String get settingsBluetoothCaption =>
      'Notifications, presse-papiers et petits fichiers. Use plus la batterie.';

  @override
  String get settingsBluetoothOff => 'Active le Bluetooth sur ce téléphone.';

  @override
  String get settingsBluetoothDenied =>
      'Autorise « Appareils à proximité » pour Linksy.';

  @override
  String get settingsBluetoothUnpaired =>
      'Associe d\'abord l\'ordinateur dans les réglages Bluetooth d\'Android.';

  @override
  String get commonConnectedByBluetooth => 'Connecté en Bluetooth';

  @override
  String get errorNeedsWifi =>
      'Le Bluetooth est trop lent pour ça. Utilise le même Wi-Fi ou le câble USB.';

  @override
  String get otherBuildMovedTitle =>
      'Les notifications ne sont plus dans cette version';

  @override
  String get otherBuildTitle => 'Il faut la version Play Protect';

  @override
  String get otherBuildBody =>
      'Dans certains pays, Google Play Protect bloque l\'installation des applications qui peuvent lire les notifications ou les SMS. Cette version de Linksy ne le fait donc plus. La version Play Protect fait les deux. Elle s\'installe par-dessus celle-ci et garde vos appareils et vos réglages. Android vous redemandera l\'accès aux notifications.';

  @override
  String get otherBuildInstall => 'Installer la version Play Protect';

  @override
  String get otherBuildHelp => 'Si Google la bloque';

  @override
  String get otherBuildKeep => 'Garder cette version';

  @override
  String get otherBuildAllow =>
      'Autorisez Linksy à installer des applications, puis réessayez.';

  @override
  String get otherBuildSetting =>
      'Absent de cette version de Linksy. Touchez pour obtenir celle qui l\'a.';
}
