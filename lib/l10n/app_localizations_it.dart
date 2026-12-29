// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Linksy';

  @override
  String get onboardingWelcome => 'Benvenuto in Linksy';

  @override
  String get onboardingChooseLanguage => 'Scegli la lingua';

  @override
  String get onboardingLanguageHint =>
      'Puoi cambiarla più tardi nelle Impostazioni.';

  @override
  String get onboardingContinue => 'Continua';

  @override
  String get onboardingSetUpTitle => 'Configura Linksy';

  @override
  String get onboardingSetUpSubtitle =>
      'Scegli cosa può fare Linksy. Nulla lascia questo telefono finché non lo decidi tu.';

  @override
  String get onboardingNotifications => 'Notifiche';

  @override
  String get onboardingNotificationsDetail =>
      'File in arrivo, e quando un computer usa lo schermo, la fotocamera o il microfono, con un pulsante per interrompere.';

  @override
  String get onboardingCamera => 'Fotocamera';

  @override
  String get onboardingCameraDetail =>
      'Scansiona i codici QR di associazione e permette a un computer di usarla come webcam, se lo consenti.';

  @override
  String get onboardingAway => 'Fuori casa';

  @override
  String get onboardingAwayDetail =>
      'Raggiungi i tuoi computer via internet quando non sei sulla stessa Wi-Fi. Crittografia end-to-end.';

  @override
  String get onboardingBackground => 'Resta attivo in background';

  @override
  String get onboardingBackgroundDetail =>
      'File e chiamate continuano a funzionare quando Linksy è chiuso. Mostra una notifica discreta.';

  @override
  String get onboardingFolder => 'Condividi una cartella con i computer';

  @override
  String get onboardingFolderDetail =>
      'I tuoi computer possono aprire una cartella a tua scelta nella loro app File.';

  @override
  String get onboardingPhotos => 'Cartella per il backup delle foto';

  @override
  String get onboardingPhotosDetail =>
      'Scegli la cartella della fotocamera per fare il backup delle nuove foto su un computer. Si attiva per ogni computer.';

  @override
  String get onboardingLocate =>
      'Permetti ai computer di localizzare questo telefono';

  @override
  String get onboardingLocateDetail =>
      'Un computer può chiedere dove si trova questo telefono, una volta. Non viene salvato nulla.';

  @override
  String get onboardingAllow => 'Consenti';

  @override
  String get onboardingAllowed => 'Consentito';

  @override
  String get onboardingChooseFolder => 'Scegli';

  @override
  String onboardingFolderChosen(String folder) {
    return '“$folder”';
  }

  @override
  String get onboardingAnytime =>
      'Puoi attivare o disattivare ognuna di queste opzioni quando vuoi nelle Impostazioni.';

  @override
  String get onboardingStart => 'Inizia a usare Linksy';

  @override
  String get onboardingBack => 'Indietro';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get languageDone => 'Fatto';

  @override
  String get ctlClipboardFileTooBig =>
      'Negli appunti entra solo un file fino a 10 MB.';

  @override
  String get ctlClipboardCopyFailed => 'Impossibile copiarlo negli appunti';

  @override
  String get ctlLocateOff =>
      'La localizzazione è disattivata in Linksy su questo telefono';

  @override
  String get ctlTextsOff =>
      'Gli SMS sono disattivati in Linksy su questo telefono';

  @override
  String get ctlYourComputer => 'il tuo computer';

  @override
  String get ctlAnd => 'e';

  @override
  String ctlKeepingLocked(String names) {
    return '$names restano bloccati quando ti allontani';
  }

  @override
  String get ctlStayingConnected => 'Connesso ai tuoi computer';

  @override
  String ctlTransferRequest(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name vuole inviarti $count file',
      one: '$name vuole inviarti un file',
    );
    return '$_temp0';
  }

  @override
  String get ctlClipboardEmpty => 'Gli appunti sono vuoti.';

  @override
  String get ctlClipboardTooMuch =>
      'Gli appunti contengono troppo testo da inviare.';

  @override
  String get ctlPing => 'Ping';

  @override
  String ctlPingFrom(String name) {
    return 'Da $name';
  }

  @override
  String get ctlTextTooMuch => 'È troppo testo da inviare.';

  @override
  String get ctlDeclined => 'Rifiutato';

  @override
  String get ctlScreenPermission =>
      'Per condividere lo schermo serve il permesso di Android per acquisirlo.';

  @override
  String get ctlCameraPermission =>
      'Linksy ha bisogno del permesso della fotocamera per funzionare come webcam.';

  @override
  String get ctlMicrophonePermission =>
      'Linksy ha bisogno del permesso del microfono per fare da microfono.';

  @override
  String get ctlTerminalTitle => 'Terminale';

  @override
  String get errorThatDevice => 'Quel dispositivo';

  @override
  String get errorOtherDevice => 'L’altro dispositivo';

  @override
  String get errorComputerOnCable => 'Il computer collegato via cavo';

  @override
  String errorDeviceAt(String address) {
    return 'Il dispositivo all’indirizzo $address';
  }

  @override
  String errorUnreachable(String name) {
    return '$name non è raggiungibile. Controlla che sia acceso e su questa rete.';
  }

  @override
  String errorDeclined(String name) {
    return '$name ha rifiutato.';
  }

  @override
  String errorTimeout(String name) {
    return '$name non ha risposto in tempo.';
  }

  @override
  String errorNotPaired(String name) {
    return '$name non è più associato. Associalo di nuovo per condividere.';
  }

  @override
  String errorUnsupported(String name) {
    return '$name non può ancora farlo.';
  }

  @override
  String errorNotFromAway(String name) {
    return '$name lo consente solo sulla stessa rete. Il proprietario può consentire tutto da fuori casa per questo telefono.';
  }

  @override
  String get errorInvalid => 'Non ha funzionato.';

  @override
  String get errorSomethingWrong => 'Qualcosa è andato storto.';

  @override
  String errorSomethingWrongDetail(String detail) {
    return 'Qualcosa è andato storto: $detail';
  }

  @override
  String get terminalRefusedComputer => 'Il computer';

  @override
  String get terminalRefusedCode => 'Codice errato.';

  @override
  String terminalRefusedCodeTries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Codice errato, ti restano $count tentativi.',
      one: 'Codice errato, ti resta 1 tentativo.',
    );
    return '$_temp0';
  }

  @override
  String terminalRefusedLocked(String name) {
    return 'Troppi codici errati. Sblocca il terminale su $name.';
  }

  @override
  String terminalRefusedOff(String name) {
    return 'Su $name, apri la pagina di questo telefono e consenti lì il terminale.';
  }

  @override
  String terminalRefusedAway(String name) {
    return '$name consente un terminale solo sulla stessa rete, a meno che lì non sia attivo “Consenti tutto da fuori casa”.';
  }

  @override
  String terminalRefusedUnsupported(String name) {
    return '$name non può aprire un terminale.';
  }

  @override
  String terminalRefusedLimit(String name) {
    return 'Su $name sono già aperti 8 terminali per questo telefono. Chiudine uno prima.';
  }

  @override
  String terminalRefusedDeclined(String name) {
    return '$name non l’ha consentito.';
  }

  @override
  String modelDescription(String os, String kind) {
    return '$kind $os';
  }

  @override
  String get modelKindDesktop => 'Desktop';

  @override
  String get modelKindLaptop => 'Portatile';

  @override
  String get modelKindPhone => 'Telefono';

  @override
  String get modelKindTablet => 'Tablet';

  @override
  String get modelOsUnknown => 'sconosciuto';

  @override
  String get deviceNothingOfKind => 'Ancora niente di questo tipo.';

  @override
  String deviceBattery(int level) {
    return '$level%';
  }

  @override
  String deviceBatteryCharging(int level) {
    return '$level%, in carica';
  }

  @override
  String deviceReachableUntil(String day) {
    return 'Raggiungibile da fuori casa fino a $day';
  }

  @override
  String get deviceLocksWhenLeave =>
      'Si blocca quando ti allontani con questo telefono';

  @override
  String get deviceBack => 'Indietro';

  @override
  String get deviceMore => 'Altro';

  @override
  String deviceShortId(String id) {
    return 'ID $id';
  }

  @override
  String get deviceChangePicture => 'Cambia immagine';

  @override
  String get deviceAddPicture => 'Aggiungi un’immagine';

  @override
  String get deviceRemovePicture => 'Rimuovi immagine';

  @override
  String get deviceForgetThis => 'Dimentica questo dispositivo';

  @override
  String deviceForgetTitle(String name) {
    return 'Dimenticare $name?';
  }

  @override
  String get deviceForgetBody =>
      'Dovrai associarlo di nuovo per condividere. Anche la sua attività su questo telefono viene cancellata.';

  @override
  String get deviceForget => 'Dimentica';

  @override
  String get deviceCancel => 'Annulla';

  @override
  String get deviceSendFiles => 'Invia file';

  @override
  String get deviceSendFilesCaption => 'Foto, documenti, qualsiasi cosa';

  @override
  String get deviceClipboard => 'Appunti';

  @override
  String get deviceClipboardCaption => 'Invia ciò che hai copiato';

  @override
  String get devicePing => 'Ping';

  @override
  String get devicePingCaption => 'Fallo suonare';

  @override
  String get deviceRemote => 'Telecomando';

  @override
  String get deviceRemoteCaption => 'Touchpad e slide';

  @override
  String get deviceRinging => 'Sta squillando…';

  @override
  String get deviceFindIt => 'Trovalo';

  @override
  String get deviceTapToStop => 'Tocca per fermare';

  @override
  String get deviceFindItCaption => 'Fallo squillare forte';

  @override
  String get devicePrevious => 'Precedente';

  @override
  String get devicePause => 'Pausa';

  @override
  String get devicePlay => 'Riproduci';

  @override
  String get deviceNext => 'Successivo';

  @override
  String deviceAllowOn(String name) {
    return 'Consentilo su $name…';
  }

  @override
  String get deviceSeeScreen => 'Vedi il suo schermo';

  @override
  String get deviceSeeScreenCaption => 'Guardalo qui o controllalo al tocco';

  @override
  String get deviceWatch => 'Guarda';

  @override
  String get deviceControl => 'Controlla';

  @override
  String get deviceTerminal => 'Terminale';

  @override
  String deviceTerminalShell(String name) {
    return 'Una shell su $name, protetta dal suo codice';
  }

  @override
  String deviceTerminalsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count terminali aperti',
      one: '1 terminale aperto',
    );
    return '$_temp0';
  }

  @override
  String get deviceFilterAll => 'Tutto';

  @override
  String get deviceFilterFiles => 'File';

  @override
  String get deviceFilterClipboard => 'Appunti';

  @override
  String get deviceFilterLinks => 'Link';

  @override
  String get deviceFilterShowAll => 'Mostra tutto';

  @override
  String get deviceFilterShowFiles => 'Mostra file';

  @override
  String get deviceFilterShowClipboard => 'Mostra appunti';

  @override
  String get deviceFilterShowLinks => 'Mostra link';

  @override
  String get deviceActivity => 'Attività';

  @override
  String deviceReadyWhenAsks(String name) {
    return 'Pronto quando $name lo chiede';
  }

  @override
  String get deviceWebcam => 'Webcam';

  @override
  String get deviceInUseNow => 'In uso ora';

  @override
  String get deviceControls => 'Controlli';

  @override
  String get deviceMicrophone => 'Microfono';

  @override
  String get deviceStop => 'Ferma';

  @override
  String get deviceSecondDisplay => 'Secondo schermo';

  @override
  String get deviceShowingNow => 'In uso ora';

  @override
  String deviceReadySize(int width, int height) {
    return 'Pronto · $width × $height';
  }

  @override
  String get devicePhoneAs => 'Questo telefono come';

  @override
  String deviceStartedOn(String name) {
    return 'Si avvia da $name';
  }

  @override
  String get deviceFasterOverUsb => 'Più veloce e stabile con un cavo USB.';

  @override
  String get deviceBackUpPhotos => 'Backup delle foto';

  @override
  String devicePhotosGoTo(String name) {
    return 'Le nuove foto vanno nella cartella Immagini di $name';
  }

  @override
  String devicePhotosDeclined(String name) {
    return '$name non accetta foto. Attiva lì “Importa foto dai telefoni”.';
  }

  @override
  String devicePhotosFrom(String folder) {
    return 'Da $folder';
  }

  @override
  String get devicePhotosFromCamera => 'Dalla cartella della fotocamera';

  @override
  String devicePhotosLast(String time) {
    return 'ultimo $time';
  }

  @override
  String get deviceGetClipboard => 'Ricevi i suoi appunti';

  @override
  String deviceGetClipboardDetail(String name) {
    return 'Il testo copiato su $name arriva qui finché sei connesso';
  }

  @override
  String get deviceSyncClipboard => 'Sincronizza appunti';

  @override
  String deviceSyncClipboardOn(String name) {
    return 'Attivo, su $name. Il testo copiato lì arriva qui. Ciò che copi qui va lì quando apri Linksy o tocchi Invia appunti nelle impostazioni rapide.';
  }

  @override
  String deviceSyncClipboardOff(String name) {
    return 'Disattivato. Attivalo in Linksy su $name: nella pagina di questo telefono, poi Impostazioni.';
  }

  @override
  String get deviceAwayAll => 'Consenti tutto da fuori casa';

  @override
  String get deviceAwayAllOn =>
      'Anche da fuori casa: questo schermo, webcam, microfono e file';

  @override
  String get deviceAwayAllOff =>
      'Da fuori casa: appunti, link, file, squillo, foto e controlli';

  @override
  String get deviceNothingShared => 'Ancora niente di condiviso';

  @override
  String deviceNothingSharedBody(String name) {
    return 'File, testo degli appunti e ping tra questo telefono e $name compaiono qui.';
  }

  @override
  String activityItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi',
      one: '1 elemento',
    );
    return '$_temp0';
  }

  @override
  String activityQuoted(String text) {
    return '“$text”';
  }

  @override
  String get activityClipboardText => 'Testo degli appunti';

  @override
  String get activityPing => 'Ping';

  @override
  String get activityYourScreen => 'Il tuo schermo';

  @override
  String get activityYourCamera => 'La tua fotocamera';

  @override
  String get activitySecondDisplay => 'Secondo schermo';

  @override
  String get activityLink => 'Link';

  @override
  String get activityRangThisPhone => 'Ha fatto squillare questo telefono';

  @override
  String get activityRangIt => 'Fatto squillare';

  @override
  String get activityTouchpadKeyboard => 'Touchpad e tastiera';

  @override
  String get activityItsScreen => 'Il suo schermo';

  @override
  String get activityYourMicrophone => 'Il tuo microfono';

  @override
  String get activityWhereThisPhone => 'Dov’è questo telefono';

  @override
  String get activityWatchingNow => 'In visione ora';

  @override
  String get activityWatched => 'Visto';

  @override
  String get activityInUseWebcam => 'In uso come webcam';

  @override
  String get activityUsedWebcam => 'Usata come webcam';

  @override
  String get activityBeingControlled => 'Controllato ora';

  @override
  String get activityWatchedControlled => 'Visto e controllato';

  @override
  String get activityWatchedFromPhone => 'Visto da questo telefono';

  @override
  String get activityInUseNow => 'In uso ora';

  @override
  String get activityWasTouchpad => 'Questo telefono è stato il suo touchpad';

  @override
  String get activityWasSecondDisplay =>
      'Questo telefono è stato il suo secondo schermo';

  @override
  String get activityLinkReceived => 'Link ricevuto';

  @override
  String get activityOpenedOnComputer => 'Aperto sul computer';

  @override
  String get activityInUseMicrophone => 'In uso come microfono';

  @override
  String get activityUsedMicrophone => 'Usato come microfono';

  @override
  String get activityNotTold => 'Non comunicato';

  @override
  String get activityToldWhere => 'Gli è stato detto dov’è questo telefono';

  @override
  String get activityAskedToFind => 'Ha chiesto di trovare questo telefono';

  @override
  String get activityToFindIt => 'Per trovarlo';

  @override
  String get activityDeclined => 'Rifiutato';

  @override
  String get activityFailed => 'Non riuscito';

  @override
  String get activityInProgress => 'In corso';

  @override
  String get activityReconnecting => 'Connessione persa, riprende appena torna';

  @override
  String get activityCopiedHere => 'Copiato qui';

  @override
  String get activityReceived => 'Ricevuto';

  @override
  String get activitySent => 'Inviato';

  @override
  String get activityStop => 'Ferma';

  @override
  String get activityCancel => 'Annulla';

  @override
  String get activityCopyAgain => 'Copia di nuovo';

  @override
  String get activityCopied => 'Copiato';

  @override
  String get activityCopyLink => 'Copia link';

  @override
  String get activityLinkCopied => 'Link copiato';

  @override
  String get activityNoAppForLink => 'Nessuna app qui apre quel link.';

  @override
  String activityFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String activityFileMissing(String name) {
    return '$name non c’è più.';
  }

  @override
  String activityNoAppForFile(String name) {
    return 'Nessuna app su questo telefono apre $name.';
  }

  @override
  String get activityWaitingForYou => 'In attesa che tu accetti…';

  @override
  String get activityWaitingForDevice =>
      'In attesa che il dispositivo accetti…';

  @override
  String activityWaitingFor(String name) {
    return 'In attesa che $name accetti…';
  }

  @override
  String activityProgress(String done, String total) {
    return '$done di $total';
  }

  @override
  String get homeSettings => 'Impostazioni';

  @override
  String get homeYourDevices => 'I tuoi dispositivi';

  @override
  String get homeNearbyNotPaired => 'Nelle vicinanze, non associati';

  @override
  String get homeAddDevice => 'Aggiungi un dispositivo';

  @override
  String homeVisible(String name) {
    return '$name è visibile su questa Wi-Fi';
  }

  @override
  String get homeUpdateTitle => 'Aggiorna Linksy per continuare a connetterti';

  @override
  String get homeUpdateBody =>
      'I tuoi computer ora usano una versione di Linksy più recente di questa app.';

  @override
  String get homeGetUpdate => 'Scarica l’aggiornamento';

  @override
  String get homeSendFiles => 'Invia file';

  @override
  String get homePair => 'Associa';

  @override
  String get homeStepOpen => 'Apri Linksy sul computer';

  @override
  String get homeStepChoose => 'Scegli “Aggiungi dispositivo”';

  @override
  String get homeStepScan => 'Scansionalo con questo telefono';

  @override
  String get homeConnectTitle => 'Connetti il tuo\nprimo dispositivo';

  @override
  String get homeConnectSubtitle =>
      'Direttamente sulla tua Wi-Fi. Nessun account, nessun cloud.';

  @override
  String get pairingAddDevice => 'Aggiungi un dispositivo';

  @override
  String get pairingAddDeviceHint =>
      'Sull’altro dispositivo, apri Linksy e scegli “Aggiungi dispositivo”.';

  @override
  String get pairingScanQr => 'Scansiona codice QR';

  @override
  String get pairingScanQrCaption => 'Il modo più veloce. Niente da digitare.';

  @override
  String get pairingByAddress => 'Associa tramite indirizzo';

  @override
  String get pairingByAddressCaption =>
      'Quando l’altro dispositivo non viene trovato.';

  @override
  String pairingWith(String name) {
    return 'Associazione con $name…';
  }

  @override
  String get pairingWithOtherDevice => 'Associazione con l’altro dispositivo…';

  @override
  String get pairingAddressHint =>
      'Si trova nelle Preferenze di Linksy sull’altro dispositivo.';

  @override
  String pairingPortHint(String port) {
    return 'Porta $port, a meno che non ne aggiungi un’altra.';
  }

  @override
  String get pairingPair => 'Associa';

  @override
  String pairingWantsToPair(String name) {
    return '$name vuole associarsi';
  }

  @override
  String pairingPairWith(String name) {
    return 'Associa con $name';
  }

  @override
  String get pairingCodeHint =>
      'Entrambi gli schermi dovrebbero mostrare questo codice.';

  @override
  String pairingCodeLabel(String code) {
    return 'Codice $code';
  }

  @override
  String get pairingCodesMatch => 'I codici coincidono';

  @override
  String get scanNeedsCamera =>
      'Linksy ha bisogno della fotocamera per scansionare il codice di associazione. Consentila, oppure associa tramite indirizzo.';

  @override
  String get scanCameraUnavailable => 'La fotocamera non è disponibile.';

  @override
  String get scanFlashlight => 'Torcia';

  @override
  String get scanTitle => 'Scansiona il codice';

  @override
  String get scanWrongCode =>
      'Non è un codice Linksy. Sul computer, apri Linksy → Associa con codice QR.';

  @override
  String get scanHint =>
      'Sul computer, apri Linksy e scegli “Aggiungi dispositivo”.';

  @override
  String get shareSheetPutOnClipboard => 'Metti negli appunti';

  @override
  String shareSheetSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Invia $count file',
      one: 'Invia un file',
    );
    return '$_temp0';
  }

  @override
  String get shareSheetOpenOnComputer => 'Apri su un computer';

  @override
  String get shareSheetSendToClipboard => 'Invia agli appunti';

  @override
  String get shareSheetNoClipboardFiles =>
      'Nessuno dei tuoi computer accetta ancora file negli appunti. Aggiorna Linksy lì.';

  @override
  String get shareSheetNoComputers =>
      'Prima associa un computer, poi condividi con esso da qualsiasi app.';

  @override
  String get shareSheetSendFileInstead => 'Invia invece il file';

  @override
  String get shareSheetClipboardInstead =>
      'Mettilo invece negli appunti del computer';

  @override
  String get shareSheetOpenLinkInstead => 'Apri invece il link';

  @override
  String get shareSheetSendAsTextInstead =>
      'Invia invece come testo agli appunti';

  @override
  String shareSheetPuttingOnClipboard(String name) {
    return 'Lo metto negli appunti di $name';
  }

  @override
  String get shareSheetPuttingOnClipboardUnnamed =>
      'Lo metto negli appunti del computer';

  @override
  String shareSheetOpened(String name) {
    return 'Aperto su $name';
  }

  @override
  String get shareSheetOpenedUnnamed => 'Aperto sul computer';

  @override
  String shareSheetSentToClipboard(String name) {
    return 'Inviato agli appunti di $name';
  }

  @override
  String get shareSheetSentToClipboardUnnamed =>
      'Inviato agli appunti del computer';

  @override
  String shareSheetSentALink(String name) {
    return '$name ha inviato un link';
  }

  @override
  String get shareSheetOpen => 'Apri';

  @override
  String get shareSheetCopyLink => 'Copia link';

  @override
  String get shareSheetLinkCopied => 'Link copiato';

  @override
  String incomingSendingYou(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: 'un file',
    );
    return '$name ti sta inviando $_temp0';
  }

  @override
  String incomingTotal(String size) {
    return '$size in totale';
  }

  @override
  String incomingMore(int count) {
    return '+ altri $count';
  }

  @override
  String get incomingAccept => 'Accetta';

  @override
  String get appInvalidPairingLink => 'Quel link di associazione non è valido.';

  @override
  String appPairingFailed(String reason) {
    return 'Associazione non riuscita: $reason';
  }

  @override
  String appCouldntPair(String name, String reason) {
    return 'Impossibile associarsi con $name: $reason';
  }

  @override
  String appPairedWith(String name) {
    return 'Associato con $name';
  }

  @override
  String appNotification(String name, String text) {
    return '$name: $text';
  }

  @override
  String appCopiedText(String name) {
    return 'Testo copiato da $name';
  }

  @override
  String appCopiedFile(String file, String name) {
    return '$file copiato da $name';
  }

  @override
  String get appCouldntStart => 'Impossibile avviare Linksy';

  @override
  String get commonDismiss => 'Ignora';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonDecline => 'Rifiuta';

  @override
  String get commonClose => 'Chiudi';

  @override
  String get commonNotNow => 'Non ora';

  @override
  String get commonConnected => 'Connesso';

  @override
  String get commonNearby => 'Nelle vicinanze';

  @override
  String get commonNotNearby => 'Non nelle vicinanze';

  @override
  String get commonUsbCable => 'Cavo USB';

  @override
  String get commonAwayFromHome => 'Fuori casa';

  @override
  String get commonSameWifi => 'Stessa Wi-Fi';

  @override
  String get commonConnectedByUsb => 'Connesso via USB';

  @override
  String get commonConnectedAway => 'Connesso fuori casa';

  @override
  String commonBattery(int level) {
    return 'Batteria al $level percento';
  }

  @override
  String commonBatteryCharging(int level) {
    return 'Batteria al $level percento, in carica';
  }

  @override
  String formatBytesSmall(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count byte',
      one: '1 byte',
    );
    return '$_temp0';
  }

  @override
  String formatSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondi rimanenti',
      one: '1 secondo rimanente',
    );
    return '$_temp0';
  }

  @override
  String formatMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti rimanenti',
      one: '1 minuto rimanente',
    );
    return '$_temp0';
  }

  @override
  String formatHoursLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'circa $count ore rimanenti',
      one: 'circa 1 ora rimanente',
    );
    return '$_temp0';
  }

  @override
  String get formatToday => 'Oggi';

  @override
  String get formatYesterday => 'Ieri';

  @override
  String get formatPhone => 'Telefono';

  @override
  String get settingsBack => 'Indietro';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsSearch => 'Cerca nelle impostazioni';

  @override
  String settingsNothingMatches(String query) {
    return 'Nessun risultato per «$query»';
  }

  @override
  String get settingsRecommended => 'Consigliato';

  @override
  String get settingsReceiving => 'Ricezione';

  @override
  String get settingsFiles => 'File';

  @override
  String get settingsSaveLocation => 'Posizione di salvataggio';

  @override
  String settingsSaveLocationUse(String path) {
    return 'Usa $path';
  }

  @override
  String get settingsSaveLocationPath => 'Download › Linksy';

  @override
  String get settingsAcceptFromMyDevices => 'Accetta dai miei dispositivi';

  @override
  String get settingsAcceptFromMyDevicesCaption =>
      'I file dai dispositivi associati arrivano senza chiedere.';

  @override
  String get settingsConnection => 'Connessione';

  @override
  String get settingsWays => 'Come raggiunge i tuoi computer';

  @override
  String get settingsStayConnected => 'Resta connesso';

  @override
  String get settingsStayConnectedCaption =>
      'Condivisione più rapida con i dispositivi vicini. Consuma più batteria.';

  @override
  String get settingsKeepRunning => 'Resta attivo in background';

  @override
  String get settingsKeepRunningCaption =>
      'File, backup delle foto e chiamate continuano a funzionare quando Linksy è chiuso. Mostra una notifica discreta.';

  @override
  String get settingsStartAtBoot => 'Avvia all\'accensione del telefono';

  @override
  String get settingsStartAtBootCaption =>
      'Dopo un riavvio, i tuoi computer vedono questo telefono senza aprire Linksy. Mostra una notifica discreta.';

  @override
  String get settingsAwayFromHome => 'Fuori casa';

  @override
  String get settingsAwayFromHomeCaption =>
      'Raggiungi i tuoi computer via internet quando non sei sulla stessa rete, per una settimana dall’ultima volta che lo eri. Crittografia end-to-end.';

  @override
  String get settingsRelay => 'Server relay';

  @override
  String get settingsRelayDefault => 'Quello di Linksy';

  @override
  String get settingsRelayCaption =>
      'L’indirizzo di un relay che ospiti tu, come https://relay.example.com. Lascia vuoto per quello di Linksy. Imposta lo stesso relay su ogni dispositivo.';

  @override
  String get settingsWithYourComputers => 'Con i tuoi computer';

  @override
  String get settingsPauseMusic =>
      'Metti in pausa la musica durante le chiamate';

  @override
  String get settingsPauseMusicCaption =>
      'I tuoi computer mettono in pausa ciò che è in riproduzione mentre una chiamata squilla o è in corso, e riprendono dopo.';

  @override
  String get settingsBrowseFiles => 'Permetti ai computer di sfogliare i file';

  @override
  String get settingsFilesFolder => 'Una cartella a tua scelta';

  @override
  String get settingsFilesAll => 'Tutti i file';

  @override
  String get settingsFilesAllCaption =>
      'I tuoi computer possono aprire ogni file di questo telefono.';

  @override
  String get settingsFilesAllAllow =>
      'Consenti «Accesso a tutti i file» per Linksy nelle impostazioni di Android.';

  @override
  String get settingsBrowseFilesChoose =>
      'Scegli una cartella che i tuoi computer possono aprire nella loro app File, come Documenti (Android non consente Download).';

  @override
  String settingsSharesFolder(String folder) {
    return 'Condivide “$folder”. Tocca per scegliere un’altra cartella.';
  }

  @override
  String get settingsPicture => 'Immagine di questo telefono';

  @override
  String get settingsPictureChoose =>
      'I tuoi computer la mostrano per questo telefono. Tocca per sceglierne una.';

  @override
  String get settingsPictureChange =>
      'I tuoi computer la mostrano per questo telefono. Tocca per cambiarla.';

  @override
  String get settingsPictureRemove => 'Rimuovi';

  @override
  String get settingsLocate =>
      'Permetti ai computer di localizzare questo telefono';

  @override
  String get settingsLocateCaption =>
      'Un computer può chiedere dove si trova questo telefono, una volta, per trovarlo. Nulla viene salvato o tracciato. Funziona mentre Linksy è aperto.';

  @override
  String get settingsLocatePermission =>
      'Per questo Linksy ha bisogno del permesso di localizzazione.';

  @override
  String get settingsTexts => 'SMS sui computer';

  @override
  String get settingsTextsCaption =>
      'I computer associati possono leggere i tuoi SMS. Un SMS che uno vuole inviare aspetta qui il tuo sì.';

  @override
  String get settingsTextsPermission =>
      'Consenti gli SMS per Linksy nelle impostazioni dell\'app. Se Android non mostra alcuna richiesta, apri lì il menu ⋮ e scegli prima Consenti impostazioni con restrizioni.';

  @override
  String get settingsPhotoFolder => 'Cartella delle foto';

  @override
  String get settingsPhotoFolderChoose =>
      'Scegli la cartella della fotocamera (DCIM › Camera) per fare il backup delle foto su un computer.';

  @override
  String settingsPhotoFolderBacksUp(String folder) {
    return 'Backup di “$folder”. Attivalo per ogni computer, nella sua pagina.';
  }

  @override
  String get settingsThisApp => 'Questa app';

  @override
  String get settingsPermissions => 'Permessi';

  @override
  String get settingsDemo => 'Demo';

  @override
  String get settingsDemoCaption =>
      'Dispositivi simulati finché il core di Linksy non è collegato. Avviano ciò che farebbe un altro dispositivo.';

  @override
  String get settingsDemoReceiveFiles => 'Ricevi file';

  @override
  String get settingsDemoReceivePairing =>
      'Ricevi una richiesta di associazione';

  @override
  String get settingsDemoReceiveClipboard => 'Ricevi testo negli appunti';

  @override
  String get settingsTagline =>
      'I tuoi dispositivi, connessi.\nNessun account, nessun cloud.';

  @override
  String get settingsNameTitle => 'Dai un nome a questo telefono';

  @override
  String get settingsNameCaption =>
      'Gli altri tuoi dispositivi vedono questo nome.';

  @override
  String get settingsSave => 'Salva';

  @override
  String get settingsCancel => 'Annulla';

  @override
  String settingsRename(String name) {
    return 'Rinomina $name';
  }

  @override
  String settingsThisPhone(String shortId) {
    return 'Questo telefono · $shortId';
  }

  @override
  String get settingsPermissionsRow => 'Notifiche e fotocamera';

  @override
  String get settingsPermissionsWhat =>
      'Cosa chiede Linksy ad Android, e perché.';

  @override
  String get settingsPermissionsBoth => 'Entrambi consentiti.';

  @override
  String settingsPermissionsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count di 2 consentiti. Tocca per consentire il resto.',
      one: '1 di 2 consentito. Tocca per consentire il resto.',
    );
    return '$_temp0';
  }

  @override
  String get permissionsTitle => 'Permessi';

  @override
  String get permissionsIntro =>
      'Linksy chiede solo ciò che gli serve, e puoi cambiare tutto più tardi nelle Impostazioni.';

  @override
  String get permissionsNotifications => 'Notifiche';

  @override
  String get permissionsNotificationsWhy =>
      'Mostra quando un computer vede il tuo schermo o usa la fotocamera, con un pulsante per interrompere.';

  @override
  String get permissionsCamera => 'Fotocamera';

  @override
  String get permissionsCameraWhy =>
      'Scansiona il codice QR di associazione e permette a un computer di usare questo telefono come webcam, se lo consenti.';

  @override
  String get permissionsAllow => 'Consenti';

  @override
  String get permissionsAllowed => 'Consentito';

  @override
  String get permissionsDone => 'Fatto';

  @override
  String get remoteBack => 'Indietro';

  @override
  String get remoteTitle => 'Telecomando';

  @override
  String remoteAllowOn(String name) {
    return 'Consentilo su $name';
  }

  @override
  String remoteAsks(String name) {
    return 'Linksy su $name chiede se questo telefono può muovere il puntatore e digitare.';
  }

  @override
  String get remoteFailed => 'Non ha funzionato';

  @override
  String get remoteStopped => 'Il telecomando si è fermato';

  @override
  String remoteEndedBy(String name) {
    return '$name l’ha terminato.';
  }

  @override
  String get remoteTryAgain => 'Riprova';

  @override
  String get remoteTouchpad => 'Touchpad';

  @override
  String get remoteSlides => 'Slide';

  @override
  String get remoteTouchpadHint =>
      'Muovi con un dito, tocca per cliccare\nDue dita per scorrere, tocco con due dita per il clic destro';

  @override
  String get remoteDragHint =>
      'Tocca due volte e scorri per trascinare, tocca per rilasciare';

  @override
  String get remoteDragging =>
      'Trascinamento. Solleva il dito e continua, tocca per rilasciare';

  @override
  String get remoteLeftClick => 'Clic sinistro';

  @override
  String get remoteRightClick => 'Clic destro';

  @override
  String get remoteKeyboard => 'Tastiera';

  @override
  String get remoteNextSlide => 'Slide successiva';

  @override
  String get remoteNext => 'Avanti';

  @override
  String get remotePreviousSlide => 'Slide precedente';

  @override
  String get remoteSlideBack => 'Indietro';

  @override
  String get remoteStartShow => 'Avvia (F5)';

  @override
  String get remoteEndShow => 'Termina (Esc)';

  @override
  String get remoteVolumeHint =>
      'Volume giù: avanti · Volume su: indietro. Lo schermo resta acceso.';

  @override
  String get remoteBrowser => 'Browser';

  @override
  String get remoteWebBack => 'Indietro';

  @override
  String get remoteWebForward => 'Avanti';

  @override
  String get remoteWebReload => 'Ricarica';

  @override
  String get remoteWebHome => 'Home';

  @override
  String get remoteWebNewTab => 'Nuova scheda';

  @override
  String get remoteWebCloseTab => 'Chiudi scheda';

  @override
  String get remoteWebNextTab => 'Scheda successiva';

  @override
  String get remoteWebPrevTab => 'Scheda precedente';

  @override
  String get remoteWebAddress => 'Indirizzo';

  @override
  String get remoteWebHint =>
      'Controlla il browser in primo piano sul computer.';

  @override
  String get remoteFirstSlide => 'Prima';

  @override
  String get remoteLastSlide => 'Ultima';

  @override
  String get remoteBlackScreen => 'Schermo nero';

  @override
  String get remoteWhiteScreen => 'Schermo bianco';

  @override
  String get remoteFromHere => 'Da qui';

  @override
  String get remoteModHint =>
      'Tocca: con il tasto successivo. Tieni premuto: da solo.';

  @override
  String get switchTitle => 'Passa a';

  @override
  String get switchHere => 'Qui';

  @override
  String get switchOpen => 'Aperto';

  @override
  String get settingsPointerSpeed => 'Velocità del touchpad';

  @override
  String get settingsPointerSpeedCaption =>
      'Quanto si sposta il puntatore del computer con lo stesso gesto';

  @override
  String get ringTitle => 'Sono qui!';

  @override
  String ringLookingFor(String name) {
    return '$name sta cercando questo telefono.';
  }

  @override
  String get ringFoundIt => 'Trovato';

  @override
  String get webcamBack => 'Indietro';

  @override
  String get webcamTitle => 'Webcam';

  @override
  String webcamLiveOn(String name) {
    return 'In diretta su $name';
  }

  @override
  String get webcamStopSemantic => 'Ferma la webcam';

  @override
  String get webcamStop => 'Ferma';

  @override
  String get webcamBadgeLive => 'LIVE';

  @override
  String get webcamBadgeLock => 'BLOCCO AE/AF';

  @override
  String get webcamBadgeManualFocus => 'MF';

  @override
  String get webcamBadgeTorch => 'TORCIA';

  @override
  String get webcamFacingFront => 'Anteriore';

  @override
  String get webcamFacingBack => 'Posteriore';

  @override
  String get webcamTorch => 'Torcia';

  @override
  String get webcamPortrait => 'Verticale';

  @override
  String get webcamLandscape => 'Orizzontale';

  @override
  String get webcamLocked => 'Bloccato';

  @override
  String get webcamLock => 'Blocca';

  @override
  String get webcamTabLight => 'Luce';

  @override
  String get webcamTabFocus => 'Messa a fuoco';

  @override
  String get webcamTabColor => 'Colore';

  @override
  String get webcamTabStream => 'Stream';

  @override
  String get webcamBrightness => 'Luminosità';

  @override
  String webcamExposureValue(String value) {
    return '$value EV';
  }

  @override
  String get webcamExposureAuto =>
      'Questa fotocamera regola l’esposizione da sola.';

  @override
  String get webcamLockExposure => 'Blocca esposizione';

  @override
  String get webcamLockExposureDetail =>
      'Mantiene la luminosità com’è ora. Tieni premuta l’immagine per bloccarla su un punto.';

  @override
  String get webcamFocus => 'Messa a fuoco';

  @override
  String get webcamFocusFixed => 'Questa fotocamera ha la messa a fuoco fissa.';

  @override
  String get webcamFocusSpotDetail =>
      'Fissata dove hai toccato. Tocca due volte l’immagine per tornare ad auto.';

  @override
  String get webcamFocusManualDetail => 'Regolata a mano qui sotto.';

  @override
  String get webcamFocusAutoDetail =>
      'Segue l’immagine. Toccala per mettere a fuoco un punto.';

  @override
  String get webcamFocusAuto => 'Auto';

  @override
  String get webcamFocusSpot => 'Punto';

  @override
  String get webcamFocusManual => 'Manuale';

  @override
  String get webcamDistance => 'Distanza';

  @override
  String get webcamFar => 'Lontano';

  @override
  String get webcamNear => 'Vicino';

  @override
  String get webcamWbAuto => 'Auto';

  @override
  String get webcamWbDaylight => 'Luce diurna';

  @override
  String get webcamWbCloudy => 'Nuvoloso';

  @override
  String get webcamWbShade => 'Ombra';

  @override
  String get webcamWbIncandescent => 'Luce calda';

  @override
  String get webcamWbFluorescent => 'Luce da ufficio';

  @override
  String get webcamWhiteBalance => 'Bilanciamento del bianco';

  @override
  String get webcamLockColors => 'Blocca colori';

  @override
  String get webcamLockColorsDetail =>
      'Evita che i colori cambino quando cambia la luce.';

  @override
  String get webcamOrientation => 'Orientamento';

  @override
  String get webcamOrientationPortraitDetail =>
      'Un’immagine alta con bande ai lati, per le app che la vogliono.';

  @override
  String get webcamOrientationLandscapeDetail =>
      'Riempie l’inquadratura e resta dritta, comunque stia il telefono.';

  @override
  String get webcamFrameRate => 'Frequenza fotogrammi';

  @override
  String get webcamFps60Detail =>
      'Movimenti più fluidi; usa più dati e batteria.';

  @override
  String get webcamFps30Detail => 'Stabile per le videochiamate.';

  @override
  String get webcamFpsOnly30 => 'Questa fotocamera arriva fino a 30 fps.';

  @override
  String webcamFps(String fps) {
    return '$fps fps';
  }

  @override
  String get webcamResolution => 'Risoluzione';

  @override
  String get webcamResolution1080Detail =>
      'Full HD, per uno schermo grande; più dati.';

  @override
  String get webcamResolution720Detail => 'HD, ideale per le videochiamate.';

  @override
  String get webcamResolutionOnly720 => 'Questa fotocamera trasmette in 720p.';

  @override
  String get webcamQuality => 'Qualità';

  @override
  String webcamQualitySaverDetail(String mbps) {
    return '$mbps Mbps, per una Wi-Fi affollata.';
  }

  @override
  String webcamQualityHighDetail(String mbps) {
    return '$mbps Mbps, il massimo dettaglio.';
  }

  @override
  String webcamQualityStandardDetail(String mbps) {
    return '$mbps Mbps, nitida per le videochiamate.';
  }

  @override
  String get webcamQualitySaver => 'Risparmio';

  @override
  String get webcamQualityStandard => 'Standard';

  @override
  String get webcamQualityHigh => 'Alta';

  @override
  String get webcamStabilization => 'Stabilizzazione';

  @override
  String get webcamStabilizationDetail => 'Attenua il tremolio della mano.';

  @override
  String get webcamMirror => 'Specchia l’anteprima';

  @override
  String get webcamMirrorDetail =>
      'Solo su questo telefono; il computer la riceve non specchiata.';

  @override
  String get webcamFormat => 'Formato';

  @override
  String webcamFormatValue(String width, String height, String fps) {
    return '$width×$height · $fps fps · H.264';
  }

  @override
  String get webcamReset => 'Ripristina';

  @override
  String webcamResetSetting(String setting) {
    return 'Ripristina $setting';
  }

  @override
  String webcamZoomTo(String zoom) {
    return 'Zoom $zoom';
  }

  @override
  String sharingScreenRequestTitle(String name) {
    return '$name vuole vedere il tuo schermo';
  }

  @override
  String sharingScreenRequestDetail(String name) {
    return 'Tutto ciò che appare sullo schermo di questo telefono viene mostrato su $name finché non interrompi. Poi Android ti chiede di confermare.';
  }

  @override
  String sharingControlRequestTitle(String name) {
    return '$name vuole controllare il tuo schermo';
  }

  @override
  String sharingControlRequestDetail(String name) {
    return '$name vede lo schermo di questo telefono e può toccare, scorrere e digitare finché non interrompi. Poi Android ti chiede di confermare.';
  }

  @override
  String sharingCameraRequestTitle(String name) {
    return '$name vuole usare la tua fotocamera';
  }

  @override
  String sharingCameraRequestDetail(String name) {
    return '$name usa la fotocamera di questo telefono come webcam finché non interrompi. Zoom, messa a fuoco, luce, obiettivi e rotazione sono in Linksy mentre è attiva.';
  }

  @override
  String sharingInputRequestTitle(String name) {
    return '$name vuole usare questo telefono come touchpad';
  }

  @override
  String get sharingInputRequestDetail =>
      'Inatteso: i computer non lo chiedono. Non consentirlo.';

  @override
  String sharingMicrophoneRequestTitle(String name) {
    return '$name vuole usare il tuo microfono';
  }

  @override
  String sharingMicrophoneRequestDetail(String name) {
    return '$name sente il microfono di questo telefono finché non interrompi, come un microfono che tutte le sue app possono usare. Poi Android ti chiede di confermare.';
  }

  @override
  String sharingDisplayRequestTitle(String name) {
    return '$name vuole usare questo schermo come secondo schermo';
  }

  @override
  String sharingDisplayRequestDetail(String name) {
    return 'Questo telefono mostra uno schermo di $name a schermo intero. Tocca per cliccare e trascinare; scorri con due dita. Torna indietro per interrompere.';
  }

  @override
  String get sharingAllow => 'Consenti';

  @override
  String get sharingDontAllow => 'Non consentire';

  @override
  String get sharingProtectionHint =>
      'Barra superiore o notifiche nere sul computer? La protezione della condivisione schermo di Android le nasconde. Attiva “Disattiva protezioni condivisione schermo” nelle Opzioni sviluppatore, poi condividi di nuovo.';

  @override
  String get sharingGotIt => 'Ho capito';

  @override
  String get sharingDeveloperOptions => 'Opzioni sviluppatore';

  @override
  String sharingControlling(String name) {
    return '$name sta controllando il tuo schermo';
  }

  @override
  String sharingUsingCamera(String name) {
    return '$name sta usando la tua fotocamera';
  }

  @override
  String sharingUsingMicrophone(String name) {
    return '$name sta usando il tuo microfono';
  }

  @override
  String sharingScreenWith(String name) {
    return 'Stai condividendo lo schermo con $name';
  }

  @override
  String get sharingTapForCameraControls =>
      'Tocca per i controlli della fotocamera';

  @override
  String get sharingSwitchCamera => 'Cambia fotocamera';

  @override
  String get sharingStopSharing => 'Interrompi condivisione';

  @override
  String get sharingStop => 'Ferma';

  @override
  String get sharingCameraControls => 'Controlli fotocamera';

  @override
  String displaySecondHint(String name) {
    return 'Secondo schermo di $name · torna indietro per interrompere';
  }

  @override
  String displayControlHint(String name) {
    return 'Schermo di $name · tocca per cliccare · torna indietro per interrompere';
  }

  @override
  String displayWatchHint(String name) {
    return 'Schermo di $name · torna indietro per interrompere';
  }

  @override
  String get displayChooseScreen => 'Scegli schermo';

  @override
  String displayChooseOn(String name) {
    return 'Scegli lo schermo su $name…';
  }

  @override
  String terminalTabClosed(String title) {
    return '“$title” chiuso';
  }

  @override
  String terminalTabEnded(String title, String name) {
    return '“$title” terminato su $name';
  }

  @override
  String get terminalCloseTitle => 'Chiudere questo terminale?';

  @override
  String terminalCloseDetail(String name) {
    return 'La shell termina su $name, insieme a tutto ciò che vi è ancora in esecuzione. Per tornarci più tardi, lasciala invece in esecuzione.';
  }

  @override
  String get terminalKeepRunning => 'Lascia in esecuzione';

  @override
  String get terminalClose => 'Chiudi';

  @override
  String get terminalTheComputer => 'il computer';

  @override
  String get terminalDetached => 'Scollegato';

  @override
  String terminalDetachedDetail(String name) {
    return 'Ancora in esecuzione su $name. Ricollegati per vederlo di nuovo; il codice verrà richiesto ancora.';
  }

  @override
  String get terminalReattach => 'Ricollega';

  @override
  String terminalOn(String name) {
    return 'Terminale su $name';
  }

  @override
  String terminalDetachedOn(String name) {
    return 'Scollegato · ancora in esecuzione su $name';
  }

  @override
  String terminalOpeningOn(String name) {
    return 'Apertura su $name…';
  }

  @override
  String get terminalWaitingForCode => 'In attesa del codice';

  @override
  String get terminalEnded => 'Terminato';

  @override
  String get terminalBack => 'Indietro';

  @override
  String get terminalTitle => 'Terminale';

  @override
  String get terminalMenu => 'Menu del terminale';

  @override
  String get terminalDetachMenu => 'Lascialo in esecuzione (scollega)';

  @override
  String terminalCloseTab(String title) {
    return 'Chiudi $title';
  }

  @override
  String get terminalNew => 'Nuovo terminale';

  @override
  String terminalShellOn(String name) {
    return 'Una shell su $name';
  }

  @override
  String get terminalShellDetail =>
      'Viene eseguita come te sul computer, nella tua cartella home. Ogni volta che si apre, chiede il codice del terminale impostato lì.';

  @override
  String get terminalStillRunning => 'ANCORA IN ESECUZIONE';

  @override
  String terminalReattachTab(String title) {
    return 'Ricollega $title';
  }

  @override
  String terminalStarted(String time) {
    return 'Avviato alle $time';
  }

  @override
  String get terminalKeyLeft => 'Sinistra';

  @override
  String get terminalKeyUp => 'Su';

  @override
  String get terminalKeyDown => 'Giù';

  @override
  String get terminalKeyRight => 'Destra';

  @override
  String get terminalCodeTitle => 'Codice del terminale';

  @override
  String terminalCodeDetail(String name) {
    return 'Il codice impostato su $name in Preferenze › Terminale. Linksy non lo conserva mai.';
  }

  @override
  String get terminalCodePassphrase => 'Passphrase';

  @override
  String get terminalCodeDigitsHint => '6 o più cifre';

  @override
  String get terminalCodeUseDigits => 'Usa cifre';

  @override
  String get terminalCodeUseLetters => 'Usa lettere';

  @override
  String get terminalOpening => 'Apertura…';

  @override
  String get terminalOpen => 'Apri terminale';

  @override
  String get settingsAppearance => 'Aspetto';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String usbConnectedTo(String name) {
    return 'Connesso a $name via cavo USB';
  }

  @override
  String get usbConnecting => 'Connessione via cavo USB…';

  @override
  String get usbPairTitle => 'C’è un computer sul cavo';

  @override
  String get usbPairBody =>
      'Non è ancora associato a questo telefono. Associarlo tramite il cavo? Entrambi gli schermi mostrano un codice da confrontare.';

  @override
  String get usbPairAction => 'Associa';

  @override
  String get sendPhotos => 'Foto e video';

  @override
  String get sendPhotosCaption => 'Dalla galleria, tanti in una volta';

  @override
  String get sendFiles => 'File';

  @override
  String get sendFilesCaption => 'Documenti e tutto il resto';

  @override
  String activityPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto',
      one: '$count foto',
    );
    return '$_temp0';
  }

  @override
  String activityVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count video',
      one: '$count video',
    );
    return '$_temp0';
  }

  @override
  String activityPhotosVideos(int count) {
    return '$count foto e video';
  }

  @override
  String get transfersTitle => 'Trasferimenti';

  @override
  String get transfersWaiting => 'In attesa';

  @override
  String transfersFilesDone(int done, int total) {
    return '$done di $total file';
  }

  @override
  String transfersTo(String name) {
    return 'A $name';
  }

  @override
  String transfersFrom(String name) {
    return 'Da $name';
  }

  @override
  String get transfersAllDone => 'Tutto fatto';

  @override
  String transfersBubble(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file in arrivo',
      one: '$count file in arrivo',
    );
    return '$_temp0';
  }

  @override
  String get newsTitle => 'Novità';

  @override
  String newsHeading(String version) {
    return 'Novità di Linksy $version';
  }

  @override
  String newsAllChanges(String version) {
    return 'Tutte le novità della $version';
  }

  @override
  String get newsContinue => 'Continua';

  @override
  String get newsStar => 'Metti una stella a Linksy su GitHub';

  @override
  String get newsStarCaption =>
      'Linksy è libero e open source. Una stella su GitHub aiuta altri a trovarlo.';

  @override
  String get news024PrivateTitle => 'Riservato su ogni rete';

  @override
  String get news024PrivateBody =>
      'Sul Wi-Fi di un bar o di un ufficio, gli estranei non vedono più il nome di questo telefono. I tuoi computer lo trovano comunque, e Aggiungi dispositivo lo mostra a uno nuovo.';

  @override
  String get news024UpdateTitle => 'Aggiorna con un tocco';

  @override
  String get news024UpdateBody =>
      'Quando esce una nuova versione, Aggiorna ora la scarica e la verifica, poi Android la installa.';

  @override
  String get news024NewsTitle => 'Le novità, proprio qui';

  @override
  String get news024NewsBody =>
      'Ogni aggiornamento ora mostra cosa è cambiato, la prima volta che si apre. È anche nelle Impostazioni.';

  @override
  String updateAvailable(String version) {
    return 'Linksy $version è disponibile';
  }

  @override
  String updateBody(String current) {
    return 'Hai la $current. Linksy scarica l’aggiornamento e lo verifica, poi Android ti chiede di installarlo.';
  }

  @override
  String get updateNow => 'Aggiorna ora';

  @override
  String get updateLater => 'Più tardi';

  @override
  String updateWhatChanged(String version) {
    return 'Cosa cambia nella $version';
  }

  @override
  String get updateToInstall => 'Da installare';

  @override
  String updateDownloading(String percent) {
    return 'Download, $percent%';
  }

  @override
  String get updateInstalling => 'Android lo sta installando…';

  @override
  String updateNewest(String version) {
    return 'Linksy $version è la versione più recente.';
  }

  @override
  String get updateCheck => 'Cerca aggiornamenti';

  @override
  String get updateFailedNetwork =>
      'Il download non è terminato. Controlla la connessione e riprova.';

  @override
  String get updateFailedCheck =>
      'Il download non corrisponde al checksum della versione, quindi non è stato installato.';

  @override
  String get updateAllow =>
      'Consenti a Linksy di installare app, poi tocca di nuovo Aggiorna ora.';

  @override
  String updateFailedInstall(String message) {
    return 'Android non l’ha installato: $message';
  }

  @override
  String get settingsMediaNotice => 'Musica nelle notifiche';

  @override
  String get settingsMediaNoticeCaption =>
      'Ciò che suonano i tuoi computer appare tra le notifiche del telefono, con i suoi pulsanti.';

  @override
  String get settingsReverseScroll => 'Scorrimento invertito';

  @override
  String get settingsReverseScrollCaption =>
      'Due dita scorrono al contrario, sul touchpad e sullo schermo di un computer.';

  @override
  String get remoteNumbers => 'Numeri';

  @override
  String get remoteBackspace => 'Cancella';

  @override
  String get remoteEnter => 'Invio';

  @override
  String get deviceBack10 => 'Indietro di 10 secondi';

  @override
  String get deviceForward10 => 'Avanti di 10 secondi';

  @override
  String get news025MediaTitle => 'La musica del computer nelle notifiche';

  @override
  String get news025MediaBody =>
      'Ciò che suona appare tra le notifiche: riproduci, salta, 10 secondi indietro o avanti e una barra di avanzamento. Anche nella sua pagina.';

  @override
  String get news025NumbersTitle => 'Numeri sul telecomando per presentazioni';

  @override
  String get news025NumbersBody =>
      'Digita il numero di una diapositiva, poi Invio, per andarci. Lì funziona anche la tastiera.';

  @override
  String get news025RemoteTitle => 'Telecomando più affidabile';

  @override
  String get news025RemoteBody =>
      'Le maiuscole non lasciano più Maiusc premuto sul computer, e lo scorrimento a due dita può invertirsi (Impostazioni).';

  @override
  String get deviceMute => 'Disattiva audio';

  @override
  String get deviceUnmute => 'Riattiva audio';

  @override
  String deviceVolume(String percent) {
    return 'Volume $percent %';
  }

  @override
  String get news026VolumeTitle => 'Il volume del computer';

  @override
  String get news026VolumeBody =>
      'Alzalo o abbassalo dalla sua pagina, o con i tasti del volume di questo telefono mentre la pagina è aperta.';

  @override
  String get transfersNone => 'Niente in corso';

  @override
  String get transfersNoneBody =>
      'I file che invii o ricevi compaiono qui, con la loro velocità.';

  @override
  String get transfersRecent => 'Recenti';

  @override
  String transfersFastMovie(int seconds) {
    return 'Un film da 1 GB ogni $seconds s';
  }

  @override
  String transfersFastPhotos(int count) {
    return 'Circa $count foto al secondo';
  }

  @override
  String transfersFastSongs(int count) {
    return '$count canzoni al secondo';
  }

  @override
  String get news026TransfersTitle => 'Trasferimenti, sempre a un tocco';

  @override
  String get news026TransfersBody =>
      'Il pulsante in basso a sinistra apre i trasferimenti in ogni momento: i file che scorrono alla loro vera velocità, l\'avanzamento di ognuno e cosa è arrivato o partito di recente.';

  @override
  String get islandSeeMore => 'Vedi altro';

  @override
  String get transfersRouteDirect => 'Wi-Fi Direct';

  @override
  String get transfersRouteDirectSetup => 'Preparazione Wi-Fi Direct';

  @override
  String transfersDirectFinding(String name) {
    return 'Ricerca di $name';
  }

  @override
  String get transfersDirectConnecting => 'Connessione';

  @override
  String get transfersDirectLinking => 'Collegamento';

  @override
  String get news028DirectTitle => 'Wi-Fi Direct per i file grandi';

  @override
  String get news028DirectBody =>
      'I file da 256 MB in su vanno dritti al computer su un collegamento Wi-Fi tutto loro, molto più veloce che passando dal router. Serve Linksy 0.9.9 sul computer.';

  @override
  String get news028BackgroundTitle => 'File grandi, in background';

  @override
  String get news028BackgroundBody =>
      'I video lunghi partono subito e i trasferimenti continuano a schermo spento, con l\'avanzamento nella barra delle notifiche.';

  @override
  String get settingsDirect => 'Wi-Fi Direct per i file grandi';

  @override
  String get settingsDirectCaption =>
      'Più veloce, dritto all\'altro dispositivo. Disattivato: sempre tramite il tuo Wi-Fi.';

  @override
  String get settingsLogs => 'Log';

  @override
  String get settingsLogsCaption =>
      'Cosa è successo di recente, per segnalare un bug';

  @override
  String get logsPrivacy =>
      'I log restano su questo telefono. Non viene inviato nulla: copiali tu quando segnali un problema.';

  @override
  String get logsThisPhone => 'Questo telefono';

  @override
  String get logsEvents => 'Cosa è successo';

  @override
  String get logsCopy => 'Copia';

  @override
  String get logsCopied => 'Copiato';

  @override
  String get logsEmpty =>
      'Ancora niente. Qui compaiono connessioni, trasferimenti e passaggi Wi-Fi Direct.';

  @override
  String get news029PhonesTitle => 'Wi-Fi Direct tra telefoni';

  @override
  String get news029PhonesBody =>
      'I file grandi tra due telefoni ora vanno dritti dall\'uno all\'altro, senza router. Entrambi devono avere Linksy 0.2.9. Puoi disattivarlo nelle Impostazioni.';

  @override
  String get news029LogsTitle => 'Log';

  @override
  String get news029LogsBody =>
      'Impostazioni › Log mostra questo telefono e cosa è successo di recente, da copiare in una segnalazione. Restano su questo telefono.';

  @override
  String pairingUpdateOlder(String name) {
    return 'Aggiornare Linksy su $name rende l\'associazione ancora più sicura.';
  }

  @override
  String get settingsPhoneNotifications =>
      'Mostra le notifiche di questo telefono';

  @override
  String get settingsPhoneNotificationsCaption =>
      'Sui tuoi computer, con Rispondi per i messaggi.';

  @override
  String get settingsPhoneNotificationsAllow =>
      'Android non l\'ha ancora consentito. Tocca per consentire l\'accesso alle notifiche.';

  @override
  String get noticeAccessTitle => 'Consenti l\'accesso alle notifiche';

  @override
  String get noticeAccessGreyed =>
      'Android disattiva questo interruttore per le app installate dal web. Per consentirlo:';

  @override
  String get noticeAccessStepInfo => 'Apri Informazioni app di Linksy.';

  @override
  String get noticeAccessStepRestricted =>
      'Tocca ⋮ in alto a destra, poi Consenti impostazioni con limitazioni.';

  @override
  String get noticeAccessStepAgain =>
      'Riapri Accesso alle notifiche e attiva Linksy.';

  @override
  String get noticeAccessPlain =>
      'Attiva Linksy in Accesso alle notifiche di Android, poi torna qui.';

  @override
  String get commonOpenAppInfo => 'Apri Informazioni app';

  @override
  String get batteryGuide => 'Tieni attivo Linksy';

  @override
  String batteryGuideCaption(String maker) {
    return 'Cosa cambiare su questo telefono $maker';
  }

  @override
  String batteryIntro(String maker) {
    return 'Per risparmiare batteria, alcuni telefoni chiudono le app in background, e Linksy perde file e notifiche. Su questo telefono $maker:';
  }

  @override
  String get batteryAutostart => 'Informazioni app › Avvio automatico: attivo.';

  @override
  String get batteryXiaomiSaver =>
      'Informazioni app › Risparmio batteria: Nessuna restrizione.';

  @override
  String get batteryLockRecents =>
      'Nelle app recenti, tieni premuto Linksy e tocca il lucchetto, così resta attivo quando le chiudi.';

  @override
  String get batterySamsungUnrestricted =>
      'Informazioni app › Batteria: Senza restrizioni.';

  @override
  String get batterySamsungSleeping =>
      'Impostazioni › Batteria › Limiti di utilizzo in background: togli Linksy dalle app in sospensione e in sospensione profonda.';

  @override
  String get batteryOppoBackground =>
      'Informazioni app › Utilizzo batteria: consenti attività in background, in primo piano e avvio automatico.';

  @override
  String get batteryVivoBackground =>
      'Impostazioni › Batteria › Consumo in background: consenti Linksy.';

  @override
  String get batteryHuaweiLaunch =>
      'Impostazioni › Batteria › Avvio app › Linksy: gestisci manualmente, con Avvio automatico, Avvio secondario ed Esecuzione in background attivi.';

  @override
  String get batteryUnrestricted =>
      'Informazioni app › Utilizzo batteria dell\'app: Senza restrizioni.';

  @override
  String get batteryKeepRunning =>
      'In Linksy: Impostazioni › Connessione › Resta attivo in background.';

  @override
  String get batteryNames =>
      'I nomi cambiano un po\' tra le versioni di Android.';

  @override
  String get updatePlayProtect =>
      'Linksy può mostrare le tue notifiche sui tuoi computer, quindi Play Protect potrebbe bloccare l\'installazione. In quel caso:';

  @override
  String get updateProtectStep1 =>
      'Play Store › la tua foto › Play Protect › ⚙.';

  @override
  String get updateProtectStep2 => 'Disattiva Scansione app con Play Protect.';

  @override
  String get updateProtectStep3 =>
      'Tocca di nuovo Aggiorna ora, poi riattiva la scansione.';

  @override
  String get news032NotificationsTitle => 'Le tue notifiche sul computer';

  @override
  String get news032NotificationsBody =>
      'Messaggi e altre notifiche appaiono sui tuoi computer associati, con Rispondi. Attivalo in Impostazioni › Con i tuoi computer. Se Android disattiva l\'interruttore: Informazioni app › ⋮ › Consenti impostazioni con limitazioni.';

  @override
  String get news032BatteryTitle => 'Tieni attivo Linksy';

  @override
  String get news032BatteryBody =>
      'Impostazioni › Connessione › Tieni attivo Linksy mostra cosa cambiare in base alla marca del telefono perché Linksy resti attivo in background.';

  @override
  String get settingsReduceMotion => 'Riduci movimento';

  @override
  String get settingsReduceMotionCaption =>
      'Le schermate appaiono in dissolvenza invece di scorrere, e i pulsanti si attenuano invece di rimpicciolirsi.';

  @override
  String get deviceDeck => 'Deck';

  @override
  String deviceDeckCaption(String name) {
    return 'I tuoi pulsanti per $name';
  }

  @override
  String get deckEdit => 'Modifica';

  @override
  String get deckDone => 'Fine';

  @override
  String deckAsking(String name) {
    return 'Chiedo a $name cosa può fare il deck…';
  }

  @override
  String deckAway(String name) {
    return '$name non è connesso. Il deck funziona appena lo è.';
  }

  @override
  String deckNothingOffered(String name) {
    return '$name non permette ancora nulla al deck. Attiva le sue azioni in Linksy sul computer.';
  }

  @override
  String get deckEmptyPage =>
      'Ancora niente qui. Tocca Modifica, poi Aggiungi.';

  @override
  String get deckAdd => 'Aggiungi';

  @override
  String get deckAddTitle => 'Aggiungi al deck';

  @override
  String get deckUnavailable => 'Non disponibile';

  @override
  String get deckGroupMedia => 'Media';

  @override
  String get deckGroupSound => 'Audio';

  @override
  String get deckGroupSystem => 'Sistema';

  @override
  String get deckGroupCommands => 'Comandi';

  @override
  String get deckKindButton => 'Pulsante';

  @override
  String get deckKindToggle => 'Attivo o no';

  @override
  String get deckKindSlider => 'Cursore';

  @override
  String get deckSize => 'Dimensione';

  @override
  String get deckSizeSmall => 'Piccolo';

  @override
  String get deckSizeWide => 'Largo';

  @override
  String get deckSizeTall => 'Alto';

  @override
  String get deckSizeBig => 'Grande';

  @override
  String get deckSizeRow => 'Riga intera';

  @override
  String get deckColor => 'Colore';

  @override
  String get deckIcon => 'Icona';

  @override
  String get deckRemove => 'Rimuovi dal deck';

  @override
  String get deckNewPage => 'Nuova pagina';

  @override
  String get deckRemovePage => 'Rimuovi questa pagina';

  @override
  String get deckMoveHint =>
      'Tieni premuto un pulsante e trascinalo per spostarlo.';

  @override
  String get settingsGallery => 'Foto sui tuoi computer';

  @override
  String get settingsGalleryCaption =>
      'I tuoi computer possono sfogliare le foto e i video di questo telefono e salvare quelli che scegli.';

  @override
  String get settingsGalleryDenied =>
      'Consenti a Linksy di vedere le tue foto nelle impostazioni di Android.';

  @override
  String get deckGroupNetwork => 'Rete';

  @override
  String get deckGroupPower => 'Energia';

  @override
  String get deckThemeTitle => 'Tema';

  @override
  String deckThemeAsMade(String name) {
    return 'Come su $name';
  }

  @override
  String get deckThemesShared => 'Anche sul computer';

  @override
  String get deckThemesPhone => 'Solo su questo telefono';

  @override
  String get deckThemeStock => 'Standard';

  @override
  String get deckThemeDots => 'Matrice a punti';

  @override
  String get deckThemeEink => 'E-Ink';

  @override
  String get deckThemeTerm => 'Terminale';

  @override
  String get deckThemePixel => 'Pixel';

  @override
  String get deckThemeSignal => 'Signal';

  @override
  String get deckThemeGlass => 'Vetro';

  @override
  String get deckThemeMidnight => 'Mezzanotte';

  @override
  String deckNotAvailable(String name) {
    return 'Non disponibile su $name';
  }

  @override
  String get deckAwayShort => 'Non connesso';

  @override
  String deckAwayNote(String name) {
    return '$name non è connesso. I riquadri funzionano appena lo è.';
  }

  @override
  String get deckNothingPlaying => 'Niente in riproduzione';

  @override
  String get deckPickPlayer => 'Quale lettore controllare';

  @override
  String get deckDisplay => 'Visualizzazione';

  @override
  String get deckFullScreen => 'Schermo intero';

  @override
  String get deckFullScreenCaption =>
      'Nasconde le barre di stato e di navigazione. Scorri dal bordo per vederle.';

  @override
  String get deckSwipeForMenu => 'Scorri dall\'alto per il menu';

  @override
  String get deckFromPhone => 'Da questo telefono';

  @override
  String get deckShortcut => 'Scorciatoia';

  @override
  String get deckTypeText => 'Digita testo';

  @override
  String get deckOpenLink => 'Apri link';

  @override
  String get deckKeys => 'Tasti';

  @override
  String get deckKeyHint => 'Un tasto: T, F5, Tab, Left…';

  @override
  String get deckTextHint => 'Cosa digitare sul computer';

  @override
  String get deckLinkHint => 'Indirizzo, come example.com';

  @override
  String get deckSetUpFirst =>
      'Prima configuralo: tienilo premuto per modificarlo';

  @override
  String get deckShow => 'Mostra';

  @override
  String get deckShowBoth => 'Icona e nome';

  @override
  String get deckShowIcon => 'Icona';

  @override
  String get deckShowName => 'Nome';

  @override
  String get deckLookSize => 'Dimensione del contenuto';

  @override
  String get deckSmall => 'Piccolo';

  @override
  String get deckMedium => 'Medio';

  @override
  String get deckLarge => 'Grande';

  @override
  String get deckRealCovers => 'Copertine così come sono';

  @override
  String get deckRealCoversCaption => 'Senza i punti o i pixel del tema';

  @override
  String deckNoLayouts(String name) {
    return '$name non ha ancora un deck per questo telefono. Creane uno in Linksy sul computer.';
  }

  @override
  String get news034TurnOnBody =>
      'Attivali dalla scheda nella schermata iniziale: la Posta in arrivo e la Galleria del computer si riempiono da sole.';

  @override
  String get news034SaveTitle => 'Scegli dove vanno i file';

  @override
  String get news034SaveBody =>
      'Impostazioni › File › Posizione di salvataggio: toccala per scegliere un\'altra cartella per ciò che ricevi.';

  @override
  String get news033DeckTitle => 'Deck: pulsanti per il tuo computer';

  @override
  String get news033DeckBody =>
      'Riproduci, volume, muto, Wi-Fi e i tuoi comandi, disposti in Linksy sul computer e usati da qui: la sua pagina › Controlla › Deck. Tieni premuto il nome del deck per cambiarne l\'aspetto. Serve il Linksy più recente sul computer.';

  @override
  String get news033PhotosTitle => 'Le tue foto sul tuo computer';

  @override
  String get news033PhotosBody =>
      'La Galleria di un computer sfoglia le foto e i video di questo telefono, pagina per pagina, e salva quelli che scegli. Impostazioni › File › Foto sui tuoi computer.';

  @override
  String get news033MessagesTitle => 'Messaggi precedenti';

  @override
  String get news033MessagesBody =>
      'Sul computer, una conversazione mostra anche i messaggi precedenti, e Rispondi funziona ancora per un giorno dopo che la notifica è sparita.';

  @override
  String get onboardingMessages => 'Messaggi sui tuoi computer';

  @override
  String get onboardingMessagesDetail =>
      'Leggi e rispondi a messaggi e notifiche nella Posta in arrivo del computer.';

  @override
  String get onboardingGalleryDetail =>
      'Sfoglia le foto e i video di questo telefono nella Galleria del computer. Quando Android lo chiede, scegli Consenti tutto.';

  @override
  String get homeTurnOnTitle => 'I tuoi messaggi e foto sui tuoi computer';

  @override
  String get homeTurnOnBody =>
      'Trovali nella Posta in arrivo e nella Galleria del computer.';

  @override
  String get homeTurnOnMessages => 'Attiva i messaggi';

  @override
  String get homeTurnOnPhotos => 'Attiva le foto';

  @override
  String turnOnAskMessages(String name) {
    return '$name chiede di mostrare i messaggi di questo telefono';
  }

  @override
  String turnOnAskPhotos(String name) {
    return '$name chiede di mostrare le foto di questo telefono';
  }

  @override
  String get turnOnNow => 'Attiva';

  @override
  String get settingsDemoAsk => 'Un computer lo chiede, tra 4 secondi';

  @override
  String get noticeAccessStepSwitch =>
      'Apri Accesso alle notifiche e attiva Linksy. Se l\'interruttore è disattivato, toccalo lo stesso: Android rifiuta, ed è questo che rende possibile il passaggio successivo.';

  @override
  String get noticeAccessOpen => 'Apri Accesso alle notifiche';

  @override
  String get phoneClipboard => 'Invia appunti';

  @override
  String phoneClipboardCaption(String name) {
    return 'Ciò che è copiato qui va su $name';
  }

  @override
  String get phoneNoteHint => 'Una nota o un link';

  @override
  String get phoneSend => 'Invia';

  @override
  String phoneFind(String name) {
    return 'Trova $name';
  }

  @override
  String get phoneFindCaption => 'Squilla forte, anche in silenzioso';

  @override
  String get phoneWhere => 'Dov\'è?';

  @override
  String get phoneWhereCaption => 'Chiede la posizione, una volta';

  @override
  String phoneWhereRefused(String name, String reason) {
    return '$name non ha detto dov\'è: $reason';
  }

  @override
  String get phoneFromThis => 'Da questo telefono';

  @override
  String get phonePhotos => 'Foto e video';

  @override
  String get phonePhotosCaption => 'Per giorno o album';

  @override
  String get phoneAllowPhotos => 'Consenti foto';

  @override
  String get phoneAllowPhotosCaption =>
      'Linksy ne ha bisogno per mostrare qui le tue foto. Nulla parte finché non lo invii.';

  @override
  String get phoneFiles => 'File e cartelle';

  @override
  String get phoneFilesCaption => 'Con il selettore file di Android';

  @override
  String get phoneChooseFiles => 'Scegli file';

  @override
  String get phoneChooseFolder => 'Scegli una cartella';

  @override
  String get phoneApps => 'App';

  @override
  String get phoneAppsCaption => 'Invia un\'app o aggiornala';

  @override
  String get phoneAppsNote =>
      'Dati e accessi di un\'app non si spostano. Le app che controllano una licenza o un account potrebbero non avviarsi.';

  @override
  String get phoneAppsSearch => 'Cerca app';

  @override
  String get phoneSortName => 'Nome';

  @override
  String get phoneSortSize => 'Dimensione';

  @override
  String phoneAppNotThere(String name) {
    return 'Non su $name';
  }

  @override
  String get phoneAppUpdate => 'Aggiorna (lì è più vecchia)';

  @override
  String get phoneAppSame => 'Già presente';

  @override
  String get phoneAppNewer => 'Più recente lì';

  @override
  String phoneAppOtherSigner(String name) {
    return '$name ce l\'ha da un altro sviluppatore. Android non può aggiornarla, solo sostituirla, e così i suoi dati vengono cancellati.';
  }

  @override
  String get phoneAllAlbums => 'Tutte';

  @override
  String get phoneNoPhotos => 'Ancora nessuna foto qui';

  @override
  String get phoneNoApps => 'Nessuna app da inviare';

  @override
  String phoneSelected(int count, String size) {
    return '$count selezionati · $size';
  }

  @override
  String phoneSendTo(String name) {
    return 'Invia a $name';
  }

  @override
  String get phoneClear => 'Svuota';

  @override
  String get routeDirect => 'Collegamento diretto';

  @override
  String get routeLan => 'Stessa rete';

  @override
  String get routeAway => 'Via internet · usa i dati mobili';

  @override
  String get routeUsb => 'Cavo';

  @override
  String routeAbout(String time) {
    return 'circa $time';
  }

  @override
  String get routeSettingUp => 'Preparazione del collegamento diretto…';

  @override
  String routeNotDirect(String reason) {
    return 'Impossibile andare diretto: $reason. Invio tramite la rete.';
  }

  @override
  String warnNoRoom(String name, String free, String size) {
    return '$name ha $free liberi e questo è $size';
  }

  @override
  String warnWillAsk(String name) {
    return '$name chiederà prima di accettare';
  }

  @override
  String warnCantInstall(String name) {
    return '$name deve prima consentire le installazioni da Linksy';
  }

  @override
  String warnCantInstallHow(String name) {
    return 'Su $name: Impostazioni di Android › App › Accesso speciale › Installa app sconosciute › Linksy.';
  }

  @override
  String get mobileDataTitle => 'Inviare via internet?';

  @override
  String mobileDataAsk(String size) {
    return 'Passa da internet e usa circa $size di dati mobili.';
  }

  @override
  String phoneInstallAsk(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Installare $count app da $name?',
      one: 'Installare un\'app da $name?',
    );
    return '$_temp0';
  }

  @override
  String get phoneAppNew => 'Nuova';

  @override
  String get phoneAppUpdateShort => 'Aggiornamento';

  @override
  String get phoneInstall => 'Installa';

  @override
  String get phoneInstallAllowBody =>
      'Android ha bisogno del tuo ok una volta perché Linksy installi app. Attiva Consenti da questa origine e torna qui.';

  @override
  String get phoneInstallAllow => 'Consenti installazioni';

  @override
  String phoneInstalled(String app) {
    return '$app è installata';
  }

  @override
  String phoneInstallCancelled(String app) {
    return '$app non è stata installata';
  }

  @override
  String phoneInstallMismatch(String app, String name) {
    return '$app non è ciò che $name aveva detto, quindi non è stata installata.';
  }

  @override
  String phoneInstallOtherSigner(String app) {
    return '$app su questo telefono è di un altro sviluppatore. Android non può aggiornarla.';
  }

  @override
  String phoneInstallFailed(String app, String reason) {
    return '$app non è stata installata: $reason';
  }

  @override
  String get news035PhonesTitle => 'Due telefoni, senza computer';

  @override
  String get news035PhonesBody =>
      'Apri un telefono associato: invia ciò che hai copiato, una nota o un link, fallo squillare, o scegli foto e file per giorno.';

  @override
  String get news035AppsTitle => 'Invia app a un altro telefono';

  @override
  String get news035AppsBody =>
      'Linksy mostra cosa manca o è più vecchio lì, e Android chiede prima di installare. Dati e accessi restano qui.';

  @override
  String get phoneNote => 'Nota';

  @override
  String get phoneWhereShort => 'Dove';

  @override
  String get phoneShelfPhotos => 'Foto';

  @override
  String get phoneSeeAll => 'Vedi tutto';

  @override
  String get phoneSelectDay => 'Scegli il giorno';

  @override
  String get phoneHistory => 'Cronologia';

  @override
  String get deviceSnap => 'Foto';

  @override
  String snapSent(String name) {
    return 'Foto inviata a $name';
  }

  @override
  String copySent(String name) {
    return 'Copiato su $name';
  }

  @override
  String get usbConnectCable => 'Connetti con cavo USB';

  @override
  String get settingsSendCopied => 'Invia ciò che copi';

  @override
  String get settingsSendCopiedCaption =>
      'Ogni volta che torni su Linksy, ciò che hai copiato va ai computer connessi. Anche le password, quindi lascialo disattivato se hai dubbi.';

  @override
  String get doctorTitle => 'Perché non vedo il mio computer?';

  @override
  String get doctorCaption => 'Trova cosa lo impedisce e cosa fare';

  @override
  String get doctorAllGood => 'Nessun problema su questo telefono';

  @override
  String get doctorAllGoodDetail =>
      'Se il computer continua a non apparire, potrebbe bloccarlo il firewall, oppure Linksy non è in esecuzione lì.';

  @override
  String get doctorWifi => 'Il Wi-Fi non è connesso';

  @override
  String get doctorWifiDetail => 'Connettiti alla stessa rete del computer.';

  @override
  String get doctorHeard => 'Nessun dispositivo rilevato su questa rete';

  @override
  String get doctorHeardDetail =>
      'Il computer potrebbe essere in sospensione o su un\'altra rete, oppure questo router separa i dispositivi, come le reti ospiti.';

  @override
  String get doctorVpn => 'Una VPN è attiva';

  @override
  String get doctorVpnDetail =>
      'Può nascondere il computer a questo telefono. Disattivala o consenti le reti locali.';

  @override
  String get doctorBattery => 'Il risparmio batteria può fermare Linksy';

  @override
  String doctorBatteryDetail(String maker) {
    return 'I telefoni $maker possono chiudere Linksy in background.';
  }

  @override
  String get doctorPowerSave => 'Il risparmio energetico è attivo';

  @override
  String get doctorPowerSaveDetail =>
      'Limita ciò che Linksy può fare a schermo spento.';

  @override
  String get doctorDataSaver => 'Il risparmio dati è attivo';

  @override
  String get doctorDataSaverDetail =>
      'Può impedire a Linksy di connettersi in background.';

  @override
  String get doctorOpenSettings => 'Apri impostazioni';

  @override
  String get doctorShowHow => 'Mostrami come';

  @override
  String get doctorCheckAgain => 'Controlla di nuovo';

  @override
  String get news035DeckTitle => 'Crea il tuo deck sul telefono';

  @override
  String get news035DeckBody =>
      'Tocca la matita o tieni premuto un riquadro. Trascinalo, allargalo come vuoi e gli altri fanno spazio. Ruota il telefono per il deck orizzontale.';

  @override
  String get news035SnapTitle => 'Foto al computer';

  @override
  String get news035SnapBody =>
      'Scatta una foto dalla pagina di un computer o dal riquadro delle impostazioni rapide: arriva lì, pronta da incollare.';

  @override
  String get news035CopyTitle => 'Copia sul computer';

  @override
  String get news035CopyBody =>
      'Seleziona il testo in un\'app e scegli Copia sul computer. E se qualcosa non si connette, Impostazioni › Connessione spiega perché.';

  @override
  String get controlsNoDnd =>
      'Consenti prima a Linksy l\'accesso a Non disturbare sul telefono';

  @override
  String get controlsNoFlashlight => 'La torcia non può essere usata ora';

  @override
  String get controlsDenied => 'Android non lo ha consentito';

  @override
  String get snapNoCamera =>
      'Linksy ha bisogno dell\'autorizzazione della fotocamera';

  @override
  String snapAsked(String name) {
    return 'Scatta una foto per $name';
  }

  @override
  String get settingsComputerNotifications => 'Notifiche del tuo computer';

  @override
  String get settingsComputerNotificationsCaption =>
      'Le mostra qui, dopo averlo attivato anche sul computer per questo telefono';

  @override
  String get settingsDndAccess => 'Accesso a Non disturbare';

  @override
  String get settingsDndAccessCaption =>
      'Permette ai computer di cambiare Non disturbare qui';

  @override
  String get settingsDndAccessOn => 'Consentito: i computer possono cambiarlo';

  @override
  String get settingsTurnTaps => 'Ruota i tocchi in orizzontale';

  @override
  String get settingsTurnTapsCaption =>
      'Solo se i tocchi dal computer finiscono nel punto sbagliato con il telefono in orizzontale';

  @override
  String get deckDiscardTitle => 'Scartare le modifiche?';

  @override
  String get deckDiscard => 'Scarta';

  @override
  String get deckKeepEditing => 'Continua';

  @override
  String get deckUndo => 'Annulla';

  @override
  String get deckRedo => 'Ripeti';

  @override
  String get deckCopy => 'Copia';

  @override
  String get deckPage => 'Pagina';

  @override
  String deckPageN(int n) {
    return 'Pagina $n';
  }

  @override
  String deckPages(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pagine',
      one: '1 pagina',
    );
    return '$_temp0';
  }

  @override
  String get deckRemoveShort => 'Rimuovi';

  @override
  String get deckNoRoom => 'Qui non c\'è spazio';

  @override
  String get deckFillForMe => 'Riempi per me';

  @override
  String get deckTryIt => 'Prova';

  @override
  String get deckLayouts => 'Layout';

  @override
  String get deckPortrait => 'Verticale';

  @override
  String get deckLandscape => 'Orizzontale';

  @override
  String get deckAddSearch => 'Cerca cosa può fare';

  @override
  String get deckLive => 'Dal vivo sul deck';

  @override
  String get deckSuggested => 'Suggeriti';

  @override
  String get deckMusic => 'Musica';

  @override
  String get deckClock => 'Orologio';

  @override
  String get deckName => 'Nome';

  @override
  String get deckDoes => 'Cosa fa';

  @override
  String get deckAccent => 'Accento';

  @override
  String get deckRename => 'Rinomina';

  @override
  String get deckNewLayout => 'Inizia da';

  @override
  String get deckBlank => 'Vuoto';

  @override
  String get deckPresenter => 'Presentatore';

  @override
  String get deckLandscapeFromPortrait => 'Crea orizzontale da verticale';

  @override
  String get deckMade => 'Fatto, guarda in Orizzontale';

  @override
  String deckUseComputers(String name) {
    return 'Usa quello di $name';
  }

  @override
  String deckSavedHere(String name) {
    return 'Salvato su questo telefono per ora. $name tiene il suo finché non potrà ricevere questo.';
  }

  @override
  String get deckWidth => 'Larghezza';

  @override
  String get deckHeight => 'Altezza';

  @override
  String get deckStartFromPortrait => 'Parti dal deck verticale';

  @override
  String get deckStartEmpty => 'Inizia vuoto';

  @override
  String get remoteMiddle => 'Centrale';

  @override
  String get remoteMiddleClick => 'Clic centrale';

  @override
  String get remoteSendText => 'Scrivi';

  @override
  String get remoteSendTextCaption =>
      'Scrivi qui con lo scorrimento, le parole e le correzioni della tua tastiera, poi invialo dove si trova il cursore del computer.';

  @override
  String get remoteSendTextHint => 'Un messaggio, una ricerca, una riga lunga…';

  @override
  String get remoteSendTextGo => 'Invia al computer';

  @override
  String get settingsEdgeScroll => 'Striscia di scorrimento';

  @override
  String get settingsEdgeScrollCaption =>
      'Un dito lungo il bordo destro del touchpad scorre, per usarlo con una mano.';

  @override
  String get settingsKeyboardSuggestions => 'Suggerimenti della tastiera';

  @override
  String get settingsKeyboardSuggestionsCaption =>
      'Scrittura a scorrimento e suggerimenti di parole sulla tastiera del telecomando. Disattivato, ogni tasto parte appena lo premi.';

  @override
  String get deckGridTitle => 'Griglia';

  @override
  String deckGridColumns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count colonne',
      one: '1 colonna',
    );
    return '$_temp0';
  }

  @override
  String deckGridRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count righe',
      one: '1 riga',
    );
    return '$_temp0';
  }

  @override
  String get deckGridBigger => 'Riquadri più grandi';

  @override
  String get deckGridSmaller => 'Riquadri più piccoli';

  @override
  String get homeQuickMore => 'Altro';

  @override
  String get deckGauges => 'Il computer ora';

  @override
  String get deckStatCpu => 'CPU';

  @override
  String get deckStatRam => 'Memoria';

  @override
  String get deckStatSwap => 'Swap';

  @override
  String get deckStatDisk => 'Disco';

  @override
  String get deckStatBattery => 'Batteria';

  @override
  String get deckStatTemp => 'Temperatura';

  @override
  String get deckStatDown => 'Download';

  @override
  String get deckStatUp => 'Upload';

  @override
  String get deckStatUptime => 'Acceso da';

  @override
  String get deckThemeFluoro => 'Fluoro';

  @override
  String get deckThemePads => 'Pad';

  @override
  String get deckThemeCrystal => 'Cristallo';

  @override
  String get ctlTextNotAllowed =>
      'Non inviato: il telefono non l\'ha consentito';

  @override
  String smsAskTitle(String name) {
    return '$name vuole inviare un SMS';
  }

  @override
  String smsAskTo(String to) {
    return 'A $to';
  }

  @override
  String smsAskAlways(String name) {
    return 'Non chiedere più per $name';
  }

  @override
  String get smsAskSend => 'Invia';

  @override
  String get smsAskDont => 'Non inviare';

  @override
  String get settingsBluetooth => 'Bluetooth senza Wi-Fi';

  @override
  String get settingsBluetoothCaption =>
      'Notifiche, appunti e file piccoli. Consuma più batteria.';

  @override
  String get settingsBluetoothOff => 'Attiva il Bluetooth su questo telefono.';

  @override
  String get settingsBluetoothDenied =>
      'Consenti “Dispositivi nelle vicinanze” a Linksy.';

  @override
  String get settingsBluetoothUnpaired =>
      'Associa prima il computer nelle impostazioni Bluetooth di Android.';

  @override
  String get commonConnectedByBluetooth => 'Connesso via Bluetooth';

  @override
  String get errorNeedsWifi =>
      'Il Bluetooth è troppo lento per questo. Usa lo stesso Wi-Fi o il cavo USB.';

  @override
  String get otherBuildMovedTitle =>
      'Le notifiche non sono più in questa versione';

  @override
  String get otherBuildTitle => 'Serve la versione Play Protect';

  @override
  String get otherBuildBody =>
      'In alcuni paesi Google Play Protect blocca l\'installazione delle app che possono leggere notifiche o SMS, quindi questa versione di Linksy non lo fa più. La versione Play Protect fa entrambe le cose. Si installa sopra questa e mantiene dispositivi e impostazioni. Android chiederà di nuovo l\'accesso alle notifiche.';

  @override
  String get otherBuildInstall => 'Installa la versione Play Protect';

  @override
  String get otherBuildHelp => 'Se Google la blocca';

  @override
  String get otherBuildKeep => 'Tieni questa versione';

  @override
  String get otherBuildAllow =>
      'Consenti a Linksy di installare app, poi riprova.';

  @override
  String get otherBuildSetting =>
      'Non è in questa versione di Linksy. Tocca per ottenere quella che ce l\'ha.';
}
