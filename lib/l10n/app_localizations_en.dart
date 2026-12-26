// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHome => 'Home';

  @override
  String get navOTM => 'On the move';

  @override
  String get navNotify => 'Notifications';

  @override
  String get navProfile => 'Profile';

  @override
  String get welcome => 'Welcome!';

  @override
  String get introText =>
      'Great that you\'re here! To use this app, you need to link it with your Träwelling account. Use the button below to do just that. If you don\'t have a Träwelling account yet, you can register one there as well.';

  @override
  String get titleInfo => 'Information';

  @override
  String get viewLicensesBtn => 'View Open-Source Licenses';

  @override
  String licenses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Licenses',
      one: 'License',
      zero: 'Licenses',
    );
    return '$_temp0';
  }

  @override
  String get noLicense => 'No License is available. Sorry.';

  @override
  String get addNotices => 'Additional notices';

  @override
  String get fonts => 'Fonts';

  @override
  String get close => 'Close';

  @override
  String get viewProjectBtn => 'View Project on GitHub';

  @override
  String get viewImprintBtn => 'View Imprint & Privacy Policy';

  @override
  String get addAccountBtn => 'Link Träwelling account';

  @override
  String time_summary(int days, int hours, int minutes) {
    return '${days}d ${hours}h ${minutes}min';
  }

  @override
  String points(String points, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'points',
      one: 'point',
      zero: 'points',
    );
    return '$points $_temp0';
  }

  @override
  String get morePointsNotice =>
      'To collect more points next time, make sure to check in earlier/later. To get the full amount of points, check in while you are träwelling or shortly before you board (up to 60 minutes before).';

  @override
  String get logOut => 'Log out';

  @override
  String get logOutNotice =>
      'You will be logged out, all data will be reset including preferences. Your account (settings) will not be affected';

  @override
  String get abrvHour => 'h';

  @override
  String get abrvDay => 'd';

  @override
  String get abrvMinute => 'min';

  @override
  String get offerAlt =>
      'If, after the authorization, this app didn\'t automatically open again, please press the button below. If it did, please wait up to 3 seconds to let it process your request. Depending on your network speed, this might take a bit longer';

  @override
  String get altLoginBtn => 'Use alternative';

  @override
  String get noModifcationAllowed => 'You are not allowed to edit this!';

  @override
  String get noModifcationAllowedGeneric => 'You are not allowed to do this!';

  @override
  String get statusNotFound =>
      'This status does not exist, make sure it\'s not deleted!';

  @override
  String get rateLimit => 'You are too fast. Slow down';

  @override
  String get genericErrorSnackBar => 'Oops! That didn\'t work:';

  @override
  String get notLikeable => 'Sorry, you can\'t like this status!';

  @override
  String get share => 'Share';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get join_ride => 'Join Ride';

  @override
  String get report => 'Report';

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
    return 'Sorry, you can\'t view this profile. This is either because @$username blocked you (or you blocked them), or put their profile on private. If you want, you can send a follow request.';
  }

  @override
  String get followRequest => 'Send a follow request';

  @override
  String get alreadyFollowRequest => 'You already sent a follow request';

  @override
  String get followRequestSent => 'Follow request sent!';

  @override
  String get followRequestPending => 'Follow request pending';

  @override
  String followingSnack(String username) {
    return 'You are now following @$username!';
  }

  @override
  String get followFailBlocked =>
      'This user blocked you or you blocked them. You can\'t follow them.';

  @override
  String get acceptFollowTooltip => 'Accept follow request';

  @override
  String get denyFollowTooltip => 'Deny follow request';

  @override
  String get remove => 'Remove';

  @override
  String get requestNotFound => 'This follow request doesn\'t exist (anymore)';

  @override
  String get userNotFoundSnack => 'This user does not exist';

  @override
  String get muteOrBlockUser => 'Mute/Block';

  @override
  String get mutedUser => 'Muted';

  @override
  String get blockedUser => 'Blocked';

  @override
  String get unfollowUser => 'Unfollow';

  @override
  String get followUser => 'Follow';

  @override
  String get muteOrBlockHeader => 'Would you like to block or mute this user?';

  @override
  String get blockConfirm => 'Yes, block them';

  @override
  String get muteConfirm => 'Mute them instead';

  @override
  String get cancelMuteBlock => 'Don\'t do anything';

  @override
  String get areYouSure => 'Are you sure?';

  @override
  String get blockFinalConfirm =>
      'Please note that as of now, unblocking isn\'t possible in Traewelcross.';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get unmuteUser => 'Unmute';

  @override
  String get unblockUser => 'Unblock';

  @override
  String get loading => 'Loading...';

  @override
  String get rideNotFound => 'Ride not found';

  @override
  String get statusDeletedSuccessful => 'Status successfully deleted!';

  @override
  String get editStatus => 'Edit Status';

  @override
  String get checkIn => 'Check in';

  @override
  String get statusText => 'Status';

  @override
  String get privateTrip => 'Personal';

  @override
  String get commuteTrip => 'Commute';

  @override
  String get businessTrip => 'Business';

  @override
  String get private => 'Private';

  @override
  String get notListed => 'Unlisted';

  @override
  String get followerOnly => 'Follower Only';

  @override
  String get public => 'Public';

  @override
  String get loggedInUsers => 'Verified Users';

  @override
  String get addEvent => 'Add Event';

  @override
  String get noEventsFound =>
      'No events have been found for the timeframe of the ride';

  @override
  String get deselectEvent => 'No event';

  @override
  String get deselectEventSubtitle =>
      'Do not associate an event with this ride';

  @override
  String get selectEventBoxTitle => 'Select an event';

  @override
  String get overrideDepartTime => 'Overridden departure time';

  @override
  String get overrideArriveTime => 'Overridden arrival time';

  @override
  String get now => 'Now';

  @override
  String get checkInOtherUsers => 'Add other users';

  @override
  String get noTrustedUsers => 'Nobody has allowed for you to check them in';

  @override
  String get checkInOtherUsersTitle => 'Select users to check in';

  @override
  String operatedBy(String operator) {
    return 'Operated By:\n$operator';
  }

  @override
  String checkedInWith(String client) {
    return 'Checked in with:\n$client';
  }

  @override
  String get checkedInWithPlain => 'Checked in with:';

  @override
  String get homeCheckInPlaceholder =>
      'Find Stop (via Name or RIL 100) or @user';

  @override
  String get stops => 'Stops';

  @override
  String get users => 'Users';

  @override
  String get locationDisabled =>
      'Location services are disabled on your device. You can\'t use this feature';

  @override
  String get locationNotAllowed =>
      'You didn\'t allow Träwelcross to access your position';

  @override
  String get locationDenyForever => 'Open Settings to allow GPS access?';

  @override
  String departuresFrom(String stop) {
    return 'Departures from: $stop';
  }

  @override
  String platformAbrv(String platform) {
    return 'Pl. $platform';
  }

  @override
  String startsAtDifferentStop(String stop) {
    return 'From: $stop';
  }

  @override
  String get suburban => 'Suburban';

  @override
  String get regional => 'Regional';

  @override
  String get national => 'Express';

  @override
  String get subway => 'Subway';

  @override
  String get tram => 'Tram';

  @override
  String get bus => 'Bus';

  @override
  String get ferry => 'Ferry';

  @override
  String get noRidesFound =>
      'No rides available at this time with this mode of transportation';

  @override
  String get earlier => 'Earlier';

  @override
  String get later => 'Later';

  @override
  String newHomeSuccessful(String station) {
    return 'Successfully set $station as home';
  }

  @override
  String get postOnFediverse => 'Share ride on Mastodon';

  @override
  String get attachToLastToot => 'Attach to last toot';

  @override
  String get save => 'Save';

  @override
  String get checkInSuccessful => 'You are Träwelling!';

  @override
  String get alsoOnThisConnection => 'Also in this connection';

  @override
  String get changeDestination => 'Change Destination';

  @override
  String get geoLocationTookTooLong =>
      'Hm, seems like we can\'t locate you right now, or there is no station near you!';

  @override
  String get reportBoxTitle => 'Report status';

  @override
  String get reportBoxReportReason => 'Reason:';

  @override
  String get reportBoxReportReasonInappropriate => 'Inappropriate';

  @override
  String get reportBoxReportReasonImplausible => 'Implausible';

  @override
  String get reportBoxReportReasonSpam => 'Spam';

  @override
  String get reportBoxReportReasonIllegal => 'Illegal';

  @override
  String get reportBoxReportReasonOther => 'Other';

  @override
  String get reportBoxDescriptionTitle => 'Description:';

  @override
  String get reportCancel => 'Cancel';

  @override
  String get reportConfirm => 'Report!';

  @override
  String get reportSending => 'Submitting your report...';

  @override
  String get reportSuccess => 'Your report has been submitted!';

  @override
  String get tagTipJourneyNumber => 'Journey Number';

  @override
  String get tagTipLocomotiveClass => 'Locomotive Class';

  @override
  String get tagTipPassengerRights => 'Passenger Rights';

  @override
  String get tagTipPrice => 'Price';

  @override
  String get tagTipRole => 'Staff role';

  @override
  String get tagTipSeat => 'Seat';

  @override
  String get tagTipTicket => 'Ticket';

  @override
  String get tagTipTravelClass => 'Travel class';

  @override
  String get tagTipVehicleNumber => 'Vehicle number';

  @override
  String get tagTipWagon => 'Coach';

  @override
  String get tagTipWagonClass => 'Coach class';

  @override
  String get tagTipJourneyNumberExample =>
      'RB 14439, ME 82848, ICE 1081, S 34747';

  @override
  String get tagTipLocomotiveClassExample => 'BR 412, 101, ...';

  @override
  String get tagTipPassengerRightsExample => 'Requested, paid out, ...';

  @override
  String get tagTipPriceExample => '69€';

  @override
  String get tagTipRoleExample => 'Conductor, train manager, ...';

  @override
  String get tagTipSeatExample => '42';

  @override
  String get tagTipTicketExample => 'Interrail, D-Ticket, ...';

  @override
  String get tagTipTravelClassExample => 'First, second, economy, ...';

  @override
  String get tagTipVehicleNumberExample => 'Tz 304, ...';

  @override
  String get tagTipWagonExample => '6';

  @override
  String get tagTipWagonClassExample => 'Avmz, Bimmdzf, ...';

  @override
  String get tagAddTag => 'Add Tag';

  @override
  String tagUnknownTip(String tagKey) {
    return 'Unknown Tag ($tagKey)';
  }

  @override
  String get tagNoTagsLeft =>
      'You already added all tags you can add. To edit or delete one, tap on the appropriate tag to do so.';

  @override
  String get settings => 'Settings';

  @override
  String get account => 'Account';

  @override
  String get appearance => 'Appearance';

  @override
  String get behavior => 'Behavior';

  @override
  String get misc => 'Miscellaneous';

  @override
  String get username => 'Username';

  @override
  String get displayName => 'Display name';

  @override
  String get fieldRequired => 'This field is required!';

  @override
  String get fieldNoSpecialChar =>
      'You may only include alphanumeric characters as well as _ and .';

  @override
  String get privateAccount => 'Private account';

  @override
  String get collectPoints => 'Collect points';

  @override
  String get allowLikes => 'Allow likes';

  @override
  String get hideCheckIns => 'Hide Check-Ins after time';

  @override
  String get noOfDaysValid => 'Number of days must be a positive integer.';

  @override
  String get noOfDays => 'Number of days to hide check-in after';

  @override
  String days(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
      zero: 'days',
    );
    return '$_temp0';
  }

  @override
  String get moreSettings => 'More settings';

  @override
  String get moreSettingsSub =>
      'To change things like your profile picture, tap here';

  @override
  String get unsavedChangesTitle => 'Unsaved Changes';

  @override
  String get unsavedChanges =>
      'You might have unsaved changes. Are you sure you want to go back?';

  @override
  String get trustedUsers => 'Trusted Users';

  @override
  String get friends => 'Friends';

  @override
  String get friendsExplanation => 'Friends (Follow each other)';

  @override
  String get noTrustedCheckIn => 'No one';

  @override
  String get trustedUsersSelectTitle => 'Who may check you in?';

  @override
  String get defaultVisibilitySelectTitle =>
      'Who may see your check in by default?';

  @override
  String get mastodonVisibilitySelectTitle =>
      'Who may see your Mastodon posts?';

  @override
  String get setupTrustedUsers => 'Modify Trusted Users';

  @override
  String get bio => 'Bio';

  @override
  String expiresAt(String exp) {
    return 'Expires At: $exp';
  }

  @override
  String get stopTrust => 'Don\'t trust this user anymore';

  @override
  String get addTrust => 'Add User';

  @override
  String get searchUser => 'Search for username';

  @override
  String get shouldTrustExpire => 'Should trusting this user expire?';

  @override
  String get trustExpireWhen => 'When should trusting this user expire?';

  @override
  String get useSystemAccent => 'Use system accent color';

  @override
  String get selectAccent => 'Select accent color:';

  @override
  String get cancel => 'Cancel';

  @override
  String get lightMode => 'Light';

  @override
  String get darkMode => 'Dark';

  @override
  String get systemMode => 'System';

  @override
  String get selectMode => 'Select Design';

  @override
  String get useLineIcons => 'Use custom line icons where available';

  @override
  String get selectMapType => 'What Map overlay should be used?';

  @override
  String get selectMapStandard => 'Standard';

  @override
  String get selectMapSignals => 'Signals';

  @override
  String get selectMapMaxSpeed => 'Max speeds';

  @override
  String userMuted(String username) {
    return 'Sorry, you can\'t view this profile. This is because you muted @$username. If you want, you can unmute them.';
  }

  @override
  String get overrideOnTimeTap =>
      'Time can be directly be overwritten by timestamp';

  @override
  String get overrideOnTimeTapExplain =>
      'You can override departure/arrival times directly by tapping the time stamp.';

  @override
  String get delaySystemTimeOverride => 'Prefill Delay';

  @override
  String get delaySystemTimeOverrideExplain =>
      'The time that needs to pass, that the prefilled time when overriding isn\'t system time, but planned time instead. Leave empty to always use system time. Tap to change.';

  @override
  String get delaySystemTimeOverrideTextField =>
      'Enter a time in minutes. Empty to disable';

  @override
  String get confirmDelete => 'Confirm deletion?';

  @override
  String get confirmDeleteExplain =>
      'If enabled, you are prompted to confirm the deletion.';

  @override
  String get hideManualOnTimeOverride => 'Hide redundant overrides';

  @override
  String get hideManualOnTimeOverrideExplain =>
      'If the manual override is equal to the planned time, it will be displayed as if no override has happened.';

  @override
  String get activateNotifications => 'Enable push notifications?';

  @override
  String get notificationChannelLikes => 'Likes';

  @override
  String get notificationChannelCheckIns => 'Checked in by other user';

  @override
  String get notificationChannelTravelTogether => 'User shares your connection';

  @override
  String get notificationChannelAccount => 'Account related';

  @override
  String get notificationChannelMisc => 'Miscellaneous';

  @override
  String get notificationPreferences => 'Notifications';

  @override
  String get openNotificationSettingsTitle => 'What notifications to receive';

  @override
  String get openNotificationSettingsSub =>
      'Toggle the notifications channels you want active in the system settings';

  @override
  String get bahnExpert => 'Open in bahn.expert';

  @override
  String get defaultTextPreferenceTitle => 'Default Text';

  @override
  String get defaultTextPreferenceSubtitle =>
      'You can choose a text that should be inserted by default when checking in. Tap to change.';

  @override
  String get errorTitle => 'Oh No! :(';

  @override
  String errorText(String errorType, String errorMsg) {
    return 'Snap! While trying to do this: **$errorType**, this error occurred: **$errorMsg**.';
  }

  @override
  String get errorDetail => 'Tap here to see the exact error returned';

  @override
  String get errorTroubleshoot =>
      'You may try any of these steps to resolve this problem:';

  @override
  String get errorTypeLogin => 'Logging you in';

  @override
  String get errorTypeHttp => 'HTTP Request';

  @override
  String get errorTypeLoginTroubleshoot =>
      '1. Check if you have internet access\n2. Check if the OAuth2 Token hasn\'t expired\n3. Clear data & login again';

  @override
  String get errorTroubleshootSuffix =>
      'If this error persists, do not hesitate to open an issue on GitHub';

  @override
  String get errorTypeUnknown => 'N/A';

  @override
  String get errorTroubleshootButtonRestart => 'Restart App';

  @override
  String get errorTroubleshootButtonLogout => 'Logout & Reset App';

  @override
  String get errorTroubleshootButtonGithub => 'Open GitHub';

  @override
  String get refreshTokenTitle => 'Refresh Token';

  @override
  String refreshTokenSubtitle(String date) {
    return 'The current token will expire on: $date. Tap here to renew.';
  }

  @override
  String get requestTimeoutMessage =>
      'The server took too long to respond. Therefore, the request has been cancelled.';

  @override
  String get retry => 'Retry';

  @override
  String get noNotificationsAvailable =>
      'You currently don\'t have any notifications';

  @override
  String get authTokenAboutToExpire =>
      'Your auth token is expiring in less than 31 days. Please renew now!';

  @override
  String get renew => 'Renew';

  @override
  String get openExternal => 'Open';

  @override
  String get experimentalPrefrences => 'Experimental';

  @override
  String get stats => 'Statistics';

  @override
  String get statisticsExperimentalNote =>
      'The statistics option is not done yet and might be unstable.';

  @override
  String get volumeBtnCtrl => 'Volume button control';

  @override
  String get volumeBtnCtrlIndicator => 'Volume button control indicator';

  @override
  String get volumeBtnCtrlIndicatorNote =>
      'If activated, an indicator will be displayed on screen to help you differentiate what counts as click and what as held. You may press it to get help on what does what.';

  @override
  String get volumeBtnCtrlNote =>
      'Use basic features using your volume buttons. I.e. when using gloves';

  @override
  String get reloginRequired =>
      'You haven\'t used Träwelcross for 30 days or longer (most probable. The saved tokens might also have become invalid through other means i.e. by revoking them in the account settings). Since the duration of the authentication tokens are limited, you now need to log in again. To prevent that happening in the future, make sure to open Träwelcross at least once every 30 days.';

  @override
  String get fontFamilyChooser => 'Which font to use?';

  @override
  String get systemFont => 'System/Default';

  @override
  String get systemFontDesc =>
      'The font your System uses if available, else Flutter Default (Roboto)';

  @override
  String get outfitFontDesc => 'The default Träwelcross app font';

  @override
  String get nunitoFontDesc => 'Rounded letters ✨';

  @override
  String get iomFontDesc => 'Monospace';

  @override
  String get rubikFontDesc => 'Modern font';

  @override
  String get suseFontDesc =>
      'A healthy mix of Sans Serif and Monospace, used for the titles and the Träwelcross icon';

  @override
  String get linefontFontDesc =>
      'It\'s like the doctor gave you a prescription';

  @override
  String get showAltDepStation =>
      'Show connections from other stops in proximity to the selected one';

  @override
  String get openDysFontDesc => 'Aims to help with symptoms of dyslexia';

  @override
  String get enableOpenDysAtLogin => 'Enable a more dyslexia-friendly font';

  @override
  String mapPageTitle(String date) {
    return 'Rides on $date';
  }

  @override
  String dateSpan(String date1, String date2) {
    return '$date1 to $date2';
  }

  @override
  String get waitForStatsMsgGeneric => 'Stats are being loaded...';

  @override
  String get alwaysUsePride => 'Always use pride-themed accents';

  @override
  String get alwaysUsePrideSub =>
      'Because queer people don\'t disappear at the end of June';

  @override
  String get checkinConflictTitle => 'Check-In Conflict';

  @override
  String checkinConflictBody(String lineName, String statusID) {
    return 'Sorry, but while trying to check you in, a conflict occurred. It\'s highly likely that you already checked into this or another connection. The first conflicting status is a ride with $lineName (ID: $statusID). Would you like to force a Check-In? (This won\'t give you any points, but will contribute to your statistics anyway.)';
  }

  @override
  String get unknown => 'Unknown';

  @override
  String arrivalIn(String h, String min) {
    return 'Arrival in $h h and $min min';
  }

  @override
  String get showActiveRideCard => 'Pin active ride';

  @override
  String get showActiveRideCardDesc =>
      'Pin your active ride to the navigation bar';

  @override
  String get multiAccount => 'Multiple Accounts';

  @override
  String get multiAccountNotice =>
      'You can add more accounts through a long tap on your profile picture in the profile tab. Expect bugs and hiccups.';

  @override
  String get noStopoversFound =>
      'Sorry, but when requesting the stops of this trip, none were found';

  @override
  String continuationTrip(String lineName, String destination) {
    return 'From here on: continues as $lineName to $destination';
  }

  @override
  String get serviceUnavailable =>
      'Sorry, but when trying to contact your selected Check-In provider, it returned a 503. This most likely means, that maintenance is being done, and it should be back in a few minutes.';

  @override
  String get checkOnTheWeb => 'Check on the Web';

  @override
  String get secondCheckInSuccess =>
      'This check-in was done in two or more parts, all were successful. Please note that you may not have received full points for your check-ins, depending on when each journey starts.';

  @override
  String get secondCheckInFailure =>
      'This check-in was supposed to be done in two or more parts, however the at least one check-in failed. Please check-in the missing part(s) of your journey manually.';

  @override
  String get replaceWithDefaultText => 'Replace with Default';

  @override
  String get systemTimeDeviationPreferenceTitle => 'Departure time deviation';

  @override
  String get systemTimeDeviationPreferenceExplanation =>
      'The time to add/subtract from the system time when opening the departures for a station';

  @override
  String get mathAddFirstPerson => 'Add';

  @override
  String get mathSubtractFirstPerson => 'Subtract';

  @override
  String systemTimeDeviationExample(String orgTime, String modTime) {
    return 'Instead of the departures for $orgTime, the departures for $modTime will be shown';
  }

  @override
  String get done => 'Done';

  @override
  String get usernameCopied => 'Username copied to clipboard!';

  @override
  String followedByNote(String displayName) {
    return '$displayName follows you';
  }

  @override
  String get routeColorColorSchemeTitle => 'Use route color as color accent';

  @override
  String get routeColorColorSchemeSubtitle =>
      'If a route color is available, display the card with that color accent';

  @override
  String get manualTripCreationTile => 'Manually create trip';

  @override
  String get manualTripCreationDialogContent =>
      'Your about to create your trip manually. That means that you have to enter some additional information besides the usual stop selection. Please note that you won\'t receive any point at all for check-ins into manually created trips!';

  @override
  String get gotIt => 'Got it!';

  @override
  String get gotItDontShow => 'Got it, don\'t show again!';

  @override
  String get manualTripOverviewTitle => 'Trips';

  @override
  String get manualTripNewTrip => 'Create new trip';

  @override
  String get manualTripTaxiHint =>
      'You\'ve selected taxi as mode of transportation. Please note, that according to the rule of traewelling.de, this is only allowed if it\'s due to passenger rides, deadheading or an on-call cab. So for example, you can add a ride that happened due to a cancelled train, but not your cab to the airport. (You should take public transport for that anyway 🤨)';

  @override
  String get taxi => 'Taxi';

  @override
  String get plane => 'Plane';

  @override
  String get freightTrain => 'Freight train';

  @override
  String get trainDetails => 'Vehicle details';

  @override
  String get lineNumber => 'Line number (i.e. S4, IC 2545)';

  @override
  String get journeyNumber => 'Journey number (i.e. 34442)';

  @override
  String get operator => 'Operator';

  @override
  String get routeDetails => 'Route details';

  @override
  String get addStopover => 'Add stopover';

  @override
  String get removeStopover => 'Remove stopover';

  @override
  String get editStopover => 'Edit stopover';

  @override
  String get manualTripOriginStop => 'Origin station';

  @override
  String get manualTripDestinationStop => 'Destination stop';

  @override
  String get searchStopover => 'Search stop';

  @override
  String get manualTripArrival => 'Arrival (optional)';

  @override
  String get manualTripDeparture => 'Departure';

  @override
  String get manualTripCreateTrip => 'Create Trip';

  @override
  String get noStationsFound =>
      'Sorry, no stopovers could be found for this ride. You can either try to reopen the departure board and selecting this ride again, or try and use the official Träwelling page.';

  @override
  String get returnToDashboard => 'Return to dashboard';

  @override
  String get openTraewelling => 'Open Träwelling';

  @override
  String notifyInfo(int counter) {
    return 'Have had troubles with push notifications recently? Please try to disable them and then enable them again. This hint will appear $counter more times';
  }

  @override
  String get ticketListViewTitle => 'Tickets';

  @override
  String get ticketListViewNoTickets => 'You haven\'t added any tickets yet';

  @override
  String get ticketListViewAddTicket => 'Add Ticket';

  @override
  String get ticketAddTicketDataFieldset => 'Ticket data';

  @override
  String get ticketAddTicketDataManual => 'or do it manually';

  @override
  String get ticketAddTicketDataFromImage => 'Read from image';

  @override
  String get ticketAddTicketDataFromCamera => 'Read from camera';

  @override
  String get ticketAddTicketDataOr => 'or';

  @override
  String get ticketAddTicketDataSuccess => 'Ticket data is set';

  @override
  String get ticketAddTicketDataReset => 'Reset ticket data';

  @override
  String get ticketAddTicketDataManuallyHint =>
      'Ticket data is not validated if the provided data can actually be encoded into the selected code type until displaying. Also, since tickets often contain binary data, manually pasting it here might not work.';

  @override
  String get ticketAddTicketDataData => 'Ticket data';

  @override
  String get ticketAddOptionalDataFieldset => 'Optional data';

  @override
  String get ticketAddOptionalDataValidBegin => 'Validity start';

  @override
  String get ticketAddOptionalDataValidEnd => 'Validity end';

  @override
  String get ticketAddOptionalDataAdditionalNotes => 'Additional Notes';

  @override
  String get ticketAddOptionalDataName => 'Ticket name';

  @override
  String get ticketAddTicketDataCameraFail =>
      'Having troubles with using the camera? A screenshot from your ticket app usually works best!';

  @override
  String ticketListViewGenericTicketName(int count) {
    return 'Ticket #$count';
  }

  @override
  String get ticketAddTicketOnDeviceInfo => 'Tickets never leave your device';

  @override
  String get ticketViewDisclaimerTitle => 'Disclaimer';

  @override
  String get ticketViewDisclaimer =>
      'This is only a recreation of your actual ticket. Train staff may ask for the actual, official ticket. Use/Present at your own risk!';

  @override
  String get ticketViewAdditionalDetails => 'Additional Details';

  @override
  String get hideTicketButton => 'Hide ticket button';

  @override
  String get alternativePolylineFetcherPreference =>
      'Use alternative polyline fetcher';

  @override
  String get alternativePolylineFetcherPreferenceHint =>
      'Use an alternative way to fetch polylines in the statistics tab. Uses more API calls and takes longer, but *might* be more accurate. Only polylines in the statistics tab are affected by this.';

  @override
  String get connectionOrStationCancelled =>
      'The connection or stop you have selected has been marked as cancelled by the data provider. You\'re still able to check in. Check the official data provider for more information.';

  @override
  String get warning => 'Warning';

  @override
  String get ignoreAndProceed => 'Ignore and proceed';

  @override
  String get stopCancelled => 'Cancelled';

  @override
  String get filter => 'Filter';

  @override
  String get filterTravelTypes => 'Means of transport';

  @override
  String get filterTravelTypesHighSpeed => 'High speed trains';

  @override
  String get filterTravelTypesIC => 'Intercity- and Eurocity trains';

  @override
  String get filterTravelTypesIR => 'Interregional- and express trains';

  @override
  String get filterTravelTypesRegional => 'Regional trains';

  @override
  String get filterTravelTypesSuburban => 'Suburban trains';

  @override
  String get filterTravelTypesSubway => 'Subway/Metro';

  @override
  String get filterTravelTypesTram => 'Tram';

  @override
  String get filterTravelTypesBus => 'Bus';

  @override
  String get filterTravelTypesFerry => 'Ferry';

  @override
  String get filterTravelTypesPlane => 'Plane';

  @override
  String get filterTravelTypesTaxi => 'Taxi';

  @override
  String get filterTravelTypesFreightTrain => 'Freight train';

  @override
  String get filterTravelPurpose => 'Reason of travel';

  @override
  String get filterApproxRoutes => 'Include approximated routes';

  @override
  String get filterApply => 'Apply filters';

  @override
  String statLoadFail(String error) {
    return 'Sorry, but these stats failed to load ($error)';
  }

  @override
  String get statsStatOverviewOverviewTitle => 'Overview';

  @override
  String statsStatOverviewOverview(DateTime startDate, DateTime endDate) {
    final intl.DateFormat startDateDateFormat = intl.DateFormat.MMMd(
      localeName,
    );
    final String startDateString = startDateDateFormat.format(startDate);
    final intl.DateFormat endDateDateFormat = intl.DateFormat.MMMd(localeName);
    final String endDateString = endDateDateFormat.format(endDate);

    return 'From $startDateString to $endDateString you...';
  }

  @override
  String statsStatOverviewOverviewTotalCheckins(num count) {
    return '...checked in $count times';
  }

  @override
  String statsStatOverviewOverviewActiveDays(num count) {
    return '...were active on $count day(s)';
  }

  @override
  String statsStatOverviewOverviewTotalDistance(num count) {
    return '...traveled $count km';
  }

  @override
  String statsStatOverviewOverviewMeanDistance(num count) {
    return '...traveled $count km/journey on average';
  }

  @override
  String get statsStatOverviewLongestDistance =>
      'This was the longest Check-In (by distance)';

  @override
  String get statsStatOverviewShortestDistance =>
      'This was the shortest Check-In (by distance)';

  @override
  String get statsStatOverviewLongestTime =>
      'This was the longest Check-In (by time)';

  @override
  String get statsStatOverviewShortestTime =>
      'This was the shortest Check-In (by time)';

  @override
  String get statsStatOverviewStatusNotAvailable =>
      'Sorry, but you didn\'t do any journeys in this timeframe. Therefore, no status can be displayed.';

  @override
  String get statsStatFavoritesTitle => 'Favorites';

  @override
  String get statsStatFavoritesSubtitle =>
      'Your most used stops, routes and lines';

  @override
  String get statsStatFavortiesStops => 'Favorite stops';

  @override
  String get statsStatFavortiesLines => 'Favorite lines';

  @override
  String get statsStatFavortiesRoutes => 'Favorite routes';

  @override
  String get statsStatFavoritesNotAvailable =>
      'Sorry, but you didn\'t do any journeys in this timeframe. Therefore, no favorites can be displayed';

  @override
  String get statsStatHistoryTitle => 'All-Time Statistics';

  @override
  String checkInCount(num count) {
    return '$count Check-Ins';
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
    return 'Using $appName at $appUrl running version $version';
  }

  @override
  String get likeOwnPostAllowed => 'Show the like button on your own rides';

  @override
  String get language => 'Language';

  @override
  String get lang_en => 'English - English';

  @override
  String get lang_de => 'Deutsch - German';

  @override
  String get lang_sys => 'System';

  @override
  String get loggerSettings => 'Logging';

  @override
  String get loggerSettingsRestart =>
      'Note that changes here will only become active after a restart of the app. The app restarts when leaving this page.';

  @override
  String get loggerActivateTitle => 'Enable logging';

  @override
  String get loggerActivateSubtitle =>
      'Enable logging to make debugging easier.';

  @override
  String get loggerActivateAlertContent =>
      'Caution: You\'re about to enable logging. Every request that is made and (possibly) it\'s response will now be written to a file. Due to the nature of using a Check-In Service, this will likely save sensitive data to these logs. The logs are not redacted. Be careful when sharing and be mindful of your privacy, and especially the privacy of others.\nNote: unless explicitly turned on, the response of successful requests will NOT be logged.';

  @override
  String get loggingActive =>
      'Logging active. Check settings to configure and disable.';

  @override
  String get loggerAlsoSuccessTitle =>
      'Also log the response of successful requests';

  @override
  String get loggerAlsoSuccessSubtitle => 'The responses will NOT be redacted';

  @override
  String get loggerAlsoSuccessAlertContent =>
      'You\'re about to turn on the logging of responses of successful requests. Due to the nature of using a Check-In service, sharing this log unredacted can negatively affect your privacy. It can also negatively affect the privacy of others, i.e. when accessing a hidden status that isn\'t yours. Still proceed?';

  @override
  String get loggerAlsoBodyTitle => 'Also log request body';

  @override
  String get loggerAlsoBodySubtitle =>
      'Log what exactly is being sent to the server';

  @override
  String get loggerAlsoBodyAlertContent =>
      'You\'re about to add to the logs what is sent to the server (besides the URL). Note that while this isn\'t affecting the privacy of others that much, when you enable this, refresh and access tokens will be logged (among other things). These tokens might give other people access to your account. Be very careful.';

  @override
  String get loggerDisclaimer =>
      'Always be careful before sharing these logs. They likely contain sensitive data.';

  @override
  String get customizePride => 'Adjust which flags to display';

  @override
  String get customizePrideDialogSubtitle =>
      'If none are selected, no preference is taken into account.';

  @override
  String get rainbowFlag => 'Rainbow';

  @override
  String get transFlag => 'Transgender';

  @override
  String get interFlag => 'Intersex';

  @override
  String get lesbianFlag => 'Gay WLW';

  @override
  String get gayFlag => 'Gay MLM';

  @override
  String get nbFlag => 'Non-binary';

  @override
  String get panFlag => 'Pansexual';

  @override
  String get biFlag => 'Bisexual';

  @override
  String get asexFlag => 'Asexual';

  @override
  String get aromFlag => 'Aromantic';

  @override
  String get customFlag => 'Add own flag';

  @override
  String get customFlagAddColor => 'Add color';

  @override
  String get customFlagTapToMod => 'Tap to change';

  @override
  String customFlagTitle(int count) {
    return 'Custom flag #$count';
  }

  @override
  String get customFlagNote =>
      'Custom flags are always active and cannot be hidden, only removed';

  @override
  String get updateLineIcons => 'Update Line icons';

  @override
  String get updatingLineIcons => 'Line icons are being updated...';

  @override
  String get updatingLineIconsDone => 'Line icons successfully updated';

  @override
  String updateLineIconsLastUpdate(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'M/d/y H:m',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return 'Last updated: $dateString';
  }

  @override
  String get stationRadius =>
      'Radius in meters around the station in which departures are searched';

  @override
  String get darkerMode => 'Enable darker mode';

  @override
  String get updateNotify => 'Träwelcross has been updated!';

  @override
  String get jollyModeActive =>
      'It\'s the season to be jolly. Configure in settings (including this message).';

  @override
  String get jollyPreferences => 'Jollyness';

  @override
  String get jollyLevelQuestion => 'How jolly are you feeling?';

  @override
  String get jollyLevelGrinch => 'Not jolly at all :(';

  @override
  String get jollyLevelGrinchSubtitle => 'Will disable all snow';

  @override
  String get jollyLevelRegular => 'A regular amount of jollyness';

  @override
  String get jollyLevelRegularSubtitle => 'It snows in the title bar';

  @override
  String get jollyLevelExtreme => 'Overly jolly';

  @override
  String get jollyLevelExtremeSubtitle =>
      'Like regular, but it will also snow in the background.';

  @override
  String get jollyHideStartup => 'Hide startup message';

  @override
  String get rateTheApp => 'Rate Träwelcross';

  @override
  String get shareDialogTitle => 'Share your journey';

  @override
  String get shareDialogImageHint =>
      'Even though the image may look small in this preview, it will have a regular viewing size when sharing';

  @override
  String get shareDialogTextOnly => 'Text only';

  @override
  String get shareDialogPicture => 'Text and Image';

  @override
  String get sharePreference => 'How should journeys be shared?';

  @override
  String get sharePrefAsk => 'Always ask';

  @override
  String get sharePrefImage => 'Always as image';

  @override
  String get sharePrefText => 'Always as text';

  @override
  String get tapHintEasterEgg0 =>
      'Sorry, this ain\'t Arrakis and you\'re no Fremen. No sandworms to be found here!//Wrong settings to enable developer mode at!//Stop that! Some people want to sleep.//The saying is \"knock on wood\", not \"knock on version\".//Those who would give up essential Liberty, to purchase a little temporary Safety, deserve neither Liberty nor Safety.//Tired of tapping yet?//Your ad here!';

  @override
  String get importRide => 'Import ride';

  @override
  String get importRideWhatsThis => 'What\'s this?';

  @override
  String get importRideExplain =>
      'Here, you can import rides/travel itineraries created in external apps. Currenly supported apps are:\n- DB Navigator (Deutsche Bahn)\nYou can skip this page by sharing the Text containing a supported link with Träwelcross through the sharing dialog!';

  @override
  String get importRideExperimental =>
      'This is, and most likely always will be, an experimental feature. Operators may change their APIs at will. While you should be fine, proceed at own risk!';

  @override
  String get importRideTextFieldHint => 'Paste link/text containing link';

  @override
  String get importRideNoURLFound =>
      'No URL was found in the pasted text. Please try only pasting the URL instead.';

  @override
  String get importRideNotSupported =>
      'The first found URL doesn\'t seem to be a URL that comes from a supported operator.';

  @override
  String get sorry => 'Sorry!';

  @override
  String get importRideWaiting =>
      'Your journey data is being fetched and mapped to your check-in provider. Please wait...';

  @override
  String get importRideFailure =>
      'Sorry, Träwelcross failed to import this ride. This is because:';

  @override
  String get importRideFailureNoStationNameMatch =>
      'At least once a name of a stop that was provided by the 3rd party app couldn\'t be mapped to a stop provided by your check-in provider.';

  @override
  String get importRideFailureNoLineNameMatch =>
      'At least once a line name provided by the 3rd party app couldn\'t be found at that time at a departure stop. This happens when a line has a significantly different name with the 3rd party compared to your check-in provider!';

  @override
  String get importRideFailureUnexpectedResponse =>
      'At least once did the operators\' API return an unexpected response or status code.';

  @override
  String get importRideFailureNoLineWithStation =>
      'At least one line on your journey doesn\'t stop at a stop it\'s supposed to stop at, according to the 3rd party app. This may happen when a line does extra stops that the check-in provider doesn\'t know of. It might also be because Träwelcross matched the wrong stops on accident.';

  @override
  String get importRideFailureListEmpty =>
      'Sorry, the mapped journey is empty. This can happen when no leg of the journey could be imported. Therefore, you cannot import this ride.';

  @override
  String get importRideSuccess =>
      'Journey successfully imported. See below for what check-ins will be made. Note that because sometimes the station and line names deriviate between check-in provider and 3rd party operator, Träwelcross can only make an educated guess! Also: the shown indicator icons in the journey(s) are only there as an example. Your actual settings will be applied when checking in.';

  @override
  String get importRideSemiSuccess =>
      'Journey semi-successfully imported. See below for which check-ins can be made. Errors occured and some parts of your journey are very likely missing. Also: the shown indicator icons in the journey(s) are only there as an example. Your actual settings will be applied when checking in.';
}
