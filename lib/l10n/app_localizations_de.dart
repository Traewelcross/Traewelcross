// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get navHome => 'Start';

  @override
  String get navOTM => 'Unterwegs';

  @override
  String get navNotify => 'Benachrichtigungen';

  @override
  String get navProfile => 'Profil';

  @override
  String get welcome => 'Willkommen!';

  @override
  String get introText =>
      'Toll, dass du da bist! Um diese App zu nutzen, musst du erst dein Träwelling-Konto dieser App hinzufügen. Nutze den Button unten um genau das zu tun. Wenn du noch kein Träwelling-Konto hast, kannst du dort auch eines erstellen.';

  @override
  String get titleInfo => 'Informationen';

  @override
  String get viewLicensesBtn => 'Open-Source-Lizenzen einsehen';

  @override
  String licenses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lizenzen',
      one: 'Lizenz',
      zero: 'Lizenzen',
    );
    return '$_temp0';
  }

  @override
  String get noLicense => 'Keine Lizenz verfügbar';

  @override
  String get addNotices => 'Weitere Hinweise';

  @override
  String get fonts => 'Schriftarten';

  @override
  String get close => 'Schließen';

  @override
  String get viewProjectBtn => 'Projekt auf GitHub ansehen';

  @override
  String get viewImprintBtn => 'Impressum & Datenschutz';

  @override
  String get addAccountBtn => 'Träwelling-Konto hinzufügen';

  @override
  String time_summary(int days, int hours, int minutes) {
    return '$days T. $hours Std. $minutes Min.';
  }

  @override
  String points(String points, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Punkte',
      one: 'Punkt',
      zero: 'Punkte',
    );
    return '$points $_temp0';
  }

  @override
  String get morePointsNotice =>
      'Um nächstes Mal mehr Punkte zu erhalten, checke pünktlicher ein. Um die volle Anzahl an Punkten zu erhalten, checke ein während du unterwegs bist oder (bis zu 60 Minuten) vorher.';

  @override
  String get logOut => 'Abmelden';

  @override
  String get logOutNotice =>
      'Du wirst abgemeldet und die Einstellungen zurückgesetzt. Dein Account und die damit verbundenen Einstellungen sind nicht betroffen';

  @override
  String get abrvHour => 'Std.';

  @override
  String get abrvDay => 'T.';

  @override
  String get abrvMinute => 'Min.';

  @override
  String get offerAlt =>
      'Wenn nach der Autorisierung Träwelcross nicht automatisch geöffnet wurde, verwende den Button unten. Wenn die App automatisch geöffnet wurde, warte bitte ein wenig, damit die Anfrage verarbeitet werden kann. Das kann, je nach Netzgeschwindigkeit, etwas dauern.';

  @override
  String get altLoginBtn => 'Alternativer Login';

  @override
  String get noModifcationAllowed =>
      'Du bist nicht berechtigt das zu bearbeiten!';

  @override
  String get noModifcationAllowedGeneric =>
      'Du bist nicht berechtigt das zu tun!';

  @override
  String get statusNotFound =>
      'Dieser Status existiert nicht. Stelle sicher, dass er nicht gelöscht ist!';

  @override
  String get rateLimit => 'Du bist zu schnell! Verfahre langsamer.';

  @override
  String get genericErrorSnackBar => 'Ups! Das hat nicht funktioniert:';

  @override
  String get notLikeable => 'Du kannst diesen Status nicht liken!';

  @override
  String get share => 'Teilen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get delete => 'Löschen';

  @override
  String get join_ride => 'Auch einchecken';

  @override
  String get report => 'Melden';

  @override
  String likes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'likes',
      one: 'like',
      zero: 'likes',
    );
    return '$_temp0';
  }

  @override
  String privateOrBlocked(String username) {
    return 'Entschuldige, aber du kannst dieses Profil nicht anschauen. Das kann daran liegen, weil @$username dich blockiert hat (oder du @$username), oder weil das Profil auf Privat ist. Wenn du willst, kannst du versuchen, eine Folgeanfrage zu stellen.';
  }

  @override
  String get followRequest => 'Folgeanfrage stellen';

  @override
  String get alreadyFollowRequest => 'Du hast schon eine Folgeanfrage gestellt';

  @override
  String get followRequestSent => 'Folgeanfrage gestellt!';

  @override
  String get followRequestPending => 'Folgeanfrage ausstehend';

  @override
  String followingSnack(String username) {
    return 'Du folgst nun @$username!';
  }

  @override
  String get followFailBlocked =>
      'Diese:r Benutzer:in hat dich geblockt, oder du ihn/sie, daher ist folgen nicht möglich.';

  @override
  String get acceptFollowTooltip => 'Folgeanfrage akzeptieren';

  @override
  String get denyFollowTooltip => 'Folgeanfrage ablehnen';

  @override
  String get remove => 'Entfernen';

  @override
  String get requestNotFound => 'Diese Folgeanfrage existiert nicht (mehr)';

  @override
  String get userNotFoundSnack => 'Diese:r Benutzer:in existiert nicht';

  @override
  String get muteOrBlockUser => 'Stumm schalten/Blocken';

  @override
  String get mutedUser => 'Stumm';

  @override
  String get blockedUser => 'Blockiert';

  @override
  String get unfollowUser => 'Entfolgen';

  @override
  String get followUser => 'Folgen';

  @override
  String get muteOrBlockHeader =>
      'Möchtest du diese:n Benutzer:in blockieren oder stummschalten?';

  @override
  String get blockConfirm => 'Ja, blockieren';

  @override
  String get muteConfirm => 'Stattdessen stumm schalten';

  @override
  String get cancelMuteBlock => 'Nichts tun';

  @override
  String get areYouSure => 'Bist du sicher?';

  @override
  String get blockFinalConfirm =>
      'Bitte beachte, dass ein Entblocken in Träwelcross nicht möglich ist.';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get unmuteUser => 'Laut schalten';

  @override
  String get unblockUser => 'Blockierung aufheben';

  @override
  String get loading => 'Laden...';

  @override
  String get rideNotFound => 'Status nicht gefunden';

  @override
  String get statusDeletedSuccessful => 'Status erfolgreich gelöscht!';

  @override
  String get editStatus => 'Status bearbeiten';

  @override
  String get checkIn => 'Check-in';

  @override
  String get statusText => 'Status';

  @override
  String get privateTrip => 'Privat';

  @override
  String get commuteTrip => 'Arbeitsweg';

  @override
  String get businessTrip => 'Geschäftlich';

  @override
  String get private => 'Privat';

  @override
  String get notListed => 'Nicht gelistet';

  @override
  String get followerOnly => 'Nur Follower';

  @override
  String get public => 'Öffentlich';

  @override
  String get loggedInUsers => 'Angemeldete Benutzer:innen';

  @override
  String get addEvent => 'Event hinzufügen';

  @override
  String get noEventsFound =>
      'Keine Events existieren innerhalb des Zeitfensters deiner Reise';

  @override
  String get deselectEvent => 'Kein Event';

  @override
  String get deselectEventSubtitle =>
      'Deine Reise hängt mit keinem Event zusammen';

  @override
  String get selectEventBoxTitle => 'Event auswählen';

  @override
  String get overrideDepartTime => 'Manuelle Abfahrtszeit';

  @override
  String get overrideArriveTime => 'Manuelle Ankunftszeit';

  @override
  String get now => 'Jetzt';

  @override
  String get checkInOtherUsers => 'Weitere Benutzer:innen einchecken';

  @override
  String get noTrustedUsers =>
      'Niemand erlaubt dir, Check-Ins für sie zu erstellen';

  @override
  String get checkInOtherUsersTitle =>
      'Wähle Benutzer:innen zum Einchecken aus';

  @override
  String operatedBy(String operator) {
    return 'Betrieben von:\n$operator';
  }

  @override
  String checkedInWith(String client) {
    return 'Eingecheckt mit:\n$client';
  }

  @override
  String get checkedInWithPlain => 'Eingecheckt mit:';

  @override
  String get homeCheckInPlaceholder =>
      'Haltestelle (über Namen oder RIL100) oder @benutzer finden';

  @override
  String get stops => 'Haltestellen';

  @override
  String get users => 'Benutzer:innen';

  @override
  String get locationDisabled =>
      'Der GPS-Dienst auf deinem Gerät ist deaktiviert';

  @override
  String get locationNotAllowed =>
      'Du hast Träwelcross nicht erlaubt auf deinen Standort zuzugreifen';

  @override
  String get locationDenyForever => 'Einstellungen öffnen, um GPS zu erlauben?';

  @override
  String departuresFrom(String stop) {
    return 'Abfahrten von: $stop';
  }

  @override
  String platformAbrv(String platform) {
    return 'Gl. $platform';
  }

  @override
  String startsAtDifferentStop(String stop) {
    return 'Ab: $stop';
  }

  @override
  String get suburban => 'S-Bahn';

  @override
  String get regional => 'Regional';

  @override
  String get national => 'Fernverkehr';

  @override
  String get subway => 'U-Bahn';

  @override
  String get tram => 'Tram';

  @override
  String get bus => 'Bus';

  @override
  String get ferry => 'Fähre';

  @override
  String get noRidesFound =>
      'Keine Verbindungen mit diesen Optionen gefunden :(';

  @override
  String get earlier => 'Früher';

  @override
  String get later => 'Später';

  @override
  String newHomeSuccessful(String station) {
    return 'Erfolgreich $station als Zuhause festgelegt';
  }

  @override
  String get postOnFediverse => 'Auf Mastodon teilen';

  @override
  String get attachToLastToot => 'An letzten Toot anhängen';

  @override
  String get save => 'Speichern';

  @override
  String get checkInSuccessful => 'Erfolgreich eingecheckt!';

  @override
  String get alsoOnThisConnection => 'Auch in dieser Verbindung';

  @override
  String get changeDestination => 'Ziel ändern';

  @override
  String get geoLocationTookTooLong =>
      'Leider kannst du gerade nicht verortet werden, oder keine Station ist in deiner Nähe!';

  @override
  String get reportBoxTitle => 'Status melden';

  @override
  String get reportBoxReportReason => 'Grund:';

  @override
  String get reportBoxReportReasonInappropriate => 'Unangemessen';

  @override
  String get reportBoxReportReasonImplausible => 'Unplausibel';

  @override
  String get reportBoxReportReasonSpam => 'Spam';

  @override
  String get reportBoxReportReasonIllegal => 'Illegal';

  @override
  String get reportBoxReportReasonOther => 'Etwas anderes';

  @override
  String get reportBoxDescriptionTitle => 'Beschreibung:';

  @override
  String get reportCancel => 'Abbrechen';

  @override
  String get reportConfirm => 'Melden!';

  @override
  String get reportSending => 'Dein Bericht wird gesendet...';

  @override
  String get reportSuccess => 'Dein Bericht wurde gesendet!';

  @override
  String get tagTipJourneyNumber => 'Fahrtnummer';

  @override
  String get tagTipLocomotiveClass => 'Baureihe';

  @override
  String get tagTipPassengerRights => 'Fahrgastrechte';

  @override
  String get tagTipPrice => 'Preis';

  @override
  String get tagTipRole => 'Rolle';

  @override
  String get tagTipSeat => 'Sitzplatz';

  @override
  String get tagTipTicket => 'Ticket';

  @override
  String get tagTipTravelClass => 'Reiseklasse';

  @override
  String get tagTipVehicleNumber => 'Fahrzeugnummer';

  @override
  String get tagTipWagon => 'Wagon';

  @override
  String get tagTipWagonClass => 'Wagongattung';

  @override
  String get tagTipJourneyNumberExample =>
      'RB 14439, ME 82848, ICE 1081, S 34747';

  @override
  String get tagTipLocomotiveClassExample => 'BR 412, 101, ...';

  @override
  String get tagTipPassengerRightsExample => 'Angefragt, ausgezahlt, ...';

  @override
  String get tagTipPriceExample => '69 €';

  @override
  String get tagTipRoleExample => 'Tf, Zugchef';

  @override
  String get tagTipSeatExample => '42';

  @override
  String get tagTipTicketExample => 'Niedersachsentarif, D-Ticket, ...';

  @override
  String get tagTipTravelClassExample => '1. Klasse, 2. Klasse, ...';

  @override
  String get tagTipVehicleNumberExample => 'Tz 304, ...';

  @override
  String get tagTipWagonExample => '6';

  @override
  String get tagTipWagonClassExample => 'Avmz, Bimmdzf, ...';

  @override
  String get tagAddTag => 'Tag hinzufügen';

  @override
  String tagUnknownTip(String tagKey) {
    return 'Unbekanntes Tag ($tagKey)';
  }

  @override
  String get tagNoTagsLeft =>
      'Du hast bereits alle Tags, die du hinzufügen kannst, hinzugefügt. Um einen Tag zu löschen/editieren, drücke auf das jeweilige Tag.';

  @override
  String get settings => 'Einstellungen';

  @override
  String get account => 'Konto';

  @override
  String get appearance => 'Erscheinungsbild';

  @override
  String get behavior => 'Verhalten';

  @override
  String get misc => 'Sonstiges';

  @override
  String get username => 'Benutzername';

  @override
  String get displayName => 'Anzeigename';

  @override
  String get fieldRequired => 'Dieses Feld ist auszufüllen!';

  @override
  String get fieldNoSpecialChar =>
      'Du darfst nur Alphanumerischezeichen sowie _ und . verwenden.';

  @override
  String get privateAccount => 'Privates Konto';

  @override
  String get collectPoints => 'Punkte sammeln';

  @override
  String get allowLikes => 'Likes erlauben';

  @override
  String get hideCheckIns => 'Status nach einer Zeit verstecken';

  @override
  String get noOfDaysValid =>
      'Die Anzahl Tage muss eine positive, ganze Zahl sein.';

  @override
  String get noOfDays => 'Tage, nachdem die Status versteckt werden sollen';

  @override
  String days(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tage',
      one: 'Tag',
      zero: 'Tage',
    );
    return '$_temp0';
  }

  @override
  String get moreSettings => 'Mehr Einstellungen';

  @override
  String get moreSettingsSub =>
      'Um Dinge wie z.B. dein Profilbild anzupassen, drücke hier';

  @override
  String get unsavedChangesTitle => 'Ungespeicherte Änderungen';

  @override
  String get unsavedChanges =>
      'Du hast evtl. ungespeicherte Änderungen. Bist du sicher, dass zurückwillst?';

  @override
  String get trustedUsers => 'Vertraute Benutzer:innen';

  @override
  String get friends => 'Freunde';

  @override
  String get friendsExplanation => 'Freunde (ihr folgt euch gegenseitig)';

  @override
  String get noTrustedCheckIn => 'Keine:r';

  @override
  String get trustedUsersSelectTitle => 'Wer darf dich mit Einchecken?';

  @override
  String get defaultVisibilitySelectTitle =>
      'Wer darf deine Status standardmäßig sehen?';

  @override
  String get mastodonVisibilitySelectTitle =>
      'Wer darf deine Mastodon-Posts sehen?';

  @override
  String get setupTrustedUsers => 'Vertraute Benutzer:innen anpassen';

  @override
  String get bio => 'Bio';

  @override
  String expiresAt(String exp) {
    return 'Läuft ab am: $exp';
  }

  @override
  String get stopTrust => 'Benutzer:in nicht mehr vertrauen';

  @override
  String get addTrust => 'Benutzer:in hinzufügen';

  @override
  String get searchUser => 'Benutzer:in suchen';

  @override
  String get shouldTrustExpire => 'Soll das Vertrauen ablaufen?';

  @override
  String get trustExpireWhen => 'Wann soll das Vertrauen ablaufen?';

  @override
  String get useSystemAccent => 'Systemakzent verwenden';

  @override
  String get selectAccent => 'Akzentfarbe auswählen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get lightMode => 'Hell';

  @override
  String get darkMode => 'Dunkel';

  @override
  String get systemMode => 'System';

  @override
  String get selectMode => 'Design auswählen';

  @override
  String get useLineIcons => 'Linienicons anzeigen, wenn verfügbar';

  @override
  String get selectMapType =>
      'Welches Kartenoverlaydesign soll angezeigt werden?';

  @override
  String get selectMapStandard => 'Standard';

  @override
  String get selectMapSignals => 'Signale';

  @override
  String get selectMapMaxSpeed => 'Höchstgeschwindigkeiten';

  @override
  String userMuted(String username) {
    return 'Sorry, du kannst dieses Profil nicht anschauen. Das liegt daran, dass @$username stumm geschaltet ist. Entstummen?';
  }

  @override
  String get overrideOnTimeTap => 'Zeit mit Zeitstempel überschreiben';

  @override
  String get overrideOnTimeTapExplain =>
      'Du kannst Ankunft/Abfahrt direkt über tippen auf den Zeitstempel überschreiben.';

  @override
  String get delaySystemTimeOverride => 'Vorausfüllverzögerung';

  @override
  String get delaySystemTimeOverrideExplain =>
      'Die Zeit die verstreichen muss, dass die vorausgefüllte Zeit nicht Systemzeit, sondern die geplante Zeit ist. Leer lassen, um immer Systemzeit zu nutzen. Tippen zum Ändern.';

  @override
  String get delaySystemTimeOverrideTextField =>
      'Zeit in Minuten eingeben. Leer zum Deaktivieren';

  @override
  String get confirmDelete => 'Löschen bestätigen?';

  @override
  String get confirmDeleteExplain =>
      'Wenn an, wirst du gefragt, ob du den Status wirklich löschen willst.';

  @override
  String get hideManualOnTimeOverride => 'Unnötige Überschreibungen verstecken';

  @override
  String get hideManualOnTimeOverrideExplain =>
      'Wenn die überschriebene Zeit gleich mit der geplanten Zeit ist, wird es so angezeigt, als hätte kein Überschreiben stattgefunden';

  @override
  String get activateNotifications => 'Benachrichtigungen aktivieren';

  @override
  String get notificationChannelLikes => 'Likes';

  @override
  String get notificationChannelCheckIns => 'Check-ins';

  @override
  String get notificationChannelTravelTogether => 'Mit in der Verbindung';

  @override
  String get notificationChannelAccount => 'Account';

  @override
  String get notificationChannelMisc => 'Sonstiges';

  @override
  String get notificationPreferences => 'Benachrichtigungen';

  @override
  String get openNotificationSettingsTitle =>
      'Welche Benachrichtigungen willst du erhalten?';

  @override
  String get openNotificationSettingsSub =>
      'Ändere die Benachrichtigungskanäle in den Einstellungen';

  @override
  String get bahnExpert => 'In bahn.expert öffnen';

  @override
  String get defaultTextPreferenceTitle => 'Standardtext';

  @override
  String get defaultTextPreferenceSubtitle =>
      'Der Text, der standardmäßig eingetragen werden soll, wenn du eincheckst. Zum Ändern tippen.';

  @override
  String get errorTitle => 'Oh nein! :(';

  @override
  String errorText(String errorType, String errorMsg) {
    return 'Verdammt! Während versucht wurde: **$errorType**, ist folgendes passiert: **$errorMsg**.';
  }

  @override
  String get errorDetail => 'Tippe hier, um den genauen Fehler zu sehen';

  @override
  String get errorTroubleshoot =>
      'Du kannst einen dieser Schritte probieren, um das Problem zu lösen:';

  @override
  String get errorTypeLogin => 'Dich einloggen';

  @override
  String get errorTypeHttp => 'HTTP Anfrage';

  @override
  String get errorTypeLoginTroubleshoot =>
      '1. Überprüfe ob du Internet hast\n2. Überprüfe, ob der Authentifizierungstoken nicht abgelaufen ist\n3. Zurücksetzen und neu anmelden';

  @override
  String get errorTroubleshootSuffix =>
      'Wenn dieser Fehler bestehen bleibt, scheue dich nicht ein Issue auf GitHub zu öffnen';

  @override
  String get errorTypeUnknown => 'Nicht verfügbar';

  @override
  String get errorTroubleshootButtonRestart => 'App neu starten';

  @override
  String get errorTroubleshootButtonLogout => 'Abmelden & App zurücksetzen';

  @override
  String get errorTroubleshootButtonGithub => 'GitHub öffnen';

  @override
  String get refreshTokenTitle => 'Token erneuern';

  @override
  String refreshTokenSubtitle(String date) {
    return 'Der aktuelle Token läuft ab am: $date. Hier tippen, um ihn zu erneuern.';
  }

  @override
  String get requestTimeoutMessage =>
      'Der Server hat zu lange gebraucht, um zu antworten. Die Anfrage wurde abgebrochen.';

  @override
  String get retry => 'Neu probieren';

  @override
  String get noNotificationsAvailable => 'Du hast keine Benachrichtigungen.';

  @override
  String get authTokenAboutToExpire =>
      'Dein Authentifizierungstoken läuft in weniger als 31 Tagen ab!';

  @override
  String get renew => 'Erneuern';

  @override
  String get openExternal => 'Öffnen';

  @override
  String get experimentalPrefrences => 'Experimentell';

  @override
  String get stats => 'Statistiken';

  @override
  String get statisticsExperimentalNote =>
      'Der Statistikentab ist noch nicht fertig und könnte instabil sein.';

  @override
  String get volumeBtnCtrl => 'Lautstärketasten überschreiben';

  @override
  String get volumeBtnCtrlIndicator => 'Lautstärketastenindikator';

  @override
  String get volumeBtnCtrlIndicatorNote =>
      'Zeige einen Indikator an, mit dem du besser unterscheiden kannst, ab wann ein einfaches klicken als gedrückt gehalten gilt. Du kannst ihn antippen und dir anzeigen lassen, was du auf der jeweiligen Seite tun kannst.';

  @override
  String get volumeBtnCtrlNote =>
      'Benutze Grundfeatures der App mit den Lautstärketasten, z.B. wenn du Handschuhe anhast.';

  @override
  String get reloginRequired =>
      'Du hast Träwelcross länger als 30 Tage nicht mehr verwendet (wahrscheinlich. Es kann auch sein, dass der Token aus anderen Gründen nicht mehr verwendbar ist, z.B. wenn du ihn manuell in den Accounteinstellungen zurückgezogen hast). Aufgrund der begrenzten Laufzeit der Tokens musst du dich jetzt neu anmelden. Wenn du das in Zukunft vermeiden willst, stelle bitte sicher, Träwelcross mindestens einmal alle 30 Tage zu starten';

  @override
  String get fontFamilyChooser => 'Schriftart';

  @override
  String get systemFont => 'System/Standard';

  @override
  String get systemFontDesc =>
      'Die Schriftart die dein System nutzt wenn verfügbar, sonst Roboto';

  @override
  String get outfitFontDesc => 'Die Standard Träwelcross Schriftart';

  @override
  String get nunitoFontDesc => 'Runde Buchstaben ✨';

  @override
  String get iomFontDesc => 'Monospace';

  @override
  String get rubikFontDesc => 'Moderne Schrift';

  @override
  String get suseFontDesc =>
      'Ein gesunder Mix aus Monospace und Sans Serif, Standard für die Titelleiste und den \"Träwelcross\"-Schriftzug (pun not intended)';

  @override
  String get linefontFontDesc => 'Für Mediziner:innen aller Art';

  @override
  String get showAltDepStation =>
      'Abfahrten für Stationen in der Nähe der ausgewählten anzeigen';

  @override
  String get openDysFontDesc => 'Kann bei Legasthenie helfen!';

  @override
  String get enableOpenDysAtLogin =>
      'Legastheniefreundlichere Schrift aktivieren';

  @override
  String mapPageTitle(String date) {
    return 'Fahrten am $date';
  }

  @override
  String dateSpan(String date1, String date2) {
    return '$date1 bis $date2';
  }

  @override
  String get waitForStatsMsgGeneric => 'Statistiken werden geladen...';

  @override
  String get alwaysUsePride => 'Immer Pridefarbakzente verwenden';

  @override
  String get alwaysUsePrideSub =>
      'Weil queere Menschen Ende Juni nicht verschwinden';

  @override
  String get checkinConflictTitle => 'Konflikt';

  @override
  String checkinConflictBody(String lineName, String statusID) {
    return 'Entschuldige, aber während dem Versuch dich einzuchecken, kam es zu einem Konflikt. Es ist sehr wahrscheinlich, dass du bereits in diese oder eine andere Verbindung eingecheckt bist. Der erste Konfliktauslöser war eine Fahrt mit der Linie $lineName (ID: $statusID). Möchtest du einen Check-in erzwingen? (Du wirst keine Punkte erhalten, trotzdem wird die Fahrt mit in die Statistik einbezogen)';
  }

  @override
  String get unknown => 'Unbekannt';

  @override
  String arrivalIn(String h, String min) {
    return 'Ankunft in $h Std. und $min Min.';
  }

  @override
  String get showActiveRideCard => 'Aktive Fahrt anpinnen';

  @override
  String get showActiveRideCardDesc =>
      'Deine aktuell stattfindende Fahrt wird an die Navigationsleiste angepinnt';

  @override
  String get multiAccount => 'Mehrere Accounts';

  @override
  String get multiAccountNotice =>
      'Du kannst mehrere Accounts hinzufügen, indem du dein Profilbild im Profiltab lange gedrückt hältst. Erwarte Fehler.';

  @override
  String get noStopoversFound =>
      'Entschuldige, aber beim Abfragen der Haltestellen kam ein leeres Ergebnis zurück';

  @override
  String continuationTrip(String lineName, String destination) {
    return 'Ab hier: fährt weiter als $lineName nach $destination';
  }

  @override
  String get serviceUnavailable =>
      'Entschuldige, aber bei dem Versuch, deinen Check-in Provider zu kontaktieren, kam der Code 503 zurück. Vermutlich werden gerade Wartungsarbeiten durchgeführt, die in ein paar Minuten vorbei sein sollten. Komme später wieder.';

  @override
  String get checkOnTheWeb => 'Im Web anzeigen';

  @override
  String get secondCheckInSuccess =>
      'Dieser Check-in wurde in zwei oder mehr Teilen durchgeführt. Die Teile deiner Reise wurden erfolgreich eingecheckt. Bitte beachte, dass du für deine Teile eventuell nicht die volle Punktzahl erreicht hast, je nachdem, wann die jeweilligen Reisen beginnen';

  @override
  String get secondCheckInFailure =>
      'Dieser Check-in sollte in zwei oder mehr Teilen durchgeführt werden. Allerdings kam es beim Check-in von mindestens einem Teil deiner Reise zu einem Fehler. Bitte checke diese(n) Teil(e) manuell ein.';

  @override
  String get replaceWithDefaultText => 'Mit Standardtext ersetzen';

  @override
  String get systemTimeDeviationPreferenceTitle => 'Abfahrtszeitabweichung';

  @override
  String get systemTimeDeviationPreferenceExplanation =>
      'Die Zeit, die von der Systemzeit abgewichen werden soll, wenn die Abfahrten einer Station eingesehen werden.';

  @override
  String get mathAddFirstPerson => 'Addiere';

  @override
  String get mathSubtractFirstPerson => 'Subtrahiere';

  @override
  String systemTimeDeviationExample(String orgTime, String modTime) {
    return 'Anstelle der Abfahrten für $orgTime, werden die Abfahrten für $modTime angezeigt';
  }

  @override
  String get done => 'Fertig';

  @override
  String get usernameCopied => 'Benutzername kopiert!';

  @override
  String followedByNote(String displayName) {
    return '$displayName folgt dir';
  }

  @override
  String get routeColorColorSchemeTitle =>
      'Routenfarbe als Farbakzent verwenden';

  @override
  String get routeColorColorSchemeSubtitle =>
      'Wenn eine Routenfarbe verfügbar ist, nimmt die jeweilige Fahrt diesen Farbakzent an';

  @override
  String get manualTripCreationTile => 'Fahrt manuell erstellen';

  @override
  String get manualTripCreationDialogContent =>
      'Du bist davor, deine Fahrt manuell zu erstellen. Das bedeutet, dass du einige Zusatzinformationen angeben musst. Bitte beachte, dass dir auf manuell erstellte Fahrten keine Punkte angerechnet werden.';

  @override
  String get gotIt => 'Verstanden!';

  @override
  String get gotItDontShow => 'Verstanden, nicht erneut zeigen!';

  @override
  String get manualTripOverviewTitle => 'Fahrten';

  @override
  String get manualTripNewTrip => 'Neue Fahrt erstellen';

  @override
  String get manualTripTaxiHint =>
      'Du hast Taxi als Kategorie ausgewählt. Das ist nach den Regeln von traewelling.de nur erlaubt, wenn es sich um ein Ruftaxi handelt, oder um eine Taxifahrt durch Fahrgastrechte oder Gastfahrten. Wenn diese Taxifahrt statt deinem Zug stattfindet ist das also okay, aber deine Fahrt zum Flughafen eher nicht. (Da solltest du ehhh mit den öffentlichen hinfahren 🤨)';

  @override
  String get taxi => 'Taxi';

  @override
  String get plane => 'Flugzeug';

  @override
  String get freightTrain => 'Güterzug';

  @override
  String get trainDetails => 'Fahrzeugdetails';

  @override
  String get lineNumber => 'Linie (z.B. S4, IC 2545)';

  @override
  String get journeyNumber => 'Fahrtnummer (z.B. 34442)';

  @override
  String get operator => 'Betreiber';

  @override
  String get routeDetails => 'Routendetails';

  @override
  String get addStopover => 'Halt hinzufügen';

  @override
  String get removeStopover => 'Halt entfernen';

  @override
  String get editStopover => 'Halt bearbeiten';

  @override
  String get manualTripOriginStop => 'Starthalt';

  @override
  String get manualTripDestinationStop => 'Endpunkt';

  @override
  String get searchStopover => 'Halt suchen';

  @override
  String get manualTripArrival => 'Ankunft (optional)';

  @override
  String get manualTripDeparture => 'Abfahrt';

  @override
  String get manualTripCreateTrip => 'Fahrt erstellen';

  @override
  String get noStationsFound =>
      'Entschuldige, aber es konnten keine Haltepunkte für diese Reise gefunden werden. Du kannst a) probieren die Abfahrten neu abzurufen und diese Fahrt erneut auswählen oder b) probieren über Träwelling einzuchecken';

  @override
  String get returnToDashboard => 'Zum Dashboard zurück';

  @override
  String get openTraewelling => 'Träwelling öffnen';

  @override
  String notifyInfo(int counter) {
    return 'Probleme mit Pushbenachrichtigungen gehabt in letzter Zeit? Bitte versuche sie zu de- und dann wieder zu aktivieren. Diese Nachricht wird noch $counter Mal erscheinen.';
  }

  @override
  String get ticketListViewTitle => 'Fahrscheine';

  @override
  String get ticketListViewNoTickets =>
      'Du hast noch keine Fahrscheine hinzugefügt';

  @override
  String get ticketListViewAddTicket => 'Fahrschein hinzufügen';

  @override
  String get ticketAddTicketDataFieldset => 'Fahrscheindaten';

  @override
  String get ticketAddTicketDataManual => 'oder manuell anpassen';

  @override
  String get ticketAddTicketDataFromImage => 'Aus Bild einlesen';

  @override
  String get ticketAddTicketDataFromCamera => 'Mit Kamera einlesen';

  @override
  String get ticketAddTicketDataOr => 'oder';

  @override
  String get ticketAddTicketDataSuccess => 'Fahrscheindaten gesetzt';

  @override
  String get ticketAddTicketDataReset => 'Fahrscheindaten anpassen';

  @override
  String get ticketAddTicketDataManuallyHint =>
      'Fahrscheindaten werden nicht validiert bis der Fahrschein tatsächlich angezeigt wird. Außerdem beinhalten die Barcodes oft Binärdaten, daher funktioniert manuelles hinzufügen womöglich nicht.';

  @override
  String get ticketAddTicketDataData => 'Fahrscheindaten';

  @override
  String get ticketAddOptionalDataFieldset => 'Optionale Informationen';

  @override
  String get ticketAddOptionalDataValidBegin => 'Gültigkeitsbeginn';

  @override
  String get ticketAddOptionalDataValidEnd => 'Gültigkeitsende';

  @override
  String get ticketAddOptionalDataAdditionalNotes => 'Weitere Notizen';

  @override
  String get ticketAddOptionalDataName => 'Fahrscheinname';

  @override
  String get ticketAddTicketDataCameraFail =>
      'Probleme mit der Kamera? Ein Screenshot aus deiner Fahrscheinapp funktioniert meistens am besten!';

  @override
  String ticketListViewGenericTicketName(int count) {
    return 'Fahrschein Nr. $count';
  }

  @override
  String get ticketAddTicketOnDeviceInfo =>
      'Fahrscheine verlassen nie dein Gerät';

  @override
  String get ticketViewDisclaimerTitle => 'Achtung';

  @override
  String get ticketViewDisclaimer =>
      'Dies ist ein neu erzeugter Fahrschein. Das Zugpersonal wird dich eventuell nach dem originalen Fahrschein aus App/auf Papier fragen. Benutze/Zeige den neu erzeugten Fahrschein auf eigene Gefahr!';

  @override
  String get ticketViewAdditionalDetails => 'Weitere Informationen';

  @override
  String get hideTicketButton => 'Fahrscheinknopf verstecken';

  @override
  String get alternativePolylineFetcherPreference =>
      'Alternativer Polyline Fetcher';

  @override
  String get alternativePolylineFetcherPreferenceHint =>
      'Alternative Methode Polylines vom Server zu holen. Dauert länger und benötigt mehr API-Aufrufe, *könnte* aber genauer sein. Nur die Ansicht in den Statistiken ist hiervon betroffen.';

  @override
  String get connectionOrStationCancelled =>
      'Die von dir ausgewählte Verbindung oder Haltestelle wurde vom Datenprovider als \"fällt aus\" markiert. Das hindert dich nicht daran, den Check-in durchzuführen. Überprüfe ggf. beim Transportunternehmen, ob diese Verbindung/Haltestelle tatsächlich entfällt.';

  @override
  String get warning => 'Achtung!';

  @override
  String get ignoreAndProceed => 'Ignorieren und fortfahren';

  @override
  String get stopCancelled => 'fällt aus';

  @override
  String get filter => 'Filter';

  @override
  String get filterTravelTypes => 'Transportmittel';

  @override
  String get filterTravelTypesHighSpeed => 'Hochgeschwindigkeitszüge';

  @override
  String get filterTravelTypesIC => 'Intercity- und Eurocityzüge';

  @override
  String get filterTravelTypesIR => 'Interregio- und Schnellzüge';

  @override
  String get filterTravelTypesRegional => 'Regionalzüge';

  @override
  String get filterTravelTypesSuburban => 'S-Bahn';

  @override
  String get filterTravelTypesSubway => 'U-Bahn';

  @override
  String get filterTravelTypesTram => 'Straßenbahn';

  @override
  String get filterTravelTypesBus => 'Bus';

  @override
  String get filterTravelTypesFerry => 'Fähre';

  @override
  String get filterTravelTypesPlane => 'Flugzeug';

  @override
  String get filterTravelTypesTaxi => 'Taxi';

  @override
  String get filterTravelTypesFreightTrain => 'Güterzug';

  @override
  String get filterTravelPurpose => 'Grund der Reise';

  @override
  String get filterApproxRoutes => 'Geschätzte Abschnitte anzeigen';

  @override
  String get filterApply => 'Filter anwenden';

  @override
  String statLoadFail(String error) {
    return 'Entschuldige, aber diese Statistik konnte nicht geladen werden ($error)';
  }

  @override
  String get statsStatOverviewOverviewTitle => 'Übersicht';

  @override
  String statsStatOverviewOverview(DateTime startDate, DateTime endDate) {
    final intl.DateFormat startDateDateFormat = intl.DateFormat.MMMd(
      localeName,
    );
    final String startDateString = startDateDateFormat.format(startDate);
    final intl.DateFormat endDateDateFormat = intl.DateFormat.MMMd(localeName);
    final String endDateString = endDateDateFormat.format(endDate);

    return 'Vom $startDateString bis zum $endDateString...';
  }

  @override
  String statsStatOverviewOverviewTotalCheckins(num count) {
    return '...hast du $count mal eingecheckt';
  }

  @override
  String statsStatOverviewOverviewActiveDays(num count) {
    return '...warst du an $count Tag(en) aktiv';
  }

  @override
  String statsStatOverviewOverviewTotalDistance(num count) {
    return '...hast du $count km zurückgelegt';
  }

  @override
  String statsStatOverviewOverviewMeanDistance(num count) {
    return '...hast du durchschnittlich $count km mit jeder Reise zurückgelegt';
  }

  @override
  String get statsStatOverviewLongestDistance =>
      'Das war deine längste Reise (Distanz)';

  @override
  String get statsStatOverviewShortestDistance =>
      'Das war deine kürzeste Reise (Distanz)';

  @override
  String get statsStatOverviewLongestTime =>
      'Das war deine längste Reise (Zeit)';

  @override
  String get statsStatOverviewShortestTime =>
      'Das war deine kürzeste Reise (Zeit)';

  @override
  String get statsStatOverviewStatusNotAvailable =>
      'Entschuldige, aber für diesen Zeitrahmen hast du keine Reisen eingetragen, daher kann keine angezeigt werden.';

  @override
  String get statsStatFavoritesTitle => 'Favoriten';

  @override
  String get statsStatFavoritesSubtitle =>
      'Deine meistgenutzten Haltestellen, Linien und Verbindungen';

  @override
  String get statsStatFavortiesStops => 'Liebste Stationen';

  @override
  String get statsStatFavortiesLines => 'Liebste Linien';

  @override
  String get statsStatFavortiesRoutes => 'Liebste Verbindungen';

  @override
  String get statsStatFavoritesNotAvailable =>
      'Entschuldige, aber für diesen Zeitrahmen hast du keine Reisen eingetragen, daher können keine Favoriten angezeigt werden.';

  @override
  String get statsStatHistoryTitle => 'Allzeitstatistiken';

  @override
  String checkInCount(num count) {
    return '$count Check-ins';
  }

  @override
  String monthYear(DateTime monthYear) {
    final intl.DateFormat monthYearDateFormat = intl.DateFormat.yMMMM(
      localeName,
    );
    final String monthYearString = monthYearDateFormat.format(monthYear);

    return '$monthYearString';
  }

  @override
  String appInfo(String appName, String appUrl, String version) {
    return 'Benutze $appName auf $appUrl mit Version $version';
  }

  @override
  String get likeOwnPostAllowed => 'Like-Button bei eigenen Fahrten anzeigen';

  @override
  String get language => 'Sprache';

  @override
  String get lang_en => 'English - Englisch';

  @override
  String get lang_de => 'Deutsch - Deutsch';

  @override
  String get lang_sys => 'System';

  @override
  String get loggerSettings => 'Protokoll';

  @override
  String get loggerSettingsRestart =>
      'Beachte, dass Änderungen hier erst nach einem Appneustart aktiv werden. Die App startet beim Verlassen der Seite neu.';

  @override
  String get loggerActivateTitle => 'Protokollieren aktivieren';

  @override
  String get loggerActivateSubtitle =>
      'Protokollierung von Serveranfragen aktivieren, um Debugging zu erleichtern.';

  @override
  String get loggerActivateAlertContent =>
      'Achtung: Du bist dabei, die Protokollierung einzuschalten. Jede Anfrage an den Server und ggf. die Antwort des Servers wird nun in einer Datei gespeichert. Es liegt in der Natur der Sache/eines Check-in Dienstes, dass dies sehr wahrscheinlich dazu führt, dass diese Datei sensible Daten enthalten wird. Die Protokolle werden nicht zensiert. Sei vorsichtig und denke an deine Privatsphäre, aber INSBESONDERE an die Privatsphäre von anderen.\nAnmerkung: ist eine Anfrage erfolgreich, wird die Antwort des Servers standardmäßig nicht mit protokolliert.';

  @override
  String get loggingActive =>
      'Protokollierung aktiv. Überprüfe die Einstellungen zur Anpassung und Abschaltung';

  @override
  String get loggerAlsoSuccessTitle =>
      'Antworten von erfolgreichen Anfragen protokollieren';

  @override
  String get loggerAlsoSuccessSubtitle => 'Antworten sind NICHT zensiert.';

  @override
  String get loggerAlsoSuccessAlertContent =>
      'Du bist dabei, die Protokollierung von Antworten einzuschalten, wenn die Anfrage beim Server erfolgreich hatte. Es liegt in der Natur der Sache/eines Check-in Dienstes, dass das Teilen dieses Protokolls ohne Zensur wahrscheinlich negative Auswirkungen auf deine Privatsphäre hat. Es kann außerdem die Privatsphäre von anderen verletzten, z.B. wenn du einen versteckten Status aufrufst, der nicht deiner ist. Trotzdem fortfahren?';

  @override
  String get loggerAlsoBodyTitle => 'Anfragedaten genauer protokollieren';

  @override
  String get loggerAlsoBodySubtitle =>
      'Protokolliert was außer der URL zum Server gesendet wird';

  @override
  String get loggerAlsoBodyAlertContent =>
      'Du bist dabei, auch zu protokollieren, was genau zum Server gesendet wird. Beachte, dass das zwar nicht so sehr Einfluss auf die Privatsphäre von anderen hat, allerdings tauchen so unter anderem refresh und access Token im Protokoll auf. Diese Tokens können anderen Leuten ggf. Zugriff auf deinen Account geben. Sei sehr vorsichtig.';

  @override
  String get loggerDisclaimer =>
      'Sei vorsichtig bevor du diese Logs teilst. Sie enthalten wahrscheinlich sensible Daten.';

  @override
  String get customizePride => 'Flaggen anpassen';

  @override
  String get customizePrideDialogSubtitle =>
      'Wenn keine ausgewählt ist, wird keine Präferenz gesetzt';

  @override
  String get rainbowFlag => 'Regenbogen';

  @override
  String get transFlag => 'Transgender';

  @override
  String get interFlag => 'Intersex';

  @override
  String get lesbianFlag => 'Homosexuell (FLF)';

  @override
  String get gayFlag => 'Homosexuell (MLM)';

  @override
  String get nbFlag => 'Nicht-binär';

  @override
  String get panFlag => 'Pansexuell';

  @override
  String get biFlag => 'Bisexuell';

  @override
  String get asexFlag => 'Asexuell';

  @override
  String get aromFlag => 'Aromantisch';

  @override
  String get customFlag => 'Eigene Flagge hinzufügen';

  @override
  String get customFlagAddColor => 'Farbe hinzufügen';

  @override
  String get customFlagTapToMod => 'Tippen zum Ändern';

  @override
  String customFlagTitle(int count) {
    return 'Eigene Flagge Nr. $count';
  }

  @override
  String get customFlagNote =>
      'Eigene Flaggen sind immer aktiv und können nur durch Entfernen versteckt werden';

  @override
  String get updateLineIcons => 'Linienicons updaten';

  @override
  String get updatingLineIcons => 'Linienicons werden geupdated...';

  @override
  String get updatingLineIconsDone => 'Linienicons erfolgreich aktualisiert';

  @override
  String updateLineIconsLastUpdate(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'd.M.y H:m',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return 'Letztes Update: $dateString';
  }

  @override
  String get stationRadius =>
      'Der Radius in Metern, um die Station, in dem Abfahrten gesucht werden';

  @override
  String get darkerMode => 'Dunkleren Modus aktivieren';

  @override
  String get updateNotify => 'Träwelcross wurde geupdatet!';

  @override
  String get jollyModeActive =>
      'Es ist Weihnachtszeit. Konfiguriere den Schnee in den Einstellungen (inkl. dieser Nachricht)';

  @override
  String get jollyPreferences => 'Weihnachtszeit';

  @override
  String get jollyLevelQuestion => 'Wie weihnachtlich fühlst du dich?';

  @override
  String get jollyLevelGrinch => 'Gar nicht weihnachtlich :(';

  @override
  String get jollyLevelGrinchSubtitle => 'Deaktiviert jeglichen Schnee';

  @override
  String get jollyLevelRegular => 'Durchschnittlich weihnachtlich';

  @override
  String get jollyLevelRegularSubtitle => 'Es schneit in der Titelzeile';

  @override
  String get jollyLevelExtreme => 'Überdurchschnittlich weihnachtlich';

  @override
  String get jollyLevelExtremeSubtitle =>
      'Wie durchschnittlich, aber es schneit zusätzlich noch im Hintergrund';

  @override
  String get jollyHideStartup => 'Startnachricht verstecken';

  @override
  String get rateTheApp => 'Träwelcross bewerten';

  @override
  String get shareDialogTitle => 'Teile deine Reise';

  @override
  String get shareDialogImageHint =>
      'Obwohl das Bild hier etwas kleiner angezeigt wird, wird es beim Teilen eine normale Größe haben';

  @override
  String get shareDialogTextOnly => 'Nur Text teilen';

  @override
  String get shareDialogPicture => 'Bild und Text';

  @override
  String get sharePreference => 'Wie sollen Reisen geteilt werden?';

  @override
  String get sharePrefAsk => 'Immer fragen';

  @override
  String get sharePrefImage => 'Immer als Bild';

  @override
  String get sharePrefText => 'Immer als Text';

  @override
  String get tapHintEasterEgg0 =>
      'Sorry, aber das ist nicht Arrakis und du bist kein Fremen. Hier gibt\'s keine Sandwürmer!//Falsche Einstellungen um den Entwicklermodus zu aktivieren!//Lass das! Manche Leute versuchen zu schlafen.//Es heißt \"Klopf auf Holz\", nicht \"Klopf auf Version\".//Nazis von der Straße fegen!//Wer wesentliche Freiheiten aufgibt, um eine geringfügige Sicherheit zu bewirken, verdient weder Freiheit, noch Sicherheit.//Mehrzweckeier//Kein Gott, kein Staat, kein Ticketautomat.//Gebt Nazis die Straße zurück, Stein für Stein.//Hier könnte ihre Werbung stehen!';

  @override
  String get importRide => 'Fahrt importieren';

  @override
  String get importRideWhatsThis => 'Was ist das?';

  @override
  String get importRideExplain =>
      'Hier kannst du Reisen bzw. Fahrten importieren, die in externen Apps erstellt wurden. Aktuell unterstützte Apps sind:\n-DB Navigator (Deutsche Bahn)\nDu kannst deine Verbindung auch direkt mit Träwelcross teilen und so diese Seite überspringen!';

  @override
  String get importRideExperimental =>
      'Dieses Feature ist experimentell und wird es wohl auch immer bleiben. Betreiber könnnen ihere APIs ohne Ankündigen verändern. Auch wenn alles funktionieren sollte, handelst du auf eigenes Risiko!';

  @override
  String get importRideTextFieldHint => 'Link/Text mit Link hier einfügen';

  @override
  String get importRideNoURLFound =>
      'Im eingefügten Text konnte keine URL gefunden werden. Bitte probiere nur den Link einzufügen';

  @override
  String get importRideNotSupported =>
      'Die erste gefundene URL scheint keine unterstüzte zu sein.';

  @override
  String get sorry => 'Entschuldigung!';

  @override
  String get importRideWaiting =>
      'Deine Reisedaten werden abgefragt und den Daten deines Check-in Providers zugeordnet. Bitte warte...';

  @override
  String get importRideFailure =>
      'Entschuldige, aber Träwelcross konnte deine Reisedaten nicht importieren. Denn:';

  @override
  String get importRideFailureNoStationNameMatch =>
      'Mindestens einmal konnte ein Stationsname, der vom Drittanbieter zur Verfügung gestellt wurde, keiner Station deines Check-in Providers zugeordnet werden.';

  @override
  String get importRideFailureNoLineNameMatch =>
      'Mindestens einmal konnte ein Linienname, der vom Drittanbierter zur Verfügung gestellt wurde, an einer Abfahrtshaltestelle nicht gefunden werden. Das kann passieren, wenn der Linienname bei deinem Check-in Provider zu stark von dem Namen beim Drittanbierter abweicht.';

  @override
  String get importRideFailureUnexpectedResponse =>
      'Mindestens einmal hat die API des Drittanbieters hat eine unerwartete Antwort gelieftert!';

  @override
  String get importRideFailureNoLineWithStation =>
      'Mindestens eine Linie auf deiner Reise hält, zumindest nach deinem Check-in Provider, nicht dort, wo sie laut Drittanbieter halten soll. Das kann passieren, wenn die Linie Zusatzhalte macht, über die der Check-in Provider nicht Bescheid weiß. Es kann auch sein, das Träwelcross die Stationen falsch zugeordnet hat.';

  @override
  String get importRideFailureListEmpty =>
      'Aus irgendeinem Grund ist, obwohl der eigentliche Import nicht fehschlug, deine Liste deiner Verbindungen leer. Daher kannst du diese Fahrt nicht importieren.';

  @override
  String get importRideSuccess =>
      'Reisedaten erfolgreich übernommen. Siehe unten, welche Check-ins geplant sind. Beachte, dass manchmal Stationen/Liniennamen stark zwischen Check-in Provider und Drittanbieter abweichen. Daher kann Träwelcross nur vermuten. Außerdem sind die Indikatoricons bei den Reisen lediglich als Beispiel dort. Beim Check-in werden deine tatsächlichen Einstellungen übernommen.';

  @override
  String get importRideSemiSuccess =>
      'Reisedaten nicht komplett erfolgreich übernommen. Siehe unten, welche Check-ins du machen kannst. Fehler sind aufgetreten und manche Teile deiner Reise fehlen wahrscheinlich. Außerdem sind die Indikatoricons bei den Reisen lediglich als Beispiel dort. Beim Check-in werden deine tatsächlichen Einstellungen übernommen.';
}
