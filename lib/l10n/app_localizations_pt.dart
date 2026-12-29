// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Linksy';

  @override
  String get onboardingWelcome => 'Boas-vindas ao Linksy';

  @override
  String get onboardingChooseLanguage => 'Escolha seu idioma';

  @override
  String get onboardingLanguageHint =>
      'Você pode mudar depois em Configurações.';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingSetUpTitle => 'Configure o Linksy';

  @override
  String get onboardingSetUpSubtitle =>
      'Escolha o que o Linksy pode fazer. Nada sai deste celular sem você dizer.';

  @override
  String get onboardingNotifications => 'Notificações';

  @override
  String get onboardingNotificationsDetail =>
      'Arquivos chegando e quando um computador usa sua tela, câmera ou microfone, com um botão para parar.';

  @override
  String get onboardingCamera => 'Câmera';

  @override
  String get onboardingCameraDetail =>
      'Lê os códigos QR de pareamento e deixa um computador usá-la como webcam quando você permitir.';

  @override
  String get onboardingAway => 'Fora de casa';

  @override
  String get onboardingAwayDetail =>
      'Acesse seus computadores pela internet quando não estiver no mesmo Wi-Fi. Criptografado de ponta a ponta.';

  @override
  String get onboardingBackground => 'Continuar em segundo plano';

  @override
  String get onboardingBackgroundDetail =>
      'Arquivos e chamadas continuam funcionando com o Linksy fechado. Mostra uma notificação discreta.';

  @override
  String get onboardingFolder => 'Compartilhar uma pasta com computadores';

  @override
  String get onboardingFolderDetail =>
      'Seus computadores podem abrir uma pasta que você escolher no app Arquivos deles.';

  @override
  String get onboardingPhotos => 'Pasta de backup de fotos';

  @override
  String get onboardingPhotosDetail =>
      'Escolha a pasta da câmera para fazer backup das fotos novas em um computador. Ativado por computador.';

  @override
  String get onboardingLocate => 'Deixar computadores localizarem este celular';

  @override
  String get onboardingLocateDetail =>
      'Um computador pode perguntar onde este celular está, uma vez. Nada é guardado.';

  @override
  String get onboardingAllow => 'Permitir';

  @override
  String get onboardingAllowed => 'Permitido';

  @override
  String get onboardingChooseFolder => 'Escolher';

  @override
  String onboardingFolderChosen(String folder) {
    return '“$folder”';
  }

  @override
  String get onboardingAnytime =>
      'Você pode ativar ou desativar qualquer um destes a qualquer momento em Configurações.';

  @override
  String get onboardingStart => 'Começar a usar o Linksy';

  @override
  String get onboardingBack => 'Voltar';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get languageDone => 'Concluído';

  @override
  String get ctlClipboardFileTooBig =>
      'Só cabe na área de transferência um arquivo de até 10 MB.';

  @override
  String get ctlClipboardCopyFailed =>
      'Não foi possível colocar na área de transferência';

  @override
  String get ctlLocateOff =>
      'A localização está desativada no Linksy deste celular';

  @override
  String get ctlTextsOff => 'O SMS está desativado no Linksy neste telefone';

  @override
  String get ctlYourComputer => 'seu computador';

  @override
  String get ctlAnd => 'e';

  @override
  String ctlKeepingLocked(String names) {
    return 'Mantendo $names bloqueado quando você sair';
  }

  @override
  String get ctlStayingConnected => 'Mantendo a conexão com seus computadores';

  @override
  String ctlTransferRequest(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name quer enviar $count arquivos para você',
      one: '$name quer enviar um arquivo para você',
    );
    return '$_temp0';
  }

  @override
  String get ctlClipboardEmpty => 'A área de transferência está vazia.';

  @override
  String get ctlClipboardTooMuch =>
      'A área de transferência tem texto demais para enviar.';

  @override
  String get ctlPing => 'Ping';

  @override
  String ctlPingFrom(String name) {
    return 'De $name';
  }

  @override
  String get ctlTextTooMuch => 'É texto demais para enviar.';

  @override
  String get ctlDeclined => 'Recusado';

  @override
  String get ctlScreenPermission =>
      'Compartilhar a tela precisa da permissão do Android para capturá-la.';

  @override
  String get ctlCameraPermission =>
      'O Linksy precisa da permissão da câmera para funcionar como webcam.';

  @override
  String get ctlMicrophonePermission =>
      'O Linksy precisa da permissão do microfone para ser um microfone.';

  @override
  String get ctlTerminalTitle => 'Terminal';

  @override
  String get errorThatDevice => 'Esse dispositivo';

  @override
  String get errorOtherDevice => 'O outro dispositivo';

  @override
  String get errorComputerOnCable => 'O computador no cabo';

  @override
  String errorDeviceAt(String address) {
    return 'O dispositivo em $address';
  }

  @override
  String errorUnreachable(String name) {
    return '$name não está acessível. Verifique se está ligado e nesta rede.';
  }

  @override
  String errorDeclined(String name) {
    return '$name recusou.';
  }

  @override
  String errorTimeout(String name) {
    return '$name não respondeu a tempo.';
  }

  @override
  String errorNotPaired(String name) {
    return '$name não está mais pareado. Pareie de novo para compartilhar.';
  }

  @override
  String errorUnsupported(String name) {
    return '$name ainda não consegue fazer isso.';
  }

  @override
  String errorNotFromAway(String name) {
    return '$name só permite isso na mesma rede. O dono pode permitir tudo fora de casa para este celular.';
  }

  @override
  String get errorInvalid => 'Não deu certo.';

  @override
  String get errorSomethingWrong => 'Algo deu errado.';

  @override
  String errorSomethingWrongDetail(String detail) {
    return 'Algo deu errado: $detail';
  }

  @override
  String get terminalRefusedComputer => 'O computador';

  @override
  String get terminalRefusedCode => 'Código errado.';

  @override
  String terminalRefusedCodeTries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Código errado, restam $count tentativas.',
      one: 'Código errado, resta $count tentativa.',
    );
    return '$_temp0';
  }

  @override
  String terminalRefusedLocked(String name) {
    return 'Códigos errados demais. Desbloqueie o terminal em $name.';
  }

  @override
  String terminalRefusedOff(String name) {
    return 'Em $name, abra a página deste celular e permita o terminal lá.';
  }

  @override
  String terminalRefusedAway(String name) {
    return '$name só permite um terminal na mesma rede, a menos que “Permitir tudo fora de casa” esteja ativado lá.';
  }

  @override
  String terminalRefusedUnsupported(String name) {
    return '$name não consegue abrir um terminal.';
  }

  @override
  String terminalRefusedLimit(String name) {
    return 'Já há 8 terminais rodando em $name para este celular. Feche um primeiro.';
  }

  @override
  String terminalRefusedDeclined(String name) {
    return '$name não permitiu.';
  }

  @override
  String modelDescription(String os, String kind) {
    return '$kind $os';
  }

  @override
  String get modelKindDesktop => 'Desktop';

  @override
  String get modelKindLaptop => 'Notebook';

  @override
  String get modelKindPhone => 'Celular';

  @override
  String get modelKindTablet => 'Tablet';

  @override
  String get modelOsUnknown => 'desconhecido';

  @override
  String get deviceNothingOfKind => 'Nada desse tipo ainda.';

  @override
  String deviceBattery(int level) {
    return '$level%';
  }

  @override
  String deviceBatteryCharging(int level) {
    return '$level%, carregando';
  }

  @override
  String deviceReachableUntil(String day) {
    return 'Acessível fora de casa até $day';
  }

  @override
  String get deviceLocksWhenLeave =>
      'Bloqueia quando você sai com este celular';

  @override
  String get deviceBack => 'Voltar';

  @override
  String get deviceMore => 'Mais';

  @override
  String deviceShortId(String id) {
    return 'ID $id';
  }

  @override
  String get deviceChangePicture => 'Trocar imagem';

  @override
  String get deviceAddPicture => 'Adicionar imagem';

  @override
  String get deviceRemovePicture => 'Remover imagem';

  @override
  String get deviceForgetThis => 'Esquecer este dispositivo';

  @override
  String deviceForgetTitle(String name) {
    return 'Esquecer $name?';
  }

  @override
  String get deviceForgetBody =>
      'Você vai precisar parear de novo para compartilhar com ele. A atividade dele neste celular também é apagada.';

  @override
  String get deviceForget => 'Esquecer';

  @override
  String get deviceCancel => 'Cancelar';

  @override
  String get deviceSendFiles => 'Enviar arquivos';

  @override
  String get deviceSendFilesCaption => 'Fotos, documentos, qualquer coisa';

  @override
  String get deviceClipboard => 'Área de transferência';

  @override
  String get deviceClipboardCaption => 'Envie o que você copiou';

  @override
  String get devicePing => 'Ping';

  @override
  String get devicePingCaption => 'Fazer soar';

  @override
  String get deviceRemote => 'Controle';

  @override
  String get deviceRemoteCaption => 'Touchpad e slides';

  @override
  String get deviceRinging => 'Tocando…';

  @override
  String get deviceFindIt => 'Encontrar';

  @override
  String get deviceTapToStop => 'Toque para parar';

  @override
  String get deviceFindItCaption => 'Fazer tocar bem alto';

  @override
  String get devicePrevious => 'Anterior';

  @override
  String get devicePause => 'Pausar';

  @override
  String get devicePlay => 'Reproduzir';

  @override
  String get deviceNext => 'Próxima';

  @override
  String deviceAllowOn(String name) {
    return 'Permita em $name…';
  }

  @override
  String get deviceSeeScreen => 'Ver a tela dele';

  @override
  String get deviceSeeScreenCaption => 'Assista aqui ou controle com o toque';

  @override
  String get deviceWatch => 'Assistir';

  @override
  String get deviceControl => 'Controlar';

  @override
  String get deviceTerminal => 'Terminal';

  @override
  String deviceTerminalShell(String name) {
    return 'Um shell em $name, protegido pelo código dele';
  }

  @override
  String deviceTerminalsOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count terminais abertos',
      one: '$count terminal aberto',
    );
    return '$_temp0';
  }

  @override
  String get deviceFilterAll => 'Tudo';

  @override
  String get deviceFilterFiles => 'Arquivos';

  @override
  String get deviceFilterClipboard => 'Área de transferência';

  @override
  String get deviceFilterLinks => 'Links';

  @override
  String get deviceFilterShowAll => 'Mostrar tudo';

  @override
  String get deviceFilterShowFiles => 'Mostrar arquivos';

  @override
  String get deviceFilterShowClipboard => 'Mostrar área de transferência';

  @override
  String get deviceFilterShowLinks => 'Mostrar links';

  @override
  String get deviceActivity => 'Atividade';

  @override
  String deviceReadyWhenAsks(String name) {
    return 'Pronto quando $name pedir';
  }

  @override
  String get deviceWebcam => 'Webcam';

  @override
  String get deviceInUseNow => 'Em uso agora';

  @override
  String get deviceControls => 'Controles';

  @override
  String get deviceMicrophone => 'Microfone';

  @override
  String get deviceStop => 'Parar';

  @override
  String get deviceSecondDisplay => 'Segunda tela';

  @override
  String get deviceShowingNow => 'Exibindo agora';

  @override
  String deviceReadySize(int width, int height) {
    return 'Pronto · $width × $height';
  }

  @override
  String get devicePhoneAs => 'Este celular como';

  @override
  String deviceStartedOn(String name) {
    return 'Iniciado em $name';
  }

  @override
  String get deviceFasterOverUsb => 'Mais rápido e estável com um cabo USB.';

  @override
  String get deviceBackUpPhotos => 'Fazer backup de fotos';

  @override
  String devicePhotosGoTo(String name) {
    return 'As fotos novas vão para a pasta Imagens de $name';
  }

  @override
  String devicePhotosDeclined(String name) {
    return '$name não aceita fotos. Ative “Importar fotos dos celulares” lá.';
  }

  @override
  String devicePhotosFrom(String folder) {
    return 'De $folder';
  }

  @override
  String get devicePhotosFromCamera => 'Da pasta da câmera';

  @override
  String devicePhotosLast(String time) {
    return 'último $time';
  }

  @override
  String get deviceGetClipboard => 'Receber a área de transferência dele';

  @override
  String deviceGetClipboardDetail(String name) {
    return 'O texto copiado em $name chega aqui enquanto estiver conectado';
  }

  @override
  String get deviceSyncClipboard => 'Sincronizar área de transferência';

  @override
  String deviceSyncClipboardOn(String name) {
    return 'Ativado, em $name. O texto copiado lá chega aqui. O que você copia aqui vai para lá quando você abre o Linksy ou toca em Enviar área de transferência nas Configurações rápidas.';
  }

  @override
  String deviceSyncClipboardOff(String name) {
    return 'Desativado. Ative no Linksy em $name: na página deste telefone, depois Configurações.';
  }

  @override
  String get deviceAwayAll => 'Permitir tudo fora de casa';

  @override
  String get deviceAwayAllOn =>
      'Fora de casa também: esta tela, webcam, microfone e arquivos';

  @override
  String get deviceAwayAllOff =>
      'Fora de casa: área de transferência, links, arquivos, toque, fotos e controles';

  @override
  String get deviceNothingShared => 'Nada compartilhado ainda';

  @override
  String deviceNothingSharedBody(String name) {
    return 'Arquivos, textos copiados e pings entre este celular e $name aparecem aqui.';
  }

  @override
  String activityItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String activityQuoted(String text) {
    return '“$text”';
  }

  @override
  String get activityClipboardText => 'Texto copiado';

  @override
  String get activityPing => 'Ping';

  @override
  String get activityYourScreen => 'Sua tela';

  @override
  String get activityYourCamera => 'Sua câmera';

  @override
  String get activitySecondDisplay => 'Segunda tela';

  @override
  String get activityLink => 'Link';

  @override
  String get activityRangThisPhone => 'Fez este celular tocar';

  @override
  String get activityRangIt => 'Fez tocar';

  @override
  String get activityTouchpadKeyboard => 'Touchpad e teclado';

  @override
  String get activityItsScreen => 'A tela dele';

  @override
  String get activityYourMicrophone => 'Seu microfone';

  @override
  String get activityWhereThisPhone => 'Onde este celular está';

  @override
  String get activityWatchingNow => 'Assistindo agora';

  @override
  String get activityWatched => 'Assistida';

  @override
  String get activityInUseWebcam => 'Em uso como webcam';

  @override
  String get activityUsedWebcam => 'Usada como webcam';

  @override
  String get activityBeingControlled => 'Sendo controlada agora';

  @override
  String get activityWatchedControlled => 'Assistida e controlada';

  @override
  String get activityWatchedFromPhone => 'Assistida deste celular';

  @override
  String get activityInUseNow => 'Em uso agora';

  @override
  String get activityWasTouchpad => 'Este celular foi o touchpad dele';

  @override
  String get activityWasSecondDisplay => 'Este celular foi a segunda tela dele';

  @override
  String get activityLinkReceived => 'Link recebido';

  @override
  String get activityOpenedOnComputer => 'Aberto no computador';

  @override
  String get activityInUseMicrophone => 'Em uso como microfone';

  @override
  String get activityUsedMicrophone => 'Usado como microfone';

  @override
  String get activityNotTold => 'Não informado';

  @override
  String get activityToldWhere => 'Informou onde este celular está';

  @override
  String get activityAskedToFind => 'Pediu para encontrar este celular';

  @override
  String get activityToFindIt => 'Para encontrá-lo';

  @override
  String get activityDeclined => 'Recusado';

  @override
  String get activityFailed => 'Falhou';

  @override
  String get activityInProgress => 'Em andamento';

  @override
  String get activityReconnecting => 'Conexão perdida, continua quando voltar';

  @override
  String get activityCopiedHere => 'Copiado aqui';

  @override
  String get activityReceived => 'Recebido';

  @override
  String get activitySent => 'Enviado';

  @override
  String get activityStop => 'Parar';

  @override
  String get activityCancel => 'Cancelar';

  @override
  String get activityCopyAgain => 'Copiar de novo';

  @override
  String get activityCopied => 'Copiado';

  @override
  String get activityCopyLink => 'Copiar link';

  @override
  String get activityLinkCopied => 'Link copiado';

  @override
  String get activityNoAppForLink => 'Nenhum app aqui abre esse link.';

  @override
  String activityFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos',
      one: '$count arquivo',
    );
    return '$_temp0';
  }

  @override
  String activityFileMissing(String name) {
    return '$name não está mais lá.';
  }

  @override
  String activityNoAppForFile(String name) {
    return 'Nenhum app neste celular abre $name.';
  }

  @override
  String get activityWaitingForYou => 'Esperando você aceitar…';

  @override
  String get activityWaitingForDevice => 'Esperando o dispositivo aceitar…';

  @override
  String activityWaitingFor(String name) {
    return 'Esperando $name aceitar…';
  }

  @override
  String activityProgress(String done, String total) {
    return '$done de $total';
  }

  @override
  String get homeSettings => 'Configurações';

  @override
  String get homeYourDevices => 'Seus dispositivos';

  @override
  String get homeNearbyNotPaired => 'Por perto, não pareados';

  @override
  String get homeAddDevice => 'Adicionar dispositivo';

  @override
  String homeVisible(String name) {
    return '$name está visível neste Wi-Fi';
  }

  @override
  String get homeUpdateTitle => 'Atualize o Linksy para continuar conectando';

  @override
  String get homeUpdateBody =>
      'Seus computadores agora usam um Linksy mais novo que este app.';

  @override
  String get homeGetUpdate => 'Obter a atualização';

  @override
  String get homeSendFiles => 'Enviar arquivos';

  @override
  String get homePair => 'Parear';

  @override
  String get homeStepOpen => 'Abra o Linksy no seu computador';

  @override
  String get homeStepChoose => 'Escolha “Adicionar dispositivo”';

  @override
  String get homeStepScan => 'Escaneie com este celular';

  @override
  String get homeConnectTitle => 'Conecte seu\nprimeiro dispositivo';

  @override
  String get homeConnectSubtitle =>
      'Direto pelo seu Wi-Fi. Sem conta, sem nuvem.';

  @override
  String get pairingAddDevice => 'Adicionar dispositivo';

  @override
  String get pairingAddDeviceHint =>
      'No outro dispositivo, abra o Linksy e escolha “Adicionar dispositivo”.';

  @override
  String get pairingScanQr => 'Escanear código QR';

  @override
  String get pairingScanQrCaption => 'Mais rápido. Nada para digitar.';

  @override
  String get pairingByAddress => 'Parear por endereço';

  @override
  String get pairingByAddressCaption =>
      'Quando o outro dispositivo não é encontrado.';

  @override
  String pairingWith(String name) {
    return 'Pareando com $name…';
  }

  @override
  String get pairingWithOtherDevice => 'Pareando com o outro dispositivo…';

  @override
  String get pairingAddressHint =>
      'Está nas Preferências do Linksy no outro dispositivo.';

  @override
  String pairingPortHint(String port) {
    return 'Porta $port, a menos que você informe outra.';
  }

  @override
  String get pairingPair => 'Parear';

  @override
  String pairingWantsToPair(String name) {
    return '$name quer parear';
  }

  @override
  String pairingPairWith(String name) {
    return 'Parear com $name';
  }

  @override
  String get pairingCodeHint => 'As duas telas devem mostrar este código.';

  @override
  String pairingCodeLabel(String code) {
    return 'Código $code';
  }

  @override
  String get pairingCodesMatch => 'Os códigos batem';

  @override
  String get scanNeedsCamera =>
      'O Linksy precisa da câmera para ler o código de pareamento. Permita ou pareie por endereço.';

  @override
  String get scanCameraUnavailable => 'A câmera não está disponível.';

  @override
  String get scanFlashlight => 'Lanterna';

  @override
  String get scanTitle => 'Escaneie o código';

  @override
  String get scanWrongCode =>
      'Esse não é um código do Linksy. No computador, abra Linksy → Parear com código QR.';

  @override
  String get scanHint =>
      'No computador, abra o Linksy e escolha “Adicionar dispositivo”.';

  @override
  String get shareSheetPutOnClipboard => 'Colocar em uma área de transferência';

  @override
  String shareSheetSendFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enviar $count arquivos',
      one: 'Enviar $count arquivo',
    );
    return '$_temp0';
  }

  @override
  String get shareSheetOpenOnComputer => 'Abrir em um computador';

  @override
  String get shareSheetSendToClipboard =>
      'Enviar para uma área de transferência';

  @override
  String get shareSheetNoClipboardFiles =>
      'Nenhum dos seus computadores aceita arquivos na área de transferência ainda. Atualize o Linksy neles.';

  @override
  String get shareSheetNoComputers =>
      'Pareie um computador primeiro e depois compartilhe com ele de qualquer app.';

  @override
  String get shareSheetSendFileInstead => 'Enviar o arquivo';

  @override
  String get shareSheetClipboardInstead =>
      'Colocar na área de transferência do computador';

  @override
  String get shareSheetOpenLinkInstead => 'Abrir o link';

  @override
  String get shareSheetSendAsTextInstead =>
      'Enviar como texto para a área de transferência';

  @override
  String shareSheetPuttingOnClipboard(String name) {
    return 'Colocando na área de transferência de $name';
  }

  @override
  String get shareSheetPuttingOnClipboardUnnamed =>
      'Colocando na área de transferência do computador';

  @override
  String shareSheetOpened(String name) {
    return 'Aberto em $name';
  }

  @override
  String get shareSheetOpenedUnnamed => 'Aberto no computador';

  @override
  String shareSheetSentToClipboard(String name) {
    return 'Enviado para a área de transferência de $name';
  }

  @override
  String get shareSheetSentToClipboardUnnamed =>
      'Enviado para a área de transferência do computador';

  @override
  String shareSheetSentALink(String name) {
    return '$name enviou um link';
  }

  @override
  String get shareSheetOpen => 'Abrir';

  @override
  String get shareSheetCopyLink => 'Copiar link';

  @override
  String get shareSheetLinkCopied => 'Link copiado';

  @override
  String incomingSendingYou(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos',
      one: '$count arquivo',
    );
    return '$name está enviando $_temp0 para você';
  }

  @override
  String incomingTotal(String size) {
    return '$size no total';
  }

  @override
  String incomingMore(int count) {
    return '+ $count a mais';
  }

  @override
  String get incomingAccept => 'Aceitar';

  @override
  String get appInvalidPairingLink => 'Esse link de pareamento não é válido.';

  @override
  String appPairingFailed(String reason) {
    return 'O pareamento falhou: $reason';
  }

  @override
  String appCouldntPair(String name, String reason) {
    return 'Não foi possível parear com $name: $reason';
  }

  @override
  String appPairedWith(String name) {
    return 'Pareado com $name';
  }

  @override
  String appNotification(String name, String text) {
    return '$name: $text';
  }

  @override
  String appCopiedText(String name) {
    return 'Texto copiado de $name';
  }

  @override
  String appCopiedFile(String file, String name) {
    return '$file copiado de $name';
  }

  @override
  String get appCouldntStart => 'O Linksy não conseguiu iniciar';

  @override
  String get commonDismiss => 'Dispensar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonDecline => 'Recusar';

  @override
  String get commonClose => 'Fechar';

  @override
  String get commonNotNow => 'Agora não';

  @override
  String get commonConnected => 'Conectado';

  @override
  String get commonNearby => 'Por perto';

  @override
  String get commonNotNearby => 'Longe';

  @override
  String get commonUsbCable => 'Cabo USB';

  @override
  String get commonAwayFromHome => 'Fora de casa';

  @override
  String get commonSameWifi => 'Mesmo Wi-Fi';

  @override
  String get commonConnectedByUsb => 'Conectado por USB';

  @override
  String get commonConnectedAway => 'Conectado fora de casa';

  @override
  String commonBattery(int level) {
    return 'Bateria em $level por cento';
  }

  @override
  String commonBatteryCharging(int level) {
    return 'Bateria em $level por cento, carregando';
  }

  @override
  String formatBytesSmall(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bytes',
      one: '$count byte',
    );
    return '$_temp0';
  }

  @override
  String formatSecondsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'faltam $count segundos',
      one: 'falta $count segundo',
    );
    return '$_temp0';
  }

  @override
  String formatMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'faltam $count minutos',
      one: 'falta $count minuto',
    );
    return '$_temp0';
  }

  @override
  String formatHoursLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'faltam cerca de $count horas',
      one: 'falta cerca de $count hora',
    );
    return '$_temp0';
  }

  @override
  String get formatToday => 'Hoje';

  @override
  String get formatYesterday => 'Ontem';

  @override
  String get formatPhone => 'Celular';

  @override
  String get settingsBack => 'Voltar';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsSearch => 'Pesquisar nas configurações';

  @override
  String settingsNothingMatches(String query) {
    return 'Nada corresponde a “$query”';
  }

  @override
  String get settingsRecommended => 'Recomendado';

  @override
  String get settingsReceiving => 'Recebimento';

  @override
  String get settingsFiles => 'Arquivos';

  @override
  String get settingsSaveLocation => 'Local de salvamento';

  @override
  String settingsSaveLocationUse(String path) {
    return 'Usar $path';
  }

  @override
  String get settingsSaveLocationPath => 'Downloads › Linksy';

  @override
  String get settingsAcceptFromMyDevices => 'Aceitar dos meus dispositivos';

  @override
  String get settingsAcceptFromMyDevicesCaption =>
      'Arquivos de dispositivos pareados chegam sem perguntar.';

  @override
  String get settingsConnection => 'Conexão';

  @override
  String get settingsWays => 'Como alcança seus computadores';

  @override
  String get settingsStayConnected => 'Manter conectado';

  @override
  String get settingsStayConnectedCaption =>
      'Compartilhamento mais rápido com dispositivos por perto. Usa mais bateria.';

  @override
  String get settingsKeepRunning => 'Continuar em segundo plano';

  @override
  String get settingsKeepRunningCaption =>
      'Arquivos, backup de fotos e chamadas continuam funcionando com o Linksy fechado. Mostra uma notificação discreta.';

  @override
  String get settingsStartAtBoot => 'Iniciar quando o telefone ligar';

  @override
  String get settingsStartAtBootCaption =>
      'Depois de reiniciar, seus computadores veem este telefone sem abrir o Linksy. Mostra uma notificação discreta.';

  @override
  String get settingsAwayFromHome => 'Fora de casa';

  @override
  String get settingsAwayFromHomeCaption =>
      'Acesse seus computadores pela internet quando não estiver na mesma rede, por uma semana depois da última vez que esteve. Criptografado de ponta a ponta.';

  @override
  String get settingsRelay => 'Servidor de relay';

  @override
  String get settingsRelayDefault => 'O do Linksy';

  @override
  String get settingsRelayCaption =>
      'O endereço de um relay hospedado por você, como https://relay.example.com. Deixe vazio para usar o do Linksy. Defina o mesmo relay em todos os dispositivos.';

  @override
  String get settingsWithYourComputers => 'Com seus computadores';

  @override
  String get settingsPauseMusic => 'Pausar música durante chamadas';

  @override
  String get settingsPauseMusicCaption =>
      'Seus computadores pausam o que está tocando enquanto uma chamada toca ou está em andamento, e retomam depois.';

  @override
  String get settingsBrowseFiles =>
      'Deixar computadores navegarem nos arquivos';

  @override
  String get settingsFilesFolder => 'Uma pasta que você escolher';

  @override
  String get settingsFilesAll => 'Todos os arquivos';

  @override
  String get settingsFilesAllCaption =>
      'Seus computadores podem abrir qualquer arquivo deste telefone.';

  @override
  String get settingsFilesAllAllow =>
      'Permita “Acesso a todos os arquivos” para o Linksy nas configurações do Android.';

  @override
  String get settingsBrowseFilesChoose =>
      'Escolha uma pasta que seus computadores podem abrir no app Arquivos deles, como Documentos (o Android não permite Download).';

  @override
  String settingsSharesFolder(String folder) {
    return 'Compartilha “$folder”. Toque para escolher outra pasta.';
  }

  @override
  String get settingsPicture => 'Imagem deste celular';

  @override
  String get settingsPictureChoose =>
      'Seus computadores a mostram para este celular. Toque para escolher uma.';

  @override
  String get settingsPictureChange =>
      'Seus computadores a mostram para este celular. Toque para trocar.';

  @override
  String get settingsPictureRemove => 'Remover';

  @override
  String get settingsLocate => 'Deixar computadores localizarem este celular';

  @override
  String get settingsLocateCaption =>
      'Um computador pode perguntar onde este celular está, uma vez, para encontrá-lo. Nada é guardado nem rastreado. Funciona com o Linksy aberto.';

  @override
  String get settingsLocatePermission =>
      'O Linksy precisa da permissão de localização para isso.';

  @override
  String get settingsTexts => 'SMS nos computadores';

  @override
  String get settingsTextsCaption =>
      'Computadores pareados podem ler seus SMS. Um SMS que um deles quiser enviar espera seu sim aqui.';

  @override
  String get settingsTextsPermission =>
      'Permita SMS para o Linksy nas configurações do app. Se o Android não mostrar nenhum pedido, abra o menu ⋮ e escolha primeiro Permitir configurações restritas.';

  @override
  String get settingsPhotoFolder => 'Pasta de fotos';

  @override
  String get settingsPhotoFolderChoose =>
      'Escolha a pasta da câmera (DCIM › Camera) para fazer backup das fotos em um computador.';

  @override
  String settingsPhotoFolderBacksUp(String folder) {
    return 'Faz backup de “$folder”. Ative por computador, na página dele.';
  }

  @override
  String get settingsThisApp => 'Este app';

  @override
  String get settingsPermissions => 'Permissões';

  @override
  String get settingsDemo => 'Demonstração';

  @override
  String get settingsDemoCaption =>
      'Dispositivos simulados até o núcleo do Linksy ser conectado. Eles iniciam o que outro dispositivo iniciaria.';

  @override
  String get settingsDemoReceiveFiles => 'Receber arquivos';

  @override
  String get settingsDemoReceivePairing => 'Receber um pedido de pareamento';

  @override
  String get settingsDemoReceiveClipboard => 'Receber texto copiado';

  @override
  String get settingsTagline =>
      'Seus dispositivos, conectados.\nSem conta, sem nuvem.';

  @override
  String get settingsNameTitle => 'Dê um nome a este celular';

  @override
  String get settingsNameCaption => 'Seus outros dispositivos veem este nome.';

  @override
  String get settingsSave => 'Salvar';

  @override
  String get settingsCancel => 'Cancelar';

  @override
  String settingsRename(String name) {
    return 'Renomear $name';
  }

  @override
  String settingsThisPhone(String shortId) {
    return 'Este celular · $shortId';
  }

  @override
  String get settingsPermissionsRow => 'Notificações e câmera';

  @override
  String get settingsPermissionsWhat =>
      'O que o Linksy pede ao Android, e por quê.';

  @override
  String get settingsPermissionsBoth => 'Ambas permitidas.';

  @override
  String settingsPermissionsSome(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de 2 permitidas. Toque para permitir o resto.',
      one: '$count de 2 permitida. Toque para permitir o resto.',
    );
    return '$_temp0';
  }

  @override
  String get permissionsTitle => 'Permissões';

  @override
  String get permissionsIntro =>
      'O Linksy pede só o que precisa, e você pode mudar qualquer uma depois em Configurações.';

  @override
  String get permissionsNotifications => 'Notificações';

  @override
  String get permissionsNotificationsWhy =>
      'Mostra quando um computador vê sua tela ou usa sua câmera, com um botão para parar.';

  @override
  String get permissionsCamera => 'Câmera';

  @override
  String get permissionsCameraWhy =>
      'Lê o código QR de pareamento e deixa um computador usar este celular como webcam quando você permitir.';

  @override
  String get permissionsAllow => 'Permitir';

  @override
  String get permissionsAllowed => 'Permitido';

  @override
  String get permissionsDone => 'Concluído';

  @override
  String get remoteBack => 'Voltar';

  @override
  String get remoteTitle => 'Controle';

  @override
  String remoteAllowOn(String name) {
    return 'Permita em $name';
  }

  @override
  String remoteAsks(String name) {
    return 'O Linksy em $name pergunta se este celular pode mover o ponteiro e digitar.';
  }

  @override
  String get remoteFailed => 'Não deu certo';

  @override
  String get remoteStopped => 'O controle parou';

  @override
  String remoteEndedBy(String name) {
    return '$name encerrou.';
  }

  @override
  String get remoteTryAgain => 'Tentar de novo';

  @override
  String get remoteTouchpad => 'Touchpad';

  @override
  String get remoteSlides => 'Slides';

  @override
  String get remoteTouchpadHint =>
      'Mova com um dedo, toque para clicar\nDois dedos rolam, toque com dois dedos clica com o botão direito';

  @override
  String get remoteDragHint =>
      'Toque duas vezes e deslize para arrastar, toque para soltar';

  @override
  String get remoteDragging =>
      'Arrastando. Levante o dedo e continue, toque para soltar';

  @override
  String get remoteLeftClick => 'Clique esquerdo';

  @override
  String get remoteRightClick => 'Clique direito';

  @override
  String get remoteKeyboard => 'Teclado';

  @override
  String get remoteNextSlide => 'Próximo slide';

  @override
  String get remoteNext => 'Próximo';

  @override
  String get remotePreviousSlide => 'Slide anterior';

  @override
  String get remoteSlideBack => 'Voltar';

  @override
  String get remoteStartShow => 'Iniciar (F5)';

  @override
  String get remoteEndShow => 'Encerrar (Esc)';

  @override
  String get remoteVolumeHint =>
      'Volume baixo: próximo · Volume alto: voltar. A tela fica ligada.';

  @override
  String get remoteBrowser => 'Navegador';

  @override
  String get remoteWebBack => 'Voltar';

  @override
  String get remoteWebForward => 'Avançar';

  @override
  String get remoteWebReload => 'Recarregar';

  @override
  String get remoteWebHome => 'Início';

  @override
  String get remoteWebNewTab => 'Nova aba';

  @override
  String get remoteWebCloseTab => 'Fechar aba';

  @override
  String get remoteWebNextTab => 'Próxima aba';

  @override
  String get remoteWebPrevTab => 'Aba anterior';

  @override
  String get remoteWebAddress => 'Endereço';

  @override
  String get remoteWebHint =>
      'Controla o navegador em primeiro plano no computador.';

  @override
  String get remoteFirstSlide => 'Primeiro';

  @override
  String get remoteLastSlide => 'Último';

  @override
  String get remoteBlackScreen => 'Tela preta';

  @override
  String get remoteWhiteScreen => 'Tela branca';

  @override
  String get remoteFromHere => 'Daqui';

  @override
  String get remoteModHint => 'Toque: com a próxima tecla. Segure: sozinha.';

  @override
  String get switchTitle => 'Mudar para';

  @override
  String get switchHere => 'Aqui';

  @override
  String get switchOpen => 'Aberto';

  @override
  String get settingsPointerSpeed => 'Velocidade do touchpad';

  @override
  String get settingsPointerSpeedCaption =>
      'Quanto o ponteiro do computador anda com o mesmo gesto';

  @override
  String get ringTitle => 'Estou aqui!';

  @override
  String ringLookingFor(String name) {
    return '$name está procurando este celular.';
  }

  @override
  String get ringFoundIt => 'Achei';

  @override
  String get webcamBack => 'Voltar';

  @override
  String get webcamTitle => 'Webcam';

  @override
  String webcamLiveOn(String name) {
    return 'Ao vivo em $name';
  }

  @override
  String get webcamStopSemantic => 'Parar a webcam';

  @override
  String get webcamStop => 'Parar';

  @override
  String get webcamBadgeLive => 'AO VIVO';

  @override
  String get webcamBadgeLock => 'AE/AF TRAVADO';

  @override
  String get webcamBadgeManualFocus => 'MF';

  @override
  String get webcamBadgeTorch => 'LANTERNA';

  @override
  String get webcamFacingFront => 'Frontal';

  @override
  String get webcamFacingBack => 'Traseira';

  @override
  String get webcamTorch => 'Lanterna';

  @override
  String get webcamPortrait => 'Retrato';

  @override
  String get webcamLandscape => 'Paisagem';

  @override
  String get webcamLocked => 'Travado';

  @override
  String get webcamLock => 'Travar';

  @override
  String get webcamTabLight => 'Luz';

  @override
  String get webcamTabFocus => 'Foco';

  @override
  String get webcamTabColor => 'Cor';

  @override
  String get webcamTabStream => 'Transmissão';

  @override
  String get webcamBrightness => 'Brilho';

  @override
  String webcamExposureValue(String value) {
    return '$value EV';
  }

  @override
  String get webcamExposureAuto => 'Esta câmera ajusta a exposição sozinha.';

  @override
  String get webcamLockExposure => 'Travar exposição';

  @override
  String get webcamLockExposureDetail =>
      'Mantém o brilho como está agora. Segure a imagem para travar em um ponto.';

  @override
  String get webcamFocus => 'Foco';

  @override
  String get webcamFocusFixed => 'Esta câmera tem foco fixo.';

  @override
  String get webcamFocusSpotDetail =>
      'Fixo onde você tocou. Toque duas vezes na imagem para o automático.';

  @override
  String get webcamFocusManualDetail => 'Ajustado à mão abaixo.';

  @override
  String get webcamFocusAutoDetail =>
      'Acompanha a imagem. Toque nela para focar em um ponto.';

  @override
  String get webcamFocusAuto => 'Auto';

  @override
  String get webcamFocusSpot => 'Ponto';

  @override
  String get webcamFocusManual => 'Manual';

  @override
  String get webcamDistance => 'Distância';

  @override
  String get webcamFar => 'Longe';

  @override
  String get webcamNear => 'Perto';

  @override
  String get webcamWbAuto => 'Auto';

  @override
  String get webcamWbDaylight => 'Luz do dia';

  @override
  String get webcamWbCloudy => 'Nublado';

  @override
  String get webcamWbShade => 'Sombra';

  @override
  String get webcamWbIncandescent => 'Luz quente';

  @override
  String get webcamWbFluorescent => 'Luz de escritório';

  @override
  String get webcamWhiteBalance => 'Balanço de branco';

  @override
  String get webcamLockColors => 'Travar cores';

  @override
  String get webcamLockColorsDetail =>
      'Impede que as cores mudem quando a luz muda.';

  @override
  String get webcamOrientation => 'Orientação';

  @override
  String get webcamOrientationPortraitDetail =>
      'Uma imagem alta com faixas nas laterais, para apps que querem uma.';

  @override
  String get webcamOrientationLandscapeDetail =>
      'Preenche o quadro e fica em pé, seja qual for a posição do celular.';

  @override
  String get webcamFrameRate => 'Taxa de quadros';

  @override
  String get webcamFps60Detail =>
      'Movimento mais suave; usa mais dados e bateria.';

  @override
  String get webcamFps30Detail => 'Estável para videochamadas.';

  @override
  String get webcamFpsOnly30 => 'Esta câmera vai até 30 fps.';

  @override
  String webcamFps(String fps) {
    return '$fps fps';
  }

  @override
  String get webcamResolution => 'Resolução';

  @override
  String get webcamResolution1080Detail =>
      'Full HD, para uma tela grande; mais dados.';

  @override
  String get webcamResolution720Detail => 'HD, ideal para videochamadas.';

  @override
  String get webcamResolutionOnly720 => 'Esta câmera transmite em 720p.';

  @override
  String get webcamQuality => 'Qualidade';

  @override
  String webcamQualitySaverDetail(String mbps) {
    return '$mbps Mbps, para um Wi-Fi congestionado.';
  }

  @override
  String webcamQualityHighDetail(String mbps) {
    return '$mbps Mbps, o máximo de detalhes.';
  }

  @override
  String webcamQualityStandardDetail(String mbps) {
    return '$mbps Mbps, nítido para videochamadas.';
  }

  @override
  String get webcamQualitySaver => 'Econômica';

  @override
  String get webcamQualityStandard => 'Padrão';

  @override
  String get webcamQualityHigh => 'Alta';

  @override
  String get webcamStabilization => 'Estabilização';

  @override
  String get webcamStabilizationDetail => 'Suaviza a tremedeira da mão.';

  @override
  String get webcamMirror => 'Espelhar a prévia';

  @override
  String get webcamMirrorDetail =>
      'Só neste celular; o computador recebe sem espelhar.';

  @override
  String get webcamFormat => 'Formato';

  @override
  String webcamFormatValue(String width, String height, String fps) {
    return '$width×$height · $fps fps · H.264';
  }

  @override
  String get webcamReset => 'Redefinir';

  @override
  String webcamResetSetting(String setting) {
    return 'Redefinir $setting';
  }

  @override
  String webcamZoomTo(String zoom) {
    return 'Zoom $zoom';
  }

  @override
  String sharingScreenRequestTitle(String name) {
    return '$name quer ver sua tela';
  }

  @override
  String sharingScreenRequestDetail(String name) {
    return 'Tudo na tela deste celular aparece em $name até você parar. O Android pede sua confirmação em seguida.';
  }

  @override
  String sharingControlRequestTitle(String name) {
    return '$name quer controlar sua tela';
  }

  @override
  String sharingControlRequestDetail(String name) {
    return '$name vê a tela deste celular e pode tocar, deslizar e digitar nela até você parar. O Android pede sua confirmação em seguida.';
  }

  @override
  String sharingCameraRequestTitle(String name) {
    return '$name quer usar sua câmera';
  }

  @override
  String sharingCameraRequestDetail(String name) {
    return '$name recebe a câmera deste celular como webcam até você parar. Zoom, foco, luz, lentes e rotação ficam no Linksy enquanto ela estiver ativa.';
  }

  @override
  String sharingInputRequestTitle(String name) {
    return '$name quer usar este celular como touchpad';
  }

  @override
  String get sharingInputRequestDetail =>
      'Inesperado: computadores não pedem isso. Não permita.';

  @override
  String sharingMicrophoneRequestTitle(String name) {
    return '$name quer usar seu microfone';
  }

  @override
  String sharingMicrophoneRequestDetail(String name) {
    return '$name ouve o microfone deste celular até você parar, como um microfone que qualquer app dele pode usar. O Android pede sua confirmação em seguida.';
  }

  @override
  String sharingDisplayRequestTitle(String name) {
    return '$name quer usar esta tela como segunda tela';
  }

  @override
  String sharingDisplayRequestDetail(String name) {
    return 'Este celular mostra uma tela de $name em tela cheia. Toque para clicar e arrastar; role com dois dedos. Volte para parar.';
  }

  @override
  String get sharingAllow => 'Permitir';

  @override
  String get sharingDontAllow => 'Não permitir';

  @override
  String get sharingProtectionHint =>
      'Barra superior ou notificações pretas no computador? A proteção de compartilhamento de tela do Android as esconde. Ative “Desativar proteções de compartilhamento de tela” nas Opções do desenvolvedor e compartilhe de novo.';

  @override
  String get sharingGotIt => 'Entendi';

  @override
  String get sharingDeveloperOptions => 'Opções do desenvolvedor';

  @override
  String sharingControlling(String name) {
    return '$name está controlando sua tela';
  }

  @override
  String sharingUsingCamera(String name) {
    return '$name está usando sua câmera';
  }

  @override
  String sharingUsingMicrophone(String name) {
    return '$name está usando seu microfone';
  }

  @override
  String sharingScreenWith(String name) {
    return 'Compartilhando sua tela com $name';
  }

  @override
  String get sharingTapForCameraControls => 'Toque para os controles da câmera';

  @override
  String get sharingSwitchCamera => 'Trocar câmera';

  @override
  String get sharingStopSharing => 'Parar de compartilhar';

  @override
  String get sharingStop => 'Parar';

  @override
  String get sharingCameraControls => 'Controles da câmera';

  @override
  String displaySecondHint(String name) {
    return 'Segunda tela de $name · volte para parar';
  }

  @override
  String displayControlHint(String name) {
    return 'Tela de $name · toque para clicar · volte para parar';
  }

  @override
  String displayWatchHint(String name) {
    return 'Tela de $name · volte para parar';
  }

  @override
  String get displayChooseScreen => 'Escolher tela';

  @override
  String displayChooseOn(String name) {
    return 'Escolha a tela em $name…';
  }

  @override
  String terminalTabClosed(String title) {
    return '“$title” fechado';
  }

  @override
  String terminalTabEnded(String title, String name) {
    return '“$title” terminou em $name';
  }

  @override
  String get terminalCloseTitle => 'Fechar este terminal?';

  @override
  String terminalCloseDetail(String name) {
    return 'O shell termina em $name, com tudo o que ainda estiver rodando nele. Para voltar a ele depois, deixe-o rodando.';
  }

  @override
  String get terminalKeepRunning => 'Deixar rodando';

  @override
  String get terminalClose => 'Fechar';

  @override
  String get terminalTheComputer => 'o computador';

  @override
  String get terminalDetached => 'Desanexado';

  @override
  String terminalDetachedDetail(String name) {
    return 'Ainda rodando em $name. Reanexe para vê-lo de novo; o código será pedido outra vez.';
  }

  @override
  String get terminalReattach => 'Reanexar';

  @override
  String terminalOn(String name) {
    return 'Terminal em $name';
  }

  @override
  String terminalDetachedOn(String name) {
    return 'Desanexado · ainda rodando em $name';
  }

  @override
  String terminalOpeningOn(String name) {
    return 'Abrindo em $name…';
  }

  @override
  String get terminalWaitingForCode => 'Esperando o código';

  @override
  String get terminalEnded => 'Encerrado';

  @override
  String get terminalBack => 'Voltar';

  @override
  String get terminalTitle => 'Terminal';

  @override
  String get terminalMenu => 'Menu do terminal';

  @override
  String get terminalDetachMenu => 'Deixar rodando (desanexar)';

  @override
  String terminalCloseTab(String title) {
    return 'Fechar $title';
  }

  @override
  String get terminalNew => 'Novo terminal';

  @override
  String terminalShellOn(String name) {
    return 'Um shell em $name';
  }

  @override
  String get terminalShellDetail =>
      'Roda como você no computador, na sua pasta pessoal. Cada vez que abre, pede o código do terminal definido lá.';

  @override
  String get terminalStillRunning => 'AINDA RODANDO';

  @override
  String terminalReattachTab(String title) {
    return 'Reanexar $title';
  }

  @override
  String terminalStarted(String time) {
    return 'Iniciado às $time';
  }

  @override
  String get terminalKeyLeft => 'Esquerda';

  @override
  String get terminalKeyUp => 'Cima';

  @override
  String get terminalKeyDown => 'Baixo';

  @override
  String get terminalKeyRight => 'Direita';

  @override
  String get terminalCodeTitle => 'Código do terminal';

  @override
  String terminalCodeDetail(String name) {
    return 'O código definido em $name em Preferências › Terminal. O Linksy nunca o guarda.';
  }

  @override
  String get terminalCodePassphrase => 'Frase secreta';

  @override
  String get terminalCodeDigitsHint => '6 ou mais dígitos';

  @override
  String get terminalCodeUseDigits => 'Usar números';

  @override
  String get terminalCodeUseLetters => 'Usar letras';

  @override
  String get terminalOpening => 'Abrindo…';

  @override
  String get terminalOpen => 'Abrir terminal';

  @override
  String get settingsAppearance => 'Aparência';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String usbConnectedTo(String name) {
    return 'Conectado a $name por cabo USB';
  }

  @override
  String get usbConnecting => 'Conectando por cabo USB…';

  @override
  String get usbPairTitle => 'Há um computador no cabo';

  @override
  String get usbPairBody =>
      'Ele ainda não está pareado com este celular. Parear pelo cabo? As duas telas mostram um código para comparar.';

  @override
  String get usbPairAction => 'Parear';

  @override
  String get sendPhotos => 'Fotos e vídeos';

  @override
  String get sendPhotosCaption => 'Da sua galeria, vários de uma vez';

  @override
  String get sendFiles => 'Arquivos';

  @override
  String get sendFilesCaption => 'Documentos e todo o resto';

  @override
  String activityPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos',
      one: '$count foto',
    );
    return '$_temp0';
  }

  @override
  String activityVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vídeos',
      one: '$count vídeo',
    );
    return '$_temp0';
  }

  @override
  String activityPhotosVideos(int count) {
    return '$count fotos e vídeos';
  }

  @override
  String get transfersTitle => 'Transferências';

  @override
  String get transfersWaiting => 'Aguardando';

  @override
  String transfersFilesDone(int done, int total) {
    return '$done de $total arquivos';
  }

  @override
  String transfersTo(String name) {
    return 'Para $name';
  }

  @override
  String transfersFrom(String name) {
    return 'De $name';
  }

  @override
  String get transfersAllDone => 'Tudo pronto';

  @override
  String transfersBubble(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos a caminho',
      one: '$count arquivo a caminho',
    );
    return '$_temp0';
  }

  @override
  String get newsTitle => 'Novidades';

  @override
  String newsHeading(String version) {
    return 'Novidades do Linksy $version';
  }

  @override
  String newsAllChanges(String version) {
    return 'Todas as mudanças da $version';
  }

  @override
  String get newsContinue => 'Continuar';

  @override
  String get newsStar => 'Dar uma estrela ao Linksy no GitHub';

  @override
  String get newsStarCaption =>
      'O Linksy é livre e de código aberto. Uma estrela no GitHub ajuda outras pessoas a encontrá-lo.';

  @override
  String get news024PrivateTitle => 'Privado em qualquer rede';

  @override
  String get news024PrivateBody =>
      'No Wi-Fi de um café ou de um escritório, estranhos não veem mais o nome deste telefone. Seus computadores ainda o encontram, e Adicionar dispositivo o mostra a um novo.';

  @override
  String get news024UpdateTitle => 'Atualize com um toque';

  @override
  String get news024UpdateBody =>
      'Quando sai uma versão nova, Atualizar agora a baixa e a verifica, e o Android a instala.';

  @override
  String get news024NewsTitle => 'As novidades, bem aqui';

  @override
  String get news024NewsBody =>
      'Cada atualização agora mostra o que mudou, na primeira vez que abre. Também está nos Ajustes.';

  @override
  String updateAvailable(String version) {
    return 'Linksy $version está disponível';
  }

  @override
  String updateBody(String current) {
    return 'Esta é a $current. O Linksy baixa a atualização e a verifica, e o Android pede para instalá-la.';
  }

  @override
  String get updateNow => 'Atualizar agora';

  @override
  String get updateLater => 'Mais tarde';

  @override
  String updateWhatChanged(String version) {
    return 'O que muda na $version';
  }

  @override
  String get updateToInstall => 'Será instalado';

  @override
  String updateDownloading(String percent) {
    return 'Baixando, $percent%';
  }

  @override
  String get updateInstalling => 'O Android está instalando…';

  @override
  String updateNewest(String version) {
    return 'O Linksy $version é a versão mais recente.';
  }

  @override
  String get updateCheck => 'Procurar atualizações';

  @override
  String get updateFailedNetwork =>
      'O download não terminou. Verifique a conexão e tente de novo.';

  @override
  String get updateFailedCheck =>
      'O download não confere com a soma de verificação da versão, então não foi instalado.';

  @override
  String get updateAllow =>
      'Permita que o Linksy instale apps e toque em Atualizar agora de novo.';

  @override
  String updateFailedInstall(String message) {
    return 'O Android não a instalou: $message';
  }

  @override
  String get settingsMediaNotice => 'Música nas notificações';

  @override
  String get settingsMediaNoticeCaption =>
      'O que seus computadores tocam aparece nas notificações do telefone, com os botões.';

  @override
  String get settingsReverseScroll => 'Rolagem invertida';

  @override
  String get settingsReverseScrollCaption =>
      'Dois dedos rolam ao contrário, no touchpad e na tela de um computador.';

  @override
  String get remoteNumbers => 'Números';

  @override
  String get remoteBackspace => 'Apagar';

  @override
  String get remoteEnter => 'Enter';

  @override
  String get deviceBack10 => '10 segundos para trás';

  @override
  String get deviceForward10 => '10 segundos para a frente';

  @override
  String get news025MediaTitle => 'A música do seu computador nas notificações';

  @override
  String get news025MediaBody =>
      'O que ele toca aparece nas notificações: tocar, pular, 10 segundos para trás ou para a frente e uma barra de progresso. Também na página dele.';

  @override
  String get news025NumbersTitle => 'Números no controle de apresentação';

  @override
  String get news025NumbersBody =>
      'Digite o número de um slide e depois Enter para ir até ele. O teclado também funciona ali.';

  @override
  String get news025RemoteTitle => 'Controle mais confiável';

  @override
  String get news025RemoteBody =>
      'Maiúsculas não deixam mais o Shift preso no computador, e a rolagem com dois dedos pode ser invertida (Configurações).';

  @override
  String get deviceMute => 'Silenciar';

  @override
  String get deviceUnmute => 'Ativar som';

  @override
  String deviceVolume(String percent) {
    return 'Volume $percent %';
  }

  @override
  String get news026VolumeTitle => 'O volume do computador';

  @override
  String get news026VolumeBody =>
      'Aumente ou diminua na página dele, ou com as teclas de volume deste telefone enquanto a página estiver aberta.';

  @override
  String get transfersNone => 'Nada a caminho';

  @override
  String get transfersNoneBody =>
      'Os arquivos que você envia ou recebe aparecem aqui, com a velocidade.';

  @override
  String get transfersRecent => 'Recentes';

  @override
  String transfersFastMovie(int seconds) {
    return 'Um filme de 1 GB a cada $seconds s';
  }

  @override
  String transfersFastPhotos(int count) {
    return 'Cerca de $count fotos por segundo';
  }

  @override
  String transfersFastSongs(int count) {
    return '$count músicas por segundo';
  }

  @override
  String get news026TransfersTitle => 'Transferências, sempre a um toque';

  @override
  String get news026TransfersBody =>
      'O botão no canto inferior esquerdo abre as Transferências a qualquer momento: arquivos fluindo na velocidade real, o progresso de cada um e o que chegou e saiu recentemente.';

  @override
  String get islandSeeMore => 'Ver mais';

  @override
  String get transfersRouteDirect => 'Wi-Fi Direct';

  @override
  String get transfersRouteDirectSetup => 'Preparando o Wi-Fi Direct';

  @override
  String transfersDirectFinding(String name) {
    return 'Procurando $name';
  }

  @override
  String get transfersDirectConnecting => 'Conectando';

  @override
  String get transfersDirectLinking => 'Ligando';

  @override
  String get news028DirectTitle => 'Wi-Fi Direct para arquivos grandes';

  @override
  String get news028DirectBody =>
      'Arquivos de 256 MB ou mais vão direto para o computador por uma conexão Wi-Fi só deles, muito mais rápido do que pelo roteador. Requer Linksy 0.9.9 no computador.';

  @override
  String get news028BackgroundTitle => 'Arquivos grandes, em segundo plano';

  @override
  String get news028BackgroundBody =>
      'Vídeos longos começam a ser enviados na hora, e as transferências continuam com a tela desligada, com o progresso na barra de notificações.';

  @override
  String get settingsDirect => 'Wi-Fi Direct para arquivos grandes';

  @override
  String get settingsDirectCaption =>
      'Mais rápido, direto para o outro aparelho. Desligado: sempre pelo seu Wi-Fi.';

  @override
  String get settingsLogs => 'Registros';

  @override
  String get settingsLogsCaption =>
      'O que aconteceu há pouco, para relatar um erro';

  @override
  String get logsPrivacy =>
      'Os registros ficam neste telefone. Nada é enviado: copie-os você mesmo ao relatar um problema.';

  @override
  String get logsThisPhone => 'Este telefone';

  @override
  String get logsEvents => 'O que aconteceu';

  @override
  String get logsCopy => 'Copiar';

  @override
  String get logsCopied => 'Copiado';

  @override
  String get logsEmpty =>
      'Nada ainda. Conexões, transferências e etapas do Wi-Fi Direct aparecem aqui.';

  @override
  String get news029PhonesTitle => 'Wi-Fi Direct entre telefones';

  @override
  String get news029PhonesBody =>
      'Arquivos grandes entre dois telefones agora vão direto de um para o outro, sem o roteador. Os dois precisam do Linksy 0.2.9. Você pode desligar nas Configurações.';

  @override
  String get news029LogsTitle => 'Registros';

  @override
  String get news029LogsBody =>
      'Configurações › Registros mostra este telefone e o que aconteceu há pouco, para copiar num relato de erro. Eles ficam neste telefone.';

  @override
  String pairingUpdateOlder(String name) {
    return 'Atualizar o Linksy em $name deixa o pareamento ainda mais seguro.';
  }

  @override
  String get settingsPhoneNotifications =>
      'Mostrar as notificações deste telefone';

  @override
  String get settingsPhoneNotificationsCaption =>
      'Nos seus computadores, com Responder para mensagens.';

  @override
  String get settingsPhoneNotificationsAllow =>
      'O Android ainda não permitiu. Toque para permitir o acesso às notificações.';

  @override
  String get noticeAccessTitle => 'Permitir o acesso às notificações';

  @override
  String get noticeAccessGreyed =>
      'O Android deixa esta chave cinza para apps instalados pela web. Para permitir:';

  @override
  String get noticeAccessStepInfo => 'Abra Informações do app do Linksy.';

  @override
  String get noticeAccessStepRestricted =>
      'Toque em ⋮ no canto superior direito e em Permitir configurações restritas.';

  @override
  String get noticeAccessStepAgain =>
      'Abra Acesso a notificações de novo e ative o Linksy.';

  @override
  String get noticeAccessPlain =>
      'Ative o Linksy em Acesso a notificações do Android e volte.';

  @override
  String get commonOpenAppInfo => 'Abrir Informações do app';

  @override
  String get batteryGuide => 'Manter o Linksy ativo';

  @override
  String batteryGuideCaption(String maker) {
    return 'O que mudar neste telefone $maker';
  }

  @override
  String batteryIntro(String maker) {
    return 'Para economizar bateria, alguns telefones fecham apps em segundo plano, e o Linksy perde arquivos e notificações. Neste telefone $maker:';
  }

  @override
  String get batteryAutostart =>
      'Informações do app › Início automático: ativado.';

  @override
  String get batteryXiaomiSaver =>
      'Informações do app › Economia de bateria: Sem restrições.';

  @override
  String get batteryLockRecents =>
      'Nos apps recentes, toque e segure o Linksy e toque no cadeado, para ele continuar quando você limpar a lista.';

  @override
  String get batterySamsungUnrestricted =>
      'Informações do app › Bateria: Sem restrições.';

  @override
  String get batterySamsungSleeping =>
      'Configurações › Bateria › Limites de uso em segundo plano: tire o Linksy dos apps em suspensão e em suspensão profunda.';

  @override
  String get batteryOppoBackground =>
      'Informações do app › Uso da bateria: permita atividade em segundo plano, em primeiro plano e início automático.';

  @override
  String get batteryVivoBackground =>
      'Configurações › Bateria › Consumo em segundo plano: permita o Linksy.';

  @override
  String get batteryHuaweiLaunch =>
      'Configurações › Bateria › Inicialização de apps › Linksy: gerenciar manualmente, com Início automático, Início secundário e Executar em segundo plano ativados.';

  @override
  String get batteryUnrestricted =>
      'Informações do app › Uso da bateria do app: Sem restrições.';

  @override
  String get batteryKeepRunning =>
      'No Linksy: Configurações › Conexão › Continuar em segundo plano.';

  @override
  String get batteryNames =>
      'Os nomes mudam um pouco entre versões do Android.';

  @override
  String get updatePlayProtect =>
      'O Linksy pode mostrar suas notificações nos seus computadores, então o Play Protect pode impedir a instalação. Se isso acontecer:';

  @override
  String get updateProtectStep1 => 'Play Store › sua foto › Play Protect › ⚙.';

  @override
  String get updateProtectStep2 =>
      'Desative Verificar apps com o Play Protect.';

  @override
  String get updateProtectStep3 =>
      'Toque em Atualizar agora de novo e depois reative a verificação.';

  @override
  String get news032NotificationsTitle => 'Suas notificações no computador';

  @override
  String get news032NotificationsBody =>
      'Mensagens e outras notificações aparecem nos seus computadores pareados, com Responder. Ative em Configurações › Com seus computadores. Se o Android deixar a chave cinza: Informações do app › ⋮ › Permitir configurações restritas.';

  @override
  String get news032BatteryTitle => 'Manter o Linksy ativo';

  @override
  String get news032BatteryBody =>
      'Configurações › Conexão › Manter o Linksy ativo mostra o que mudar conforme a marca do seu telefone para o Linksy continuar em segundo plano.';

  @override
  String get settingsReduceMotion => 'Reduzir movimento';

  @override
  String get settingsReduceMotionCaption =>
      'As telas aparecem com esmaecimento em vez de deslizar, e os botões ficam mais claros em vez de encolher.';

  @override
  String get deviceDeck => 'Deck';

  @override
  String deviceDeckCaption(String name) {
    return 'Seus próprios botões para $name';
  }

  @override
  String get deckEdit => 'Editar';

  @override
  String get deckDone => 'Concluir';

  @override
  String deckAsking(String name) {
    return 'Perguntando a $name o que o deck pode fazer…';
  }

  @override
  String deckAway(String name) {
    return '$name não está conectado. O deck funciona assim que estiver.';
  }

  @override
  String deckNothingOffered(String name) {
    return '$name ainda não deixa o deck fazer nada. Ative as ações no Linksy no computador.';
  }

  @override
  String get deckEmptyPage =>
      'Nada aqui ainda. Toque em Editar e depois em Adicionar.';

  @override
  String get deckAdd => 'Adicionar';

  @override
  String get deckAddTitle => 'Adicionar ao deck';

  @override
  String get deckUnavailable => 'Indisponível';

  @override
  String get deckGroupMedia => 'Mídia';

  @override
  String get deckGroupSound => 'Som';

  @override
  String get deckGroupSystem => 'Sistema';

  @override
  String get deckGroupCommands => 'Comandos';

  @override
  String get deckKindButton => 'Botão';

  @override
  String get deckKindToggle => 'Ligado ou desligado';

  @override
  String get deckKindSlider => 'Controle deslizante';

  @override
  String get deckSize => 'Tamanho';

  @override
  String get deckSizeSmall => 'Pequeno';

  @override
  String get deckSizeWide => 'Largo';

  @override
  String get deckSizeTall => 'Alto';

  @override
  String get deckSizeBig => 'Grande';

  @override
  String get deckSizeRow => 'Linha inteira';

  @override
  String get deckColor => 'Cor';

  @override
  String get deckIcon => 'Ícone';

  @override
  String get deckRemove => 'Remover do deck';

  @override
  String get deckNewPage => 'Nova página';

  @override
  String get deckRemovePage => 'Remover esta página';

  @override
  String get deckMoveHint => 'Toque e segure um botão e arraste para movê-lo.';

  @override
  String get settingsGallery => 'Fotos nos seus computadores';

  @override
  String get settingsGalleryCaption =>
      'Seus computadores podem ver as fotos e vídeos deste telefone e salvar os que você escolher.';

  @override
  String get settingsGalleryDenied =>
      'Permita que o Linksy veja suas fotos nas configurações do Android.';

  @override
  String get deckGroupNetwork => 'Rede';

  @override
  String get deckGroupPower => 'Energia';

  @override
  String get deckThemeTitle => 'Tema';

  @override
  String deckThemeAsMade(String name) {
    return 'Como em $name';
  }

  @override
  String get deckThemesShared => 'No computador também';

  @override
  String get deckThemesPhone => 'Só neste telefone';

  @override
  String get deckThemeStock => 'Padrão';

  @override
  String get deckThemeDots => 'Matriz de pontos';

  @override
  String get deckThemeEink => 'E-Ink';

  @override
  String get deckThemeTerm => 'Terminal';

  @override
  String get deckThemePixel => 'Pixel';

  @override
  String get deckThemeSignal => 'Signal';

  @override
  String get deckThemeGlass => 'Vidro';

  @override
  String get deckThemeMidnight => 'Meia-noite';

  @override
  String deckNotAvailable(String name) {
    return 'Indisponível em $name';
  }

  @override
  String get deckAwayShort => 'Não conectado';

  @override
  String deckAwayNote(String name) {
    return '$name não está conectado. Os botões funcionam assim que estiver.';
  }

  @override
  String get deckNothingPlaying => 'Nada tocando';

  @override
  String get deckPickPlayer => 'Qual player controlar';

  @override
  String get deckDisplay => 'Exibição';

  @override
  String get deckFullScreen => 'Tela cheia';

  @override
  String get deckFullScreenCaption =>
      'Oculta as barras de status e de navegação. Deslize da borda para vê-las.';

  @override
  String get deckSwipeForMenu => 'Deslize de cima para ver o menu';

  @override
  String get deckFromPhone => 'Deste telefone';

  @override
  String get deckShortcut => 'Atalho';

  @override
  String get deckTypeText => 'Digitar texto';

  @override
  String get deckOpenLink => 'Abrir link';

  @override
  String get deckKeys => 'Teclas';

  @override
  String get deckKeyHint => 'Uma tecla: T, F5, Tab, Left…';

  @override
  String get deckTextHint => 'O que digitar no computador';

  @override
  String get deckLinkHint => 'Endereço, como example.com';

  @override
  String get deckSetUpFirst => 'Configure primeiro: segure para editar';

  @override
  String get deckShow => 'Mostra';

  @override
  String get deckShowBoth => 'Ícone e nome';

  @override
  String get deckShowIcon => 'Ícone';

  @override
  String get deckShowName => 'Nome';

  @override
  String get deckLookSize => 'Tamanho do que mostra';

  @override
  String get deckSmall => 'Pequeno';

  @override
  String get deckMedium => 'Médio';

  @override
  String get deckLarge => 'Grande';

  @override
  String get deckRealCovers => 'Capas como são';

  @override
  String get deckRealCoversCaption => 'Sem os pontos ou pixels do tema';

  @override
  String deckNoLayouts(String name) {
    return '$name ainda não tem um deck para este telefone. Crie um no Linksy no computador.';
  }

  @override
  String get news034TurnOnBody =>
      'Ative pelo cartão na tela inicial, e a Caixa de entrada e a Galeria do computador se preenchem sozinhas.';

  @override
  String get news034SaveTitle => 'Escolha para onde vão os arquivos';

  @override
  String get news034SaveBody =>
      'Configurações › Arquivos › Local de salvamento: toque para escolher outra pasta para o que você recebe.';

  @override
  String get news033DeckTitle => 'Deck: botões para o seu computador';

  @override
  String get news033DeckBody =>
      'Reproduzir, volume, mudo, Wi-Fi e seus próprios comandos, organizados no Linksy no computador e usados daqui: a página dele › Controlar › Deck. Toque e segure o nome do deck para mudar a aparência. Precisa do Linksy mais recente no computador.';

  @override
  String get news033PhotosTitle => 'Suas fotos no seu computador';

  @override
  String get news033PhotosBody =>
      'A Galeria de um computador navega pelas fotos e vídeos deste telefone, página por página, e salva as que você escolher. Configurações › Arquivos › Fotos nos seus computadores.';

  @override
  String get news033MessagesTitle => 'Mensagens anteriores';

  @override
  String get news033MessagesBody =>
      'No computador, uma conversa mostra também as mensagens anteriores, e Responder ainda funciona por um dia depois que a notificação some.';

  @override
  String get onboardingMessages => 'Mensagens nos seus computadores';

  @override
  String get onboardingMessagesDetail =>
      'Leia e responda suas mensagens e notificações na Caixa de entrada do computador.';

  @override
  String get onboardingGalleryDetail =>
      'Navegue pelas fotos e vídeos deste telefone na Galeria do computador. Quando o Android perguntar, escolha Permitir tudo.';

  @override
  String get homeTurnOnTitle => 'Suas mensagens e fotos nos seus computadores';

  @override
  String get homeTurnOnBody =>
      'Veja-as na Caixa de entrada e na Galeria do computador.';

  @override
  String get homeTurnOnMessages => 'Ativar mensagens';

  @override
  String get homeTurnOnPhotos => 'Ativar fotos';

  @override
  String turnOnAskMessages(String name) {
    return '$name pede para mostrar as mensagens deste telefone';
  }

  @override
  String turnOnAskPhotos(String name) {
    return '$name pede para mostrar as fotos deste telefone';
  }

  @override
  String get turnOnNow => 'Ativar';

  @override
  String get settingsDemoAsk => 'Um computador pede, em 4 segundos';

  @override
  String get noticeAccessStepSwitch =>
      'Abra Acesso a notificações e ative o Linksy. Se a chave estiver cinza, toque nela mesmo assim: o Android recusa, e isso torna possível o próximo passo.';

  @override
  String get noticeAccessOpen => 'Abrir Acesso a notificações';

  @override
  String get phoneClipboard => 'Enviar área de transferência';

  @override
  String phoneClipboardCaption(String name) {
    return 'O que foi copiado aqui vai para $name';
  }

  @override
  String get phoneNoteHint => 'Uma nota ou um link';

  @override
  String get phoneSend => 'Enviar';

  @override
  String phoneFind(String name) {
    return 'Encontrar $name';
  }

  @override
  String get phoneFindCaption => 'Toca alto, mesmo no silencioso';

  @override
  String get phoneWhere => 'Onde está?';

  @override
  String get phoneWhereCaption => 'Pede a localização, uma vez';

  @override
  String phoneWhereRefused(String name, String reason) {
    return '$name não disse onde está: $reason';
  }

  @override
  String get phoneFromThis => 'Deste telefone';

  @override
  String get phonePhotos => 'Fotos e vídeos';

  @override
  String get phonePhotosCaption => 'Por dia ou álbum';

  @override
  String get phoneAllowPhotos => 'Permitir fotos';

  @override
  String get phoneAllowPhotosCaption =>
      'O Linksy precisa disso para mostrar suas fotos aqui. Nada sai até você enviar.';

  @override
  String get phoneFiles => 'Arquivos e pastas';

  @override
  String get phoneFilesCaption => 'Com o seletor de arquivos do Android';

  @override
  String get phoneChooseFiles => 'Escolher arquivos';

  @override
  String get phoneChooseFolder => 'Escolher uma pasta';

  @override
  String get phoneApps => 'Apps';

  @override
  String get phoneAppsCaption => 'Enviar um app ou atualizá-lo';

  @override
  String get phoneAppsNote =>
      'Os dados e logins de um app não vão junto. Apps que verificam licença ou conta podem não abrir.';

  @override
  String get phoneAppsSearch => 'Buscar apps';

  @override
  String get phoneSortName => 'Nome';

  @override
  String get phoneSortSize => 'Tamanho';

  @override
  String phoneAppNotThere(String name) {
    return 'Não está em $name';
  }

  @override
  String get phoneAppUpdate => 'Atualizar (mais antigo lá)';

  @override
  String get phoneAppSame => 'Já está lá';

  @override
  String get phoneAppNewer => 'Mais recente lá';

  @override
  String phoneAppOtherSigner(String name) {
    return '$name tem de outro desenvolvedor. O Android não pode atualizá-lo, só substituí-lo, e isso apaga os dados dele.';
  }

  @override
  String get phoneAllAlbums => 'Tudo';

  @override
  String get phoneNoPhotos => 'Ainda não há fotos aqui';

  @override
  String get phoneNoApps => 'Nenhum app para enviar';

  @override
  String phoneSelected(int count, String size) {
    return '$count selecionados · $size';
  }

  @override
  String phoneSendTo(String name) {
    return 'Enviar para $name';
  }

  @override
  String get phoneClear => 'Limpar';

  @override
  String get routeDirect => 'Link direto';

  @override
  String get routeLan => 'Mesma rede';

  @override
  String get routeAway => 'Pela internet · usa dados móveis';

  @override
  String get routeUsb => 'Cabo';

  @override
  String routeAbout(String time) {
    return 'cerca de $time';
  }

  @override
  String get routeSettingUp => 'Preparando um link direto…';

  @override
  String routeNotDirect(String reason) {
    return 'Não deu para ir direto: $reason. Enviando pela rede.';
  }

  @override
  String warnNoRoom(String name, String free, String size) {
    return '$name tem $free livres e isto tem $size';
  }

  @override
  String warnWillAsk(String name) {
    return '$name vai perguntar antes de aceitar';
  }

  @override
  String warnCantInstall(String name) {
    return '$name precisa permitir instalações do Linksy primeiro';
  }

  @override
  String warnCantInstallHow(String name) {
    return 'Em $name: Configurações do Android › Apps › Acesso especial › Instalar apps desconhecidos › Linksy.';
  }

  @override
  String get mobileDataTitle => 'Enviar pela internet?';

  @override
  String mobileDataAsk(String size) {
    return 'Isso vai pela internet e usa cerca de $size de dados móveis.';
  }

  @override
  String phoneInstallAsk(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Instalar $count apps de $name?',
      one: 'Instalar um app de $name?',
    );
    return '$_temp0';
  }

  @override
  String get phoneAppNew => 'Novo';

  @override
  String get phoneAppUpdateShort => 'Atualização';

  @override
  String get phoneInstall => 'Instalar';

  @override
  String get phoneInstallAllowBody =>
      'O Android precisa do seu ok uma vez para o Linksy instalar apps. Ative Permitir desta fonte e volte.';

  @override
  String get phoneInstallAllow => 'Permitir instalações';

  @override
  String phoneInstalled(String app) {
    return '$app foi instalado';
  }

  @override
  String phoneInstallCancelled(String app) {
    return '$app não foi instalado';
  }

  @override
  String phoneInstallMismatch(String app, String name) {
    return '$app não é o que $name disse, então não foi instalado.';
  }

  @override
  String phoneInstallOtherSigner(String app) {
    return '$app neste telefone é de outro desenvolvedor. O Android não pode atualizá-lo.';
  }

  @override
  String phoneInstallFailed(String app, String reason) {
    return '$app não foi instalado: $reason';
  }

  @override
  String get news035PhonesTitle => 'Dois telefones, sem computador';

  @override
  String get news035PhonesBody =>
      'Abra um telefone pareado: envie o que copiou, uma nota ou um link, faça-o tocar, ou escolha fotos e arquivos por dia.';

  @override
  String get news035AppsTitle => 'Envie apps para outro telefone';

  @override
  String get news035AppsBody =>
      'O Linksy mostra o que falta ou é mais antigo lá, e o Android pergunta antes de instalar. Dados e logins ficam aqui.';

  @override
  String get phoneNote => 'Nota';

  @override
  String get phoneWhereShort => 'Onde';

  @override
  String get phoneShelfPhotos => 'Fotos';

  @override
  String get phoneSeeAll => 'Ver tudo';

  @override
  String get phoneSelectDay => 'Escolher o dia';

  @override
  String get phoneHistory => 'Histórico';

  @override
  String get deviceSnap => 'Foto';

  @override
  String snapSent(String name) {
    return 'Foto enviada para $name';
  }

  @override
  String copySent(String name) {
    return 'Copiado para $name';
  }

  @override
  String get usbConnectCable => 'Conectar por cabo USB';

  @override
  String get settingsSendCopied => 'Enviar o que você copia';

  @override
  String get settingsSendCopiedCaption =>
      'Sempre que você volta ao Linksy, o que copiou vai para os computadores conectados. Senhas também, então deixe desligado se tiver dúvida.';

  @override
  String get doctorTitle => 'Por que não vejo meu computador?';

  @override
  String get doctorCaption => 'Encontra o que atrapalha e o que fazer';

  @override
  String get doctorAllGood => 'Nada de errado neste telefone';

  @override
  String get doctorAllGoodDetail =>
      'Se o computador ainda não aparecer, o firewall dele pode estar bloqueando, ou o Linksy não está rodando lá.';

  @override
  String get doctorWifi => 'O Wi-Fi não está conectado';

  @override
  String get doctorWifiDetail => 'Entre na mesma rede do computador.';

  @override
  String get doctorHeard => 'Nenhum dispositivo ouvido nesta rede';

  @override
  String get doctorHeardDetail =>
      'O computador pode estar em repouso ou em outra rede, ou este roteador separa os dispositivos, como redes de convidados.';

  @override
  String get doctorVpn => 'Uma VPN está ligada';

  @override
  String get doctorVpnDetail =>
      'Ela pode esconder o computador deste telefone. Desligue ou permita redes locais.';

  @override
  String get doctorBattery => 'A economia de bateria pode parar o Linksy';

  @override
  String doctorBatteryDetail(String maker) {
    return 'Telefones $maker podem fechar o Linksy em segundo plano.';
  }

  @override
  String get doctorPowerSave => 'A economia de bateria está ligada';

  @override
  String get doctorPowerSaveDetail =>
      'Limita o que o Linksy pode fazer com a tela desligada.';

  @override
  String get doctorDataSaver => 'A economia de dados está ligada';

  @override
  String get doctorDataSaverDetail =>
      'Pode impedir o Linksy de se conectar em segundo plano.';

  @override
  String get doctorOpenSettings => 'Abrir ajustes';

  @override
  String get doctorShowHow => 'Mostre como';

  @override
  String get doctorCheckAgain => 'Verificar de novo';

  @override
  String get news035DeckTitle => 'Monte seu deck no telefone';

  @override
  String get news035DeckBody =>
      'Toque no lápis ou segure um bloco. Arraste, puxe para qualquer tamanho e os outros abrem espaço. Gire o telefone para o deck na horizontal.';

  @override
  String get news035SnapTitle => 'Foto para o computador';

  @override
  String get news035SnapBody =>
      'Tire uma foto na página de um computador ou no bloco de ajustes rápidos, e ela vai direto, pronta para colar.';

  @override
  String get news035CopyTitle => 'Copiar para o computador';

  @override
  String get news035CopyBody =>
      'Selecione texto em qualquer app e escolha Copiar para o computador. E se algo não conectar, Ajustes › Conexão diz por quê.';

  @override
  String get controlsNoDnd =>
      'Permita primeiro o acesso ao Não perturbe para o Linksy no telefone';

  @override
  String get controlsNoFlashlight => 'A lanterna não pode ser usada agora';

  @override
  String get controlsDenied => 'O Android não permitiu isso';

  @override
  String get snapNoCamera => 'O Linksy precisa da permissão da câmera';

  @override
  String snapAsked(String name) {
    return 'Tire uma foto para $name';
  }

  @override
  String get settingsComputerNotifications => 'Notificações do computador';

  @override
  String get settingsComputerNotificationsCaption =>
      'Mostra aqui quando você ativar também no computador para este telefone';

  @override
  String get settingsDndAccess => 'Acesso ao Não perturbe';

  @override
  String get settingsDndAccessCaption =>
      'Permite que seus computadores mudem o Não perturbe aqui';

  @override
  String get settingsDndAccessOn => 'Permitido: seus computadores podem mudar';

  @override
  String get settingsTurnTaps => 'Girar toques na horizontal';

  @override
  String get settingsTurnTapsCaption =>
      'Só se os toques do computador caírem no lugar errado com o telefone na horizontal';

  @override
  String get deckDiscardTitle => 'Descartar as alterações?';

  @override
  String get deckDiscard => 'Descartar';

  @override
  String get deckKeepEditing => 'Continuar editando';

  @override
  String get deckUndo => 'Desfazer';

  @override
  String get deckRedo => 'Refazer';

  @override
  String get deckCopy => 'Copiar';

  @override
  String get deckPage => 'Página';

  @override
  String deckPageN(int n) {
    return 'Página $n';
  }

  @override
  String deckPages(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n páginas',
      one: '1 página',
    );
    return '$_temp0';
  }

  @override
  String get deckRemoveShort => 'Remover';

  @override
  String get deckNoRoom => 'Não há espaço aqui';

  @override
  String get deckFillForMe => 'Preencher para mim';

  @override
  String get deckTryIt => 'Testar';

  @override
  String get deckLayouts => 'Layouts';

  @override
  String get deckPortrait => 'Vertical';

  @override
  String get deckLandscape => 'Horizontal';

  @override
  String get deckAddSearch => 'Busque o que ele pode fazer';

  @override
  String get deckLive => 'Ao vivo no deck';

  @override
  String get deckSuggested => 'Sugestões';

  @override
  String get deckMusic => 'Música';

  @override
  String get deckClock => 'Relógio';

  @override
  String get deckName => 'Nome';

  @override
  String get deckDoes => 'O que faz';

  @override
  String get deckAccent => 'Destaque';

  @override
  String get deckRename => 'Renomear';

  @override
  String get deckNewLayout => 'Começar um novo de';

  @override
  String get deckBlank => 'Em branco';

  @override
  String get deckPresenter => 'Apresentador';

  @override
  String get deckLandscapeFromPortrait => 'Criar horizontal do vertical';

  @override
  String get deckMade => 'Pronto, veja na Horizontal';

  @override
  String deckUseComputers(String name) {
    return 'Usar o de $name';
  }

  @override
  String deckSavedHere(String name) {
    return 'Salvo neste telefone por enquanto. $name mantém o seu até poder receber este.';
  }

  @override
  String get deckWidth => 'Largura';

  @override
  String get deckHeight => 'Altura';

  @override
  String get deckStartFromPortrait => 'Começar do seu deck vertical';

  @override
  String get deckStartEmpty => 'Começar vazio';

  @override
  String get remoteMiddle => 'Meio';

  @override
  String get remoteMiddleClick => 'Clique do meio';

  @override
  String get remoteSendText => 'Escrever';

  @override
  String get remoteSendTextCaption =>
      'Escreva aqui com o deslizar, as palavras e as correções do seu teclado e envie para onde está o cursor do computador.';

  @override
  String get remoteSendTextHint =>
      'Uma mensagem, uma pesquisa, uma linha longa…';

  @override
  String get remoteSendTextGo => 'Enviar para o computador';

  @override
  String get settingsEdgeScroll => 'Faixa de rolagem';

  @override
  String get settingsEdgeScrollCaption =>
      'Um dedo ao longo da borda direita do touchpad rola, para usar com uma mão.';

  @override
  String get settingsKeyboardSuggestions => 'Sugestões do teclado';

  @override
  String get settingsKeyboardSuggestionsCaption =>
      'Digitação por deslize e sugestões de palavras no teclado do controle. Desativado, cada tecla vai assim que você a pressiona.';

  @override
  String get deckGridTitle => 'Grade';

  @override
  String deckGridColumns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count colunas',
      one: '1 coluna',
    );
    return '$_temp0';
  }

  @override
  String deckGridRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linhas',
      one: '1 linha',
    );
    return '$_temp0';
  }

  @override
  String get deckGridBigger => 'Blocos maiores';

  @override
  String get deckGridSmaller => 'Blocos menores';

  @override
  String get homeQuickMore => 'Mais';

  @override
  String get deckGauges => 'O computador agora';

  @override
  String get deckStatCpu => 'CPU';

  @override
  String get deckStatRam => 'Memória';

  @override
  String get deckStatSwap => 'Swap';

  @override
  String get deckStatDisk => 'Disco';

  @override
  String get deckStatBattery => 'Bateria';

  @override
  String get deckStatTemp => 'Temperatura';

  @override
  String get deckStatDown => 'Download';

  @override
  String get deckStatUp => 'Upload';

  @override
  String get deckStatUptime => 'Ligado há';

  @override
  String get deckThemeFluoro => 'Fluoro';

  @override
  String get deckThemePads => 'Pads';

  @override
  String get deckThemeCrystal => 'Cristal';

  @override
  String get ctlTextNotAllowed => 'Não enviado: o telefone não permitiu';

  @override
  String smsAskTitle(String name) {
    return '$name quer enviar um SMS';
  }

  @override
  String smsAskTo(String to) {
    return 'Para $to';
  }

  @override
  String smsAskAlways(String name) {
    return 'Não perguntar de novo para $name';
  }

  @override
  String get smsAskSend => 'Enviar';

  @override
  String get smsAskDont => 'Não enviar';

  @override
  String get settingsBluetooth => 'Bluetooth sem Wi-Fi';

  @override
  String get settingsBluetoothCaption =>
      'Notificações, área de transferência e arquivos pequenos. Gasta mais bateria.';

  @override
  String get settingsBluetoothOff => 'Ligue o Bluetooth neste celular.';

  @override
  String get settingsBluetoothDenied =>
      'Permita “Dispositivos por perto” para o Linksy.';

  @override
  String get settingsBluetoothUnpaired =>
      'Primeiro pareie o computador nas configurações de Bluetooth do Android.';

  @override
  String get commonConnectedByBluetooth => 'Conectado por Bluetooth';

  @override
  String get errorNeedsWifi =>
      'O Bluetooth é lento demais para isso. Use o mesmo Wi-Fi ou o cabo USB.';

  @override
  String get otherBuildMovedTitle => 'As notificações saíram desta versão';

  @override
  String get otherBuildTitle => 'Isto precisa da versão Play Protect';

  @override
  String get otherBuildBody =>
      'Em alguns países, o Google Play Protect bloqueia a instalação de apps que podem ler notificações ou SMS, por isso esta versão do Linksy já não o faz. A versão Play Protect faz as duas coisas. Ela é instalada por cima desta e mantém seus dispositivos e ajustes. O Android pedirá novamente o acesso às notificações.';

  @override
  String get otherBuildInstall => 'Instalar a versão Play Protect';

  @override
  String get otherBuildHelp => 'Se o Google bloquear';

  @override
  String get otherBuildKeep => 'Manter esta versão';

  @override
  String get otherBuildAllow =>
      'Permita que o Linksy instale apps e tente novamente.';

  @override
  String get otherBuildSetting =>
      'Não está nesta versão do Linksy. Toque para obter a que tem.';
}
