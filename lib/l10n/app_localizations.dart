import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// Label for home page
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Label for On-The-Move-Page
  ///
  /// In en, this message translates to:
  /// **'On the move'**
  String get navOTM;

  /// Label for notification page
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get navNotify;

  /// Label for profile page
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// The word welcome
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get welcome;

  /// Introduction text for on-boarding
  ///
  /// In en, this message translates to:
  /// **'Great that you\'re here! To use this app, you need to link it with your Träwelling account. Use the button below to do just that. If you don\'t have a Träwelling account yet, you can register one there as well.'**
  String get introText;

  /// Title Bar Heading for app_info.dart
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get titleInfo;

  /// Text for the Button on the AppInfo page to view licenses of used libraries/projects
  ///
  /// In en, this message translates to:
  /// **'View Open-Source Licenses'**
  String get viewLicensesBtn;

  /// The word license (also available pluralized)
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Licenses} =1{License} other{Licenses}}'**
  String licenses(int count);

  /// Text to show when License is, for some reason, missing.
  ///
  /// In en, this message translates to:
  /// **'No License is available. Sorry.'**
  String get noLicense;

  /// Additional notices text for license viewer
  ///
  /// In en, this message translates to:
  /// **'Additional notices'**
  String get addNotices;

  /// No description provided for @fonts.
  ///
  /// In en, this message translates to:
  /// **'Fonts'**
  String get fonts;

  /// The word close
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Text AppInfo Button, GitHub
  ///
  /// In en, this message translates to:
  /// **'View Project on GitHub'**
  String get viewProjectBtn;

  /// Text AppInfo Button, Legal
  ///
  /// In en, this message translates to:
  /// **'View Imprint & Privacy Policy'**
  String get viewImprintBtn;

  /// Login Button text
  ///
  /// In en, this message translates to:
  /// **'Link Träwelling account'**
  String get addAccountBtn;

  /// Zeigt eine zusammengefasste Zeit an
  ///
  /// In en, this message translates to:
  /// **'{days}d {hours}h {minutes}min'**
  String time_summary(int days, int hours, int minutes);

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'{points} {count, plural, =0{points} =1{point} other{points}}'**
  String points(String points, int count);

  /// No description provided for @morePointsNotice.
  ///
  /// In en, this message translates to:
  /// **'To collect more points next time, make sure to check in earlier/later. To get the full amount of points, check in while you are träwelling or shortly before you board (up to 60 minutes before).'**
  String get morePointsNotice;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @logOutNotice.
  ///
  /// In en, this message translates to:
  /// **'You will be logged out, all data will be reset including preferences. Your account (settings) will not be affected'**
  String get logOutNotice;

  /// No description provided for @abrvHour.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get abrvHour;

  /// No description provided for @abrvDay.
  ///
  /// In en, this message translates to:
  /// **'d'**
  String get abrvDay;

  /// No description provided for @abrvMinute.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get abrvMinute;

  /// No description provided for @offerAlt.
  ///
  /// In en, this message translates to:
  /// **'If, after the authorization, this app didn\'t automatically open again, please press the button below. If it did, please wait up to 3 seconds to let it process your request. Depending on your network speed, this might take a bit longer'**
  String get offerAlt;

  /// No description provided for @altLoginBtn.
  ///
  /// In en, this message translates to:
  /// **'Use alternative'**
  String get altLoginBtn;

  /// No description provided for @noModifcationAllowed.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to edit this!'**
  String get noModifcationAllowed;

  /// No description provided for @noModifcationAllowedGeneric.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to do this!'**
  String get noModifcationAllowedGeneric;

  /// No description provided for @statusNotFound.
  ///
  /// In en, this message translates to:
  /// **'This status does not exist, make sure it\'s not deleted!'**
  String get statusNotFound;

  /// No description provided for @rateLimit.
  ///
  /// In en, this message translates to:
  /// **'You are too fast. Slow down'**
  String get rateLimit;

  /// No description provided for @genericErrorSnackBar.
  ///
  /// In en, this message translates to:
  /// **'Oops! That didn\'t work:'**
  String get genericErrorSnackBar;

  /// No description provided for @notLikeable.
  ///
  /// In en, this message translates to:
  /// **'Sorry, you can\'t like this status!'**
  String get notLikeable;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @join_ride.
  ///
  /// In en, this message translates to:
  /// **'Join Ride'**
  String get join_ride;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @likes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{likes} =1{like} other{likes}}'**
  String likes(int count);

  /// No description provided for @privateOrBlocked.
  ///
  /// In en, this message translates to:
  /// **'Sorry, you can\'t view this profile. This is either because @{username} blocked you (or you blocked them), or put their profile on private. If you want, you can send a follow request.'**
  String privateOrBlocked(String username);

  /// No description provided for @followRequest.
  ///
  /// In en, this message translates to:
  /// **'Send a follow request'**
  String get followRequest;

  /// No description provided for @alreadyFollowRequest.
  ///
  /// In en, this message translates to:
  /// **'You already sent a follow request'**
  String get alreadyFollowRequest;

  /// No description provided for @followRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Follow request sent!'**
  String get followRequestSent;

  /// No description provided for @followRequestPending.
  ///
  /// In en, this message translates to:
  /// **'Follow request pending'**
  String get followRequestPending;

  /// No description provided for @followingSnack.
  ///
  /// In en, this message translates to:
  /// **'You are now following @{username}!'**
  String followingSnack(String username);

  /// No description provided for @followFailBlocked.
  ///
  /// In en, this message translates to:
  /// **'This user blocked you or you blocked them. You can\'t follow them.'**
  String get followFailBlocked;

  /// No description provided for @acceptFollowTooltip.
  ///
  /// In en, this message translates to:
  /// **'Accept follow request'**
  String get acceptFollowTooltip;

  /// No description provided for @denyFollowTooltip.
  ///
  /// In en, this message translates to:
  /// **'Deny follow request'**
  String get denyFollowTooltip;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @requestNotFound.
  ///
  /// In en, this message translates to:
  /// **'This follow request doesn\'t exist (anymore)'**
  String get requestNotFound;

  /// No description provided for @userNotFoundSnack.
  ///
  /// In en, this message translates to:
  /// **'This user does not exist'**
  String get userNotFoundSnack;

  /// No description provided for @muteOrBlockUser.
  ///
  /// In en, this message translates to:
  /// **'Mute/Block'**
  String get muteOrBlockUser;

  /// No description provided for @mutedUser.
  ///
  /// In en, this message translates to:
  /// **'Muted'**
  String get mutedUser;

  /// No description provided for @blockedUser.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get blockedUser;

  /// No description provided for @unfollowUser.
  ///
  /// In en, this message translates to:
  /// **'Unfollow'**
  String get unfollowUser;

  /// No description provided for @followUser.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get followUser;

  /// No description provided for @muteOrBlockHeader.
  ///
  /// In en, this message translates to:
  /// **'Would you like to block or mute this user?'**
  String get muteOrBlockHeader;

  /// No description provided for @blockConfirm.
  ///
  /// In en, this message translates to:
  /// **'Yes, block them'**
  String get blockConfirm;

  /// No description provided for @muteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Mute them instead'**
  String get muteConfirm;

  /// No description provided for @cancelMuteBlock.
  ///
  /// In en, this message translates to:
  /// **'Don\'t do anything'**
  String get cancelMuteBlock;

  /// No description provided for @areYouSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get areYouSure;

  /// No description provided for @blockFinalConfirm.
  ///
  /// In en, this message translates to:
  /// **'Please note that as of now, unblocking isn\'t possible in Traewelcross.'**
  String get blockFinalConfirm;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @unmuteUser.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get unmuteUser;

  /// No description provided for @unblockUser.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblockUser;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @rideNotFound.
  ///
  /// In en, this message translates to:
  /// **'Ride not found'**
  String get rideNotFound;

  /// No description provided for @statusDeletedSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Status successfully deleted!'**
  String get statusDeletedSuccessful;

  /// No description provided for @editStatus.
  ///
  /// In en, this message translates to:
  /// **'Edit Status'**
  String get editStatus;

  /// No description provided for @checkIn.
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get checkIn;

  /// No description provided for @statusText.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusText;

  /// No description provided for @privateTrip.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get privateTrip;

  /// No description provided for @commuteTrip.
  ///
  /// In en, this message translates to:
  /// **'Commute'**
  String get commuteTrip;

  /// No description provided for @businessTrip.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get businessTrip;

  /// No description provided for @private.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get private;

  /// No description provided for @notListed.
  ///
  /// In en, this message translates to:
  /// **'Unlisted'**
  String get notListed;

  /// No description provided for @followerOnly.
  ///
  /// In en, this message translates to:
  /// **'Follower Only'**
  String get followerOnly;

  /// No description provided for @public.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get public;

  /// No description provided for @loggedInUsers.
  ///
  /// In en, this message translates to:
  /// **'Verified Users'**
  String get loggedInUsers;

  /// No description provided for @addEvent.
  ///
  /// In en, this message translates to:
  /// **'Add Event'**
  String get addEvent;

  /// No description provided for @noEventsFound.
  ///
  /// In en, this message translates to:
  /// **'No events have been found for the timeframe of the ride'**
  String get noEventsFound;

  /// No description provided for @deselectEvent.
  ///
  /// In en, this message translates to:
  /// **'No event'**
  String get deselectEvent;

  /// No description provided for @deselectEventSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Do not associate an event with this ride'**
  String get deselectEventSubtitle;

  /// No description provided for @selectEventBoxTitle.
  ///
  /// In en, this message translates to:
  /// **'Select an event'**
  String get selectEventBoxTitle;

  /// No description provided for @overrideDepartTime.
  ///
  /// In en, this message translates to:
  /// **'Overridden departure time'**
  String get overrideDepartTime;

  /// No description provided for @overrideArriveTime.
  ///
  /// In en, this message translates to:
  /// **'Overridden arrival time'**
  String get overrideArriveTime;

  /// No description provided for @now.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get now;

  /// No description provided for @checkInOtherUsers.
  ///
  /// In en, this message translates to:
  /// **'Add other users'**
  String get checkInOtherUsers;

  /// No description provided for @noTrustedUsers.
  ///
  /// In en, this message translates to:
  /// **'Nobody has allowed for you to check them in'**
  String get noTrustedUsers;

  /// No description provided for @checkInOtherUsersTitle.
  ///
  /// In en, this message translates to:
  /// **'Select users to check in'**
  String get checkInOtherUsersTitle;

  /// No description provided for @operatedBy.
  ///
  /// In en, this message translates to:
  /// **'Operated By:\n{operator}'**
  String operatedBy(String operator);

  /// No description provided for @checkedInWith.
  ///
  /// In en, this message translates to:
  /// **'Checked in with:\n{client}'**
  String checkedInWith(String client);

  /// No description provided for @checkedInWithPlain.
  ///
  /// In en, this message translates to:
  /// **'Checked in with:'**
  String get checkedInWithPlain;

  /// No description provided for @homeCheckInPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Find Stop (via Name or RIL 100) or @user'**
  String get homeCheckInPlaceholder;

  /// No description provided for @stops.
  ///
  /// In en, this message translates to:
  /// **'Stops'**
  String get stops;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @locationDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location services are disabled on your device. You can\'t use this feature'**
  String get locationDisabled;

  /// No description provided for @locationNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You didn\'t allow Träwelcross to access your position'**
  String get locationNotAllowed;

  /// No description provided for @locationDenyForever.
  ///
  /// In en, this message translates to:
  /// **'Open Settings to allow GPS access?'**
  String get locationDenyForever;

  /// No description provided for @departuresFrom.
  ///
  /// In en, this message translates to:
  /// **'Departures from: {stop}'**
  String departuresFrom(String stop);

  /// No description provided for @platformAbrv.
  ///
  /// In en, this message translates to:
  /// **'Pl. {platform}'**
  String platformAbrv(String platform);

  /// No description provided for @startsAtDifferentStop.
  ///
  /// In en, this message translates to:
  /// **'From: {stop}'**
  String startsAtDifferentStop(String stop);

  /// No description provided for @suburban.
  ///
  /// In en, this message translates to:
  /// **'Suburban'**
  String get suburban;

  /// No description provided for @regional.
  ///
  /// In en, this message translates to:
  /// **'Regional'**
  String get regional;

  /// No description provided for @national.
  ///
  /// In en, this message translates to:
  /// **'Express'**
  String get national;

  /// No description provided for @subway.
  ///
  /// In en, this message translates to:
  /// **'Subway'**
  String get subway;

  /// No description provided for @tram.
  ///
  /// In en, this message translates to:
  /// **'Tram'**
  String get tram;

  /// No description provided for @bus.
  ///
  /// In en, this message translates to:
  /// **'Bus'**
  String get bus;

  /// No description provided for @ferry.
  ///
  /// In en, this message translates to:
  /// **'Ferry'**
  String get ferry;

  /// No description provided for @noRidesFound.
  ///
  /// In en, this message translates to:
  /// **'No rides available at this time with this mode of transportation'**
  String get noRidesFound;

  /// No description provided for @earlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get earlier;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @newHomeSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Successfully set {station} as home'**
  String newHomeSuccessful(String station);

  /// No description provided for @postOnFediverse.
  ///
  /// In en, this message translates to:
  /// **'Share ride on Mastodon'**
  String get postOnFediverse;

  /// No description provided for @attachToLastToot.
  ///
  /// In en, this message translates to:
  /// **'Attach to last toot'**
  String get attachToLastToot;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @checkInSuccessful.
  ///
  /// In en, this message translates to:
  /// **'You are Träwelling!'**
  String get checkInSuccessful;

  /// No description provided for @alsoOnThisConnection.
  ///
  /// In en, this message translates to:
  /// **'Also in this connection'**
  String get alsoOnThisConnection;

  /// No description provided for @changeDestination.
  ///
  /// In en, this message translates to:
  /// **'Change Destination'**
  String get changeDestination;

  /// No description provided for @geoLocationTookTooLong.
  ///
  /// In en, this message translates to:
  /// **'Hm, seems like we can\'t locate you right now, or there is no station near you!'**
  String get geoLocationTookTooLong;

  /// No description provided for @reportBoxTitle.
  ///
  /// In en, this message translates to:
  /// **'Report status'**
  String get reportBoxTitle;

  /// No description provided for @reportBoxReportReason.
  ///
  /// In en, this message translates to:
  /// **'Reason:'**
  String get reportBoxReportReason;

  /// No description provided for @reportBoxReportReasonInappropriate.
  ///
  /// In en, this message translates to:
  /// **'Inappropriate'**
  String get reportBoxReportReasonInappropriate;

  /// No description provided for @reportBoxReportReasonImplausible.
  ///
  /// In en, this message translates to:
  /// **'Implausible'**
  String get reportBoxReportReasonImplausible;

  /// No description provided for @reportBoxReportReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get reportBoxReportReasonSpam;

  /// No description provided for @reportBoxReportReasonIllegal.
  ///
  /// In en, this message translates to:
  /// **'Illegal'**
  String get reportBoxReportReasonIllegal;

  /// No description provided for @reportBoxReportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get reportBoxReportReasonOther;

  /// No description provided for @reportBoxDescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Description:'**
  String get reportBoxDescriptionTitle;

  /// No description provided for @reportCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get reportCancel;

  /// No description provided for @reportConfirm.
  ///
  /// In en, this message translates to:
  /// **'Report!'**
  String get reportConfirm;

  /// No description provided for @reportSending.
  ///
  /// In en, this message translates to:
  /// **'Submitting your report...'**
  String get reportSending;

  /// No description provided for @reportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your report has been submitted!'**
  String get reportSuccess;

  /// No description provided for @tagTipJourneyNumber.
  ///
  /// In en, this message translates to:
  /// **'Journey Number'**
  String get tagTipJourneyNumber;

  /// No description provided for @tagTipLocomotiveClass.
  ///
  /// In en, this message translates to:
  /// **'Locomotive Class'**
  String get tagTipLocomotiveClass;

  /// No description provided for @tagTipPassengerRights.
  ///
  /// In en, this message translates to:
  /// **'Passenger Rights'**
  String get tagTipPassengerRights;

  /// No description provided for @tagTipPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get tagTipPrice;

  /// No description provided for @tagTipRole.
  ///
  /// In en, this message translates to:
  /// **'Staff role'**
  String get tagTipRole;

  /// No description provided for @tagTipSeat.
  ///
  /// In en, this message translates to:
  /// **'Seat'**
  String get tagTipSeat;

  /// No description provided for @tagTipTicket.
  ///
  /// In en, this message translates to:
  /// **'Ticket'**
  String get tagTipTicket;

  /// No description provided for @tagTipTravelClass.
  ///
  /// In en, this message translates to:
  /// **'Travel class'**
  String get tagTipTravelClass;

  /// No description provided for @tagTipVehicleNumber.
  ///
  /// In en, this message translates to:
  /// **'Vehicle number'**
  String get tagTipVehicleNumber;

  /// No description provided for @tagTipWagon.
  ///
  /// In en, this message translates to:
  /// **'Coach'**
  String get tagTipWagon;

  /// No description provided for @tagTipWagonClass.
  ///
  /// In en, this message translates to:
  /// **'Coach class'**
  String get tagTipWagonClass;

  /// No description provided for @tagTipJourneyNumberExample.
  ///
  /// In en, this message translates to:
  /// **'RB 14439, ME 82848, ICE 1081, S 34747'**
  String get tagTipJourneyNumberExample;

  /// No description provided for @tagTipLocomotiveClassExample.
  ///
  /// In en, this message translates to:
  /// **'BR 412, 101, ...'**
  String get tagTipLocomotiveClassExample;

  /// No description provided for @tagTipPassengerRightsExample.
  ///
  /// In en, this message translates to:
  /// **'Requested, paid out, ...'**
  String get tagTipPassengerRightsExample;

  /// No description provided for @tagTipPriceExample.
  ///
  /// In en, this message translates to:
  /// **'69€'**
  String get tagTipPriceExample;

  /// No description provided for @tagTipRoleExample.
  ///
  /// In en, this message translates to:
  /// **'Conductor, train manager, ...'**
  String get tagTipRoleExample;

  /// No description provided for @tagTipSeatExample.
  ///
  /// In en, this message translates to:
  /// **'42'**
  String get tagTipSeatExample;

  /// No description provided for @tagTipTicketExample.
  ///
  /// In en, this message translates to:
  /// **'Interrail, D-Ticket, ...'**
  String get tagTipTicketExample;

  /// No description provided for @tagTipTravelClassExample.
  ///
  /// In en, this message translates to:
  /// **'First, second, economy, ...'**
  String get tagTipTravelClassExample;

  /// No description provided for @tagTipVehicleNumberExample.
  ///
  /// In en, this message translates to:
  /// **'Tz 304, ...'**
  String get tagTipVehicleNumberExample;

  /// No description provided for @tagTipWagonExample.
  ///
  /// In en, this message translates to:
  /// **'6'**
  String get tagTipWagonExample;

  /// No description provided for @tagTipWagonClassExample.
  ///
  /// In en, this message translates to:
  /// **'Avmz, Bimmdzf, ...'**
  String get tagTipWagonClassExample;

  /// No description provided for @tagAddTag.
  ///
  /// In en, this message translates to:
  /// **'Add Tag'**
  String get tagAddTag;

  /// No description provided for @tagUnknownTip.
  ///
  /// In en, this message translates to:
  /// **'Unknown Tag ({tagKey})'**
  String tagUnknownTip(String tagKey);

  /// No description provided for @tagNoTagsLeft.
  ///
  /// In en, this message translates to:
  /// **'You already added all tags you can add. To edit or delete one, tap on the appropriate tag to do so.'**
  String get tagNoTagsLeft;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @behavior.
  ///
  /// In en, this message translates to:
  /// **'Behavior'**
  String get behavior;

  /// No description provided for @misc.
  ///
  /// In en, this message translates to:
  /// **'Miscellaneous'**
  String get misc;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayName;

  /// No description provided for @fieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required!'**
  String get fieldRequired;

  /// No description provided for @fieldNoSpecialChar.
  ///
  /// In en, this message translates to:
  /// **'You may only include alphanumeric characters as well as _ and .'**
  String get fieldNoSpecialChar;

  /// No description provided for @privateAccount.
  ///
  /// In en, this message translates to:
  /// **'Private account'**
  String get privateAccount;

  /// No description provided for @collectPoints.
  ///
  /// In en, this message translates to:
  /// **'Collect points'**
  String get collectPoints;

  /// No description provided for @allowLikes.
  ///
  /// In en, this message translates to:
  /// **'Allow likes'**
  String get allowLikes;

  /// No description provided for @hideCheckIns.
  ///
  /// In en, this message translates to:
  /// **'Hide Check-Ins after time'**
  String get hideCheckIns;

  /// No description provided for @noOfDaysValid.
  ///
  /// In en, this message translates to:
  /// **'Number of days must be a positive integer.'**
  String get noOfDaysValid;

  /// No description provided for @noOfDays.
  ///
  /// In en, this message translates to:
  /// **'Number of days to hide check-in after'**
  String get noOfDays;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{days} =1{day} other{days}}'**
  String days(int count);

  /// No description provided for @moreSettings.
  ///
  /// In en, this message translates to:
  /// **'More settings'**
  String get moreSettings;

  /// No description provided for @moreSettingsSub.
  ///
  /// In en, this message translates to:
  /// **'To change things like your profile picture, tap here'**
  String get moreSettingsSub;

  /// No description provided for @unsavedChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsaved Changes'**
  String get unsavedChangesTitle;

  /// No description provided for @unsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'You might have unsaved changes. Are you sure you want to go back?'**
  String get unsavedChanges;

  /// No description provided for @trustedUsers.
  ///
  /// In en, this message translates to:
  /// **'Trusted Users'**
  String get trustedUsers;

  /// No description provided for @friends.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friends;

  /// No description provided for @friendsExplanation.
  ///
  /// In en, this message translates to:
  /// **'Friends (Follow each other)'**
  String get friendsExplanation;

  /// No description provided for @noTrustedCheckIn.
  ///
  /// In en, this message translates to:
  /// **'No one'**
  String get noTrustedCheckIn;

  /// No description provided for @trustedUsersSelectTitle.
  ///
  /// In en, this message translates to:
  /// **'Who may check you in?'**
  String get trustedUsersSelectTitle;

  /// No description provided for @defaultVisibilitySelectTitle.
  ///
  /// In en, this message translates to:
  /// **'Who may see your check in by default?'**
  String get defaultVisibilitySelectTitle;

  /// No description provided for @mastodonVisibilitySelectTitle.
  ///
  /// In en, this message translates to:
  /// **'Who may see your Mastodon posts?'**
  String get mastodonVisibilitySelectTitle;

  /// No description provided for @setupTrustedUsers.
  ///
  /// In en, this message translates to:
  /// **'Modify Trusted Users'**
  String get setupTrustedUsers;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @expiresAt.
  ///
  /// In en, this message translates to:
  /// **'Expires At: {exp}'**
  String expiresAt(String exp);

  /// No description provided for @stopTrust.
  ///
  /// In en, this message translates to:
  /// **'Don\'t trust this user anymore'**
  String get stopTrust;

  /// No description provided for @addTrust.
  ///
  /// In en, this message translates to:
  /// **'Add User'**
  String get addTrust;

  /// No description provided for @searchUser.
  ///
  /// In en, this message translates to:
  /// **'Search for username'**
  String get searchUser;

  /// No description provided for @shouldTrustExpire.
  ///
  /// In en, this message translates to:
  /// **'Should trusting this user expire?'**
  String get shouldTrustExpire;

  /// No description provided for @trustExpireWhen.
  ///
  /// In en, this message translates to:
  /// **'When should trusting this user expire?'**
  String get trustExpireWhen;

  /// No description provided for @useSystemAccent.
  ///
  /// In en, this message translates to:
  /// **'Use system accent color'**
  String get useSystemAccent;

  /// No description provided for @selectAccent.
  ///
  /// In en, this message translates to:
  /// **'Select accent color:'**
  String get selectAccent;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightMode;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkMode;

  /// No description provided for @systemMode.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemMode;

  /// No description provided for @selectMode.
  ///
  /// In en, this message translates to:
  /// **'Select Design'**
  String get selectMode;

  /// No description provided for @useLineIcons.
  ///
  /// In en, this message translates to:
  /// **'Use custom line icons where available'**
  String get useLineIcons;

  /// No description provided for @selectMapType.
  ///
  /// In en, this message translates to:
  /// **'What Map overlay should be used?'**
  String get selectMapType;

  /// No description provided for @selectMapStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get selectMapStandard;

  /// No description provided for @selectMapSignals.
  ///
  /// In en, this message translates to:
  /// **'Signals'**
  String get selectMapSignals;

  /// No description provided for @selectMapMaxSpeed.
  ///
  /// In en, this message translates to:
  /// **'Max speeds'**
  String get selectMapMaxSpeed;

  /// No description provided for @userMuted.
  ///
  /// In en, this message translates to:
  /// **'Sorry, you can\'t view this profile. This is because you muted @{username}. If you want, you can unmute them.'**
  String userMuted(String username);

  /// No description provided for @overrideOnTimeTap.
  ///
  /// In en, this message translates to:
  /// **'Time can be directly be overwritten by timestamp'**
  String get overrideOnTimeTap;

  /// No description provided for @overrideOnTimeTapExplain.
  ///
  /// In en, this message translates to:
  /// **'You can override departure/arrival times directly by tapping the time stamp.'**
  String get overrideOnTimeTapExplain;

  /// No description provided for @delaySystemTimeOverride.
  ///
  /// In en, this message translates to:
  /// **'Prefill Delay'**
  String get delaySystemTimeOverride;

  /// No description provided for @delaySystemTimeOverrideExplain.
  ///
  /// In en, this message translates to:
  /// **'The time that needs to pass, that the prefilled time when overriding isn\'t system time, but planned time instead. Leave empty to always use system time. Tap to change.'**
  String get delaySystemTimeOverrideExplain;

  /// No description provided for @delaySystemTimeOverrideTextField.
  ///
  /// In en, this message translates to:
  /// **'Enter a time in minutes. Empty to disable'**
  String get delaySystemTimeOverrideTextField;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Confirm deletion?'**
  String get confirmDelete;

  /// No description provided for @confirmDeleteExplain.
  ///
  /// In en, this message translates to:
  /// **'If enabled, you are prompted to confirm the deletion.'**
  String get confirmDeleteExplain;

  /// No description provided for @hideManualOnTimeOverride.
  ///
  /// In en, this message translates to:
  /// **'Hide redundant overrides'**
  String get hideManualOnTimeOverride;

  /// No description provided for @hideManualOnTimeOverrideExplain.
  ///
  /// In en, this message translates to:
  /// **'If the manual override is equal to the planned time, it will be displayed as if no override has happened.'**
  String get hideManualOnTimeOverrideExplain;

  /// No description provided for @activateNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable push notifications?'**
  String get activateNotifications;

  /// No description provided for @notificationChannelLikes.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get notificationChannelLikes;

  /// No description provided for @notificationChannelCheckIns.
  ///
  /// In en, this message translates to:
  /// **'Checked in by other user'**
  String get notificationChannelCheckIns;

  /// No description provided for @notificationChannelTravelTogether.
  ///
  /// In en, this message translates to:
  /// **'User shares your connection'**
  String get notificationChannelTravelTogether;

  /// No description provided for @notificationChannelAccount.
  ///
  /// In en, this message translates to:
  /// **'Account related'**
  String get notificationChannelAccount;

  /// No description provided for @notificationChannelMisc.
  ///
  /// In en, this message translates to:
  /// **'Miscellaneous'**
  String get notificationChannelMisc;

  /// No description provided for @notificationPreferences.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationPreferences;

  /// No description provided for @openNotificationSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'What notifications to receive'**
  String get openNotificationSettingsTitle;

  /// No description provided for @openNotificationSettingsSub.
  ///
  /// In en, this message translates to:
  /// **'Toggle the notifications channels you want active in the system settings'**
  String get openNotificationSettingsSub;

  /// No description provided for @bahnExpert.
  ///
  /// In en, this message translates to:
  /// **'Open in bahn.expert'**
  String get bahnExpert;

  /// No description provided for @defaultTextPreferenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Default Text'**
  String get defaultTextPreferenceTitle;

  /// No description provided for @defaultTextPreferenceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can choose a text that should be inserted by default when checking in. Tap to change.'**
  String get defaultTextPreferenceSubtitle;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Oh No! :('**
  String get errorTitle;

  /// No description provided for @errorText.
  ///
  /// In en, this message translates to:
  /// **'Snap! While trying to do this: **{errorType}**, this error occurred: **{errorMsg}**.'**
  String errorText(String errorType, String errorMsg);

  /// No description provided for @errorDetail.
  ///
  /// In en, this message translates to:
  /// **'Tap here to see the exact error returned'**
  String get errorDetail;

  /// No description provided for @errorTroubleshoot.
  ///
  /// In en, this message translates to:
  /// **'You may try any of these steps to resolve this problem:'**
  String get errorTroubleshoot;

  /// No description provided for @errorTypeLogin.
  ///
  /// In en, this message translates to:
  /// **'Logging you in'**
  String get errorTypeLogin;

  /// No description provided for @errorTypeHttp.
  ///
  /// In en, this message translates to:
  /// **'HTTP Request'**
  String get errorTypeHttp;

  /// No description provided for @errorTypeLoginTroubleshoot.
  ///
  /// In en, this message translates to:
  /// **'1. Check if you have internet access\n2. Check if the OAuth2 Token hasn\'t expired\n3. Clear data & login again'**
  String get errorTypeLoginTroubleshoot;

  /// No description provided for @errorTroubleshootSuffix.
  ///
  /// In en, this message translates to:
  /// **'If this error persists, do not hesitate to open an issue on GitHub'**
  String get errorTroubleshootSuffix;

  /// No description provided for @errorTypeUnknown.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get errorTypeUnknown;

  /// No description provided for @errorTroubleshootButtonRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart App'**
  String get errorTroubleshootButtonRestart;

  /// No description provided for @errorTroubleshootButtonLogout.
  ///
  /// In en, this message translates to:
  /// **'Logout & Reset App'**
  String get errorTroubleshootButtonLogout;

  /// No description provided for @errorTroubleshootButtonGithub.
  ///
  /// In en, this message translates to:
  /// **'Open GitHub'**
  String get errorTroubleshootButtonGithub;

  /// No description provided for @refreshTokenTitle.
  ///
  /// In en, this message translates to:
  /// **'Refresh Token'**
  String get refreshTokenTitle;

  /// No description provided for @refreshTokenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The current token will expire on: {date}. Tap here to renew.'**
  String refreshTokenSubtitle(String date);

  /// No description provided for @requestTimeoutMessage.
  ///
  /// In en, this message translates to:
  /// **'The server took too long to respond. Therefore, the request has been cancelled.'**
  String get requestTimeoutMessage;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noNotificationsAvailable.
  ///
  /// In en, this message translates to:
  /// **'You currently don\'t have any notifications'**
  String get noNotificationsAvailable;

  /// No description provided for @authTokenAboutToExpire.
  ///
  /// In en, this message translates to:
  /// **'Your auth token is expiring in less than 31 days. Please renew now!'**
  String get authTokenAboutToExpire;

  /// No description provided for @renew.
  ///
  /// In en, this message translates to:
  /// **'Renew'**
  String get renew;

  /// No description provided for @openExternal.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openExternal;

  /// No description provided for @experimentalPrefrences.
  ///
  /// In en, this message translates to:
  /// **'Experimental'**
  String get experimentalPrefrences;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get stats;

  /// No description provided for @statisticsExperimentalNote.
  ///
  /// In en, this message translates to:
  /// **'The statistics option is not done yet and might be unstable.'**
  String get statisticsExperimentalNote;

  /// No description provided for @volumeBtnCtrl.
  ///
  /// In en, this message translates to:
  /// **'Volume button control'**
  String get volumeBtnCtrl;

  /// No description provided for @volumeBtnCtrlIndicator.
  ///
  /// In en, this message translates to:
  /// **'Volume button control indicator'**
  String get volumeBtnCtrlIndicator;

  /// No description provided for @volumeBtnCtrlIndicatorNote.
  ///
  /// In en, this message translates to:
  /// **'If activated, an indicator will be displayed on screen to help you differentiate what counts as click and what as held. You may press it to get help on what does what.'**
  String get volumeBtnCtrlIndicatorNote;

  /// No description provided for @volumeBtnCtrlNote.
  ///
  /// In en, this message translates to:
  /// **'Use basic features using your volume buttons. I.e. when using gloves'**
  String get volumeBtnCtrlNote;

  /// No description provided for @reloginRequired.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t used Träwelcross for 30 days or longer (most probable. The saved tokens might also have become invalid through other means i.e. by revoking them in the account settings). Since the duration of the authentication tokens are limited, you now need to log in again. To prevent that happening in the future, make sure to open Träwelcross at least once every 30 days.'**
  String get reloginRequired;

  /// No description provided for @fontFamilyChooser.
  ///
  /// In en, this message translates to:
  /// **'Which font to use?'**
  String get fontFamilyChooser;

  /// No description provided for @systemFont.
  ///
  /// In en, this message translates to:
  /// **'System/Default'**
  String get systemFont;

  /// No description provided for @systemFontDesc.
  ///
  /// In en, this message translates to:
  /// **'The font your System uses if available, else Flutter Default (Roboto)'**
  String get systemFontDesc;

  /// No description provided for @outfitFontDesc.
  ///
  /// In en, this message translates to:
  /// **'The default Träwelcross app font'**
  String get outfitFontDesc;

  /// No description provided for @nunitoFontDesc.
  ///
  /// In en, this message translates to:
  /// **'Rounded letters ✨'**
  String get nunitoFontDesc;

  /// No description provided for @iomFontDesc.
  ///
  /// In en, this message translates to:
  /// **'Monospace'**
  String get iomFontDesc;

  /// No description provided for @rubikFontDesc.
  ///
  /// In en, this message translates to:
  /// **'Modern font'**
  String get rubikFontDesc;

  /// No description provided for @suseFontDesc.
  ///
  /// In en, this message translates to:
  /// **'A healthy mix of Sans Serif and Monospace, used for the titles and the Träwelcross icon'**
  String get suseFontDesc;

  /// No description provided for @linefontFontDesc.
  ///
  /// In en, this message translates to:
  /// **'It\'s like the doctor gave you a prescription'**
  String get linefontFontDesc;

  /// No description provided for @showAltDepStation.
  ///
  /// In en, this message translates to:
  /// **'Show connections from other stops in proximity to the selected one'**
  String get showAltDepStation;

  /// No description provided for @openDysFontDesc.
  ///
  /// In en, this message translates to:
  /// **'Aims to help with symptoms of dyslexia'**
  String get openDysFontDesc;

  /// No description provided for @enableOpenDysAtLogin.
  ///
  /// In en, this message translates to:
  /// **'Enable a more dyslexia-friendly font'**
  String get enableOpenDysAtLogin;

  /// No description provided for @mapPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Rides on {date}'**
  String mapPageTitle(String date);

  /// No description provided for @dateSpan.
  ///
  /// In en, this message translates to:
  /// **'{date1} to {date2}'**
  String dateSpan(String date1, String date2);

  /// No description provided for @waitForStatsMsgGeneric.
  ///
  /// In en, this message translates to:
  /// **'Stats are being loaded...'**
  String get waitForStatsMsgGeneric;

  /// No description provided for @alwaysUsePride.
  ///
  /// In en, this message translates to:
  /// **'Always use pride-themed accents'**
  String get alwaysUsePride;

  /// No description provided for @alwaysUsePrideSub.
  ///
  /// In en, this message translates to:
  /// **'Because queer people don\'t disappear at the end of June'**
  String get alwaysUsePrideSub;

  /// No description provided for @checkinConflictTitle.
  ///
  /// In en, this message translates to:
  /// **'Check-In Conflict'**
  String get checkinConflictTitle;

  /// No description provided for @checkinConflictBody.
  ///
  /// In en, this message translates to:
  /// **'Sorry, but while trying to check you in, a conflict occurred. It\'s highly likely that you already checked into this or another connection. The first conflicting status is a ride with {lineName} (ID: {statusID}). Would you like to force a Check-In? (This won\'t give you any points, but will contribute to your statistics anyway.)'**
  String checkinConflictBody(String lineName, String statusID);

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @arrivalIn.
  ///
  /// In en, this message translates to:
  /// **'Arrival in {h} h and {min} min'**
  String arrivalIn(String h, String min);

  /// No description provided for @showActiveRideCard.
  ///
  /// In en, this message translates to:
  /// **'Pin active ride'**
  String get showActiveRideCard;

  /// No description provided for @showActiveRideCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Pin your active ride to the navigation bar'**
  String get showActiveRideCardDesc;

  /// No description provided for @multiAccount.
  ///
  /// In en, this message translates to:
  /// **'Multiple Accounts'**
  String get multiAccount;

  /// No description provided for @multiAccountNotice.
  ///
  /// In en, this message translates to:
  /// **'You can add more accounts through a long tap on your profile picture in the profile tab. Expect bugs and hiccups.'**
  String get multiAccountNotice;

  /// No description provided for @noStopoversFound.
  ///
  /// In en, this message translates to:
  /// **'Sorry, but when requesting the stops of this trip, none were found'**
  String get noStopoversFound;

  /// No description provided for @continuationTrip.
  ///
  /// In en, this message translates to:
  /// **'From here on: continues as {lineName} to {destination}'**
  String continuationTrip(String lineName, String destination);

  /// No description provided for @serviceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sorry, but when trying to contact your selected Check-In provider, it returned a 503. This most likely means, that maintenance is being done, and it should be back in a few minutes.'**
  String get serviceUnavailable;

  /// No description provided for @checkOnTheWeb.
  ///
  /// In en, this message translates to:
  /// **'Check on the Web'**
  String get checkOnTheWeb;

  /// No description provided for @secondCheckInSuccess.
  ///
  /// In en, this message translates to:
  /// **'This check-in was done in two or more parts, all were successful. Please note that you may not have received full points for your check-ins, depending on when each journey starts.'**
  String get secondCheckInSuccess;

  /// No description provided for @secondCheckInFailure.
  ///
  /// In en, this message translates to:
  /// **'This check-in was supposed to be done in two or more parts, however the at least one check-in failed. Please check-in the missing part(s) of your journey manually.'**
  String get secondCheckInFailure;

  /// No description provided for @replaceWithDefaultText.
  ///
  /// In en, this message translates to:
  /// **'Replace with Default'**
  String get replaceWithDefaultText;

  /// No description provided for @systemTimeDeviationPreferenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Departure time deviation'**
  String get systemTimeDeviationPreferenceTitle;

  /// No description provided for @systemTimeDeviationPreferenceExplanation.
  ///
  /// In en, this message translates to:
  /// **'The time to add/subtract from the system time when opening the departures for a station'**
  String get systemTimeDeviationPreferenceExplanation;

  /// No description provided for @mathAddFirstPerson.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get mathAddFirstPerson;

  /// No description provided for @mathSubtractFirstPerson.
  ///
  /// In en, this message translates to:
  /// **'Subtract'**
  String get mathSubtractFirstPerson;

  /// No description provided for @systemTimeDeviationExample.
  ///
  /// In en, this message translates to:
  /// **'Instead of the departures for {orgTime}, the departures for {modTime} will be shown'**
  String systemTimeDeviationExample(String orgTime, String modTime);

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @usernameCopied.
  ///
  /// In en, this message translates to:
  /// **'Username copied to clipboard!'**
  String get usernameCopied;

  /// No description provided for @followedByNote.
  ///
  /// In en, this message translates to:
  /// **'{displayName} follows you'**
  String followedByNote(String displayName);

  /// No description provided for @routeColorColorSchemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Use route color as color accent'**
  String get routeColorColorSchemeTitle;

  /// No description provided for @routeColorColorSchemeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'If a route color is available, display the card with that color accent'**
  String get routeColorColorSchemeSubtitle;

  /// No description provided for @manualTripCreationTile.
  ///
  /// In en, this message translates to:
  /// **'Manually create trip'**
  String get manualTripCreationTile;

  /// No description provided for @manualTripCreationDialogContent.
  ///
  /// In en, this message translates to:
  /// **'Your about to create your trip manually. That means that you have to enter some additional information besides the usual stop selection. Please note that you won\'t receive any point at all for check-ins into manually created trips!'**
  String get manualTripCreationDialogContent;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it!'**
  String get gotIt;

  /// No description provided for @gotItDontShow.
  ///
  /// In en, this message translates to:
  /// **'Got it, don\'t show again!'**
  String get gotItDontShow;

  /// No description provided for @manualTripOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Trips'**
  String get manualTripOverviewTitle;

  /// No description provided for @manualTripNewTrip.
  ///
  /// In en, this message translates to:
  /// **'Create new trip'**
  String get manualTripNewTrip;

  /// No description provided for @manualTripTaxiHint.
  ///
  /// In en, this message translates to:
  /// **'You\'ve selected taxi as mode of transportation. Please note, that according to the rule of traewelling.de, this is only allowed if it\'s due to passenger rides, deadheading or an on-call cab. So for example, you can add a ride that happened due to a cancelled train, but not your cab to the airport. (You should take public transport for that anyway 🤨)'**
  String get manualTripTaxiHint;

  /// No description provided for @taxi.
  ///
  /// In en, this message translates to:
  /// **'Taxi'**
  String get taxi;

  /// No description provided for @plane.
  ///
  /// In en, this message translates to:
  /// **'Plane'**
  String get plane;

  /// No description provided for @freightTrain.
  ///
  /// In en, this message translates to:
  /// **'Freight train'**
  String get freightTrain;

  /// No description provided for @trainDetails.
  ///
  /// In en, this message translates to:
  /// **'Vehicle details'**
  String get trainDetails;

  /// No description provided for @lineNumber.
  ///
  /// In en, this message translates to:
  /// **'Line number (i.e. S4, IC 2545)'**
  String get lineNumber;

  /// No description provided for @journeyNumber.
  ///
  /// In en, this message translates to:
  /// **'Journey number (i.e. 34442)'**
  String get journeyNumber;

  /// No description provided for @operator.
  ///
  /// In en, this message translates to:
  /// **'Operator'**
  String get operator;

  /// No description provided for @routeDetails.
  ///
  /// In en, this message translates to:
  /// **'Route details'**
  String get routeDetails;

  /// No description provided for @addStopover.
  ///
  /// In en, this message translates to:
  /// **'Add stopover'**
  String get addStopover;

  /// No description provided for @removeStopover.
  ///
  /// In en, this message translates to:
  /// **'Remove stopover'**
  String get removeStopover;

  /// No description provided for @editStopover.
  ///
  /// In en, this message translates to:
  /// **'Edit stopover'**
  String get editStopover;

  /// No description provided for @manualTripOriginStop.
  ///
  /// In en, this message translates to:
  /// **'Origin station'**
  String get manualTripOriginStop;

  /// No description provided for @manualTripDestinationStop.
  ///
  /// In en, this message translates to:
  /// **'Destination stop'**
  String get manualTripDestinationStop;

  /// No description provided for @searchStopover.
  ///
  /// In en, this message translates to:
  /// **'Search stop'**
  String get searchStopover;

  /// No description provided for @manualTripArrival.
  ///
  /// In en, this message translates to:
  /// **'Arrival (optional)'**
  String get manualTripArrival;

  /// No description provided for @manualTripDeparture.
  ///
  /// In en, this message translates to:
  /// **'Departure'**
  String get manualTripDeparture;

  /// No description provided for @manualTripCreateTrip.
  ///
  /// In en, this message translates to:
  /// **'Create Trip'**
  String get manualTripCreateTrip;

  /// No description provided for @noStationsFound.
  ///
  /// In en, this message translates to:
  /// **'Sorry, no stopovers could be found for this ride. You can either try to reopen the departure board and selecting this ride again, or try and use the official Träwelling page.'**
  String get noStationsFound;

  /// No description provided for @returnToDashboard.
  ///
  /// In en, this message translates to:
  /// **'Return to dashboard'**
  String get returnToDashboard;

  /// No description provided for @openTraewelling.
  ///
  /// In en, this message translates to:
  /// **'Open Träwelling'**
  String get openTraewelling;

  /// No description provided for @notifyInfo.
  ///
  /// In en, this message translates to:
  /// **'Have had troubles with push notifications recently? Please try to disable them and then enable them again. This hint will appear {counter} more times'**
  String notifyInfo(int counter);

  /// No description provided for @ticketListViewTitle.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get ticketListViewTitle;

  /// No description provided for @ticketListViewNoTickets.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t added any tickets yet'**
  String get ticketListViewNoTickets;

  /// No description provided for @ticketListViewAddTicket.
  ///
  /// In en, this message translates to:
  /// **'Add Ticket'**
  String get ticketListViewAddTicket;

  /// No description provided for @ticketAddTicketDataFieldset.
  ///
  /// In en, this message translates to:
  /// **'Ticket data'**
  String get ticketAddTicketDataFieldset;

  /// No description provided for @ticketAddTicketDataManual.
  ///
  /// In en, this message translates to:
  /// **'or do it manually'**
  String get ticketAddTicketDataManual;

  /// No description provided for @ticketAddTicketDataFromImage.
  ///
  /// In en, this message translates to:
  /// **'Read from image'**
  String get ticketAddTicketDataFromImage;

  /// No description provided for @ticketAddTicketDataFromCamera.
  ///
  /// In en, this message translates to:
  /// **'Read from camera'**
  String get ticketAddTicketDataFromCamera;

  /// No description provided for @ticketAddTicketDataOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get ticketAddTicketDataOr;

  /// No description provided for @ticketAddTicketDataSuccess.
  ///
  /// In en, this message translates to:
  /// **'Ticket data is set'**
  String get ticketAddTicketDataSuccess;

  /// No description provided for @ticketAddTicketDataReset.
  ///
  /// In en, this message translates to:
  /// **'Reset ticket data'**
  String get ticketAddTicketDataReset;

  /// No description provided for @ticketAddTicketDataManuallyHint.
  ///
  /// In en, this message translates to:
  /// **'Ticket data is not validated if the provided data can actually be encoded into the selected code type until displaying. Also, since tickets often contain binary data, manually pasting it here might not work.'**
  String get ticketAddTicketDataManuallyHint;

  /// No description provided for @ticketAddTicketDataData.
  ///
  /// In en, this message translates to:
  /// **'Ticket data'**
  String get ticketAddTicketDataData;

  /// No description provided for @ticketAddOptionalDataFieldset.
  ///
  /// In en, this message translates to:
  /// **'Optional data'**
  String get ticketAddOptionalDataFieldset;

  /// No description provided for @ticketAddOptionalDataValidBegin.
  ///
  /// In en, this message translates to:
  /// **'Validity start'**
  String get ticketAddOptionalDataValidBegin;

  /// No description provided for @ticketAddOptionalDataValidEnd.
  ///
  /// In en, this message translates to:
  /// **'Validity end'**
  String get ticketAddOptionalDataValidEnd;

  /// No description provided for @ticketAddOptionalDataAdditionalNotes.
  ///
  /// In en, this message translates to:
  /// **'Additional Notes'**
  String get ticketAddOptionalDataAdditionalNotes;

  /// No description provided for @ticketAddOptionalDataName.
  ///
  /// In en, this message translates to:
  /// **'Ticket name'**
  String get ticketAddOptionalDataName;

  /// No description provided for @ticketAddTicketDataCameraFail.
  ///
  /// In en, this message translates to:
  /// **'Having troubles with using the camera? A screenshot from your ticket app usually works best!'**
  String get ticketAddTicketDataCameraFail;

  /// No description provided for @ticketListViewGenericTicketName.
  ///
  /// In en, this message translates to:
  /// **'Ticket #{count}'**
  String ticketListViewGenericTicketName(int count);

  /// No description provided for @ticketAddTicketOnDeviceInfo.
  ///
  /// In en, this message translates to:
  /// **'Tickets never leave your device'**
  String get ticketAddTicketOnDeviceInfo;

  /// No description provided for @ticketViewDisclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer'**
  String get ticketViewDisclaimerTitle;

  /// No description provided for @ticketViewDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is only a recreation of your actual ticket. Train staff may ask for the actual, official ticket. Use/Present at your own risk!'**
  String get ticketViewDisclaimer;

  /// No description provided for @ticketViewAdditionalDetails.
  ///
  /// In en, this message translates to:
  /// **'Additional Details'**
  String get ticketViewAdditionalDetails;

  /// No description provided for @hideTicketButton.
  ///
  /// In en, this message translates to:
  /// **'Hide ticket button'**
  String get hideTicketButton;

  /// No description provided for @alternativePolylineFetcherPreference.
  ///
  /// In en, this message translates to:
  /// **'Use alternative polyline fetcher'**
  String get alternativePolylineFetcherPreference;

  /// No description provided for @alternativePolylineFetcherPreferenceHint.
  ///
  /// In en, this message translates to:
  /// **'Use an alternative way to fetch polylines in the statistics tab. Uses more API calls and takes longer, but *might* be more accurate. Only polylines in the statistics tab are affected by this.'**
  String get alternativePolylineFetcherPreferenceHint;

  /// No description provided for @connectionOrStationCancelled.
  ///
  /// In en, this message translates to:
  /// **'The connection or stop you have selected has been marked as cancelled by the data provider. You\'re still able to check in. Check the official data provider for more information.'**
  String get connectionOrStationCancelled;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @ignoreAndProceed.
  ///
  /// In en, this message translates to:
  /// **'Ignore and proceed'**
  String get ignoreAndProceed;

  /// No description provided for @stopCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get stopCancelled;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @filterTravelTypes.
  ///
  /// In en, this message translates to:
  /// **'Means of transport'**
  String get filterTravelTypes;

  /// No description provided for @filterTravelTypesHighSpeed.
  ///
  /// In en, this message translates to:
  /// **'High speed trains'**
  String get filterTravelTypesHighSpeed;

  /// No description provided for @filterTravelTypesIC.
  ///
  /// In en, this message translates to:
  /// **'Intercity- and Eurocity trains'**
  String get filterTravelTypesIC;

  /// No description provided for @filterTravelTypesIR.
  ///
  /// In en, this message translates to:
  /// **'Interregional- and express trains'**
  String get filterTravelTypesIR;

  /// No description provided for @filterTravelTypesRegional.
  ///
  /// In en, this message translates to:
  /// **'Regional trains'**
  String get filterTravelTypesRegional;

  /// No description provided for @filterTravelTypesSuburban.
  ///
  /// In en, this message translates to:
  /// **'Suburban trains'**
  String get filterTravelTypesSuburban;

  /// No description provided for @filterTravelTypesSubway.
  ///
  /// In en, this message translates to:
  /// **'Subway/Metro'**
  String get filterTravelTypesSubway;

  /// No description provided for @filterTravelTypesTram.
  ///
  /// In en, this message translates to:
  /// **'Tram'**
  String get filterTravelTypesTram;

  /// No description provided for @filterTravelTypesBus.
  ///
  /// In en, this message translates to:
  /// **'Bus'**
  String get filterTravelTypesBus;

  /// No description provided for @filterTravelTypesFerry.
  ///
  /// In en, this message translates to:
  /// **'Ferry'**
  String get filterTravelTypesFerry;

  /// No description provided for @filterTravelTypesPlane.
  ///
  /// In en, this message translates to:
  /// **'Plane'**
  String get filterTravelTypesPlane;

  /// No description provided for @filterTravelTypesTaxi.
  ///
  /// In en, this message translates to:
  /// **'Taxi'**
  String get filterTravelTypesTaxi;

  /// No description provided for @filterTravelTypesFreightTrain.
  ///
  /// In en, this message translates to:
  /// **'Freight train'**
  String get filterTravelTypesFreightTrain;

  /// No description provided for @filterTravelPurpose.
  ///
  /// In en, this message translates to:
  /// **'Reason of travel'**
  String get filterTravelPurpose;

  /// No description provided for @filterApproxRoutes.
  ///
  /// In en, this message translates to:
  /// **'Include approximated routes'**
  String get filterApproxRoutes;

  /// No description provided for @filterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply filters'**
  String get filterApply;

  /// No description provided for @statLoadFail.
  ///
  /// In en, this message translates to:
  /// **'Sorry, but these stats failed to load ({error})'**
  String statLoadFail(String error);

  /// No description provided for @statsStatOverviewOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get statsStatOverviewOverviewTitle;

  /// No description provided for @statsStatOverviewOverview.
  ///
  /// In en, this message translates to:
  /// **'From {startDate} to {endDate} you...'**
  String statsStatOverviewOverview(DateTime startDate, DateTime endDate);

  /// No description provided for @statsStatOverviewOverviewTotalCheckins.
  ///
  /// In en, this message translates to:
  /// **'...checked in {count} times'**
  String statsStatOverviewOverviewTotalCheckins(num count);

  /// No description provided for @statsStatOverviewOverviewActiveDays.
  ///
  /// In en, this message translates to:
  /// **'...were active on {count} day(s)'**
  String statsStatOverviewOverviewActiveDays(num count);

  /// No description provided for @statsStatOverviewOverviewTotalDistance.
  ///
  /// In en, this message translates to:
  /// **'...traveled {count} km'**
  String statsStatOverviewOverviewTotalDistance(num count);

  /// No description provided for @statsStatOverviewOverviewMeanDistance.
  ///
  /// In en, this message translates to:
  /// **'...traveled {count} km/journey on average'**
  String statsStatOverviewOverviewMeanDistance(num count);

  /// No description provided for @statsStatOverviewLongestDistance.
  ///
  /// In en, this message translates to:
  /// **'This was the longest Check-In (by distance)'**
  String get statsStatOverviewLongestDistance;

  /// No description provided for @statsStatOverviewShortestDistance.
  ///
  /// In en, this message translates to:
  /// **'This was the shortest Check-In (by distance)'**
  String get statsStatOverviewShortestDistance;

  /// No description provided for @statsStatOverviewLongestTime.
  ///
  /// In en, this message translates to:
  /// **'This was the longest Check-In (by time)'**
  String get statsStatOverviewLongestTime;

  /// No description provided for @statsStatOverviewShortestTime.
  ///
  /// In en, this message translates to:
  /// **'This was the shortest Check-In (by time)'**
  String get statsStatOverviewShortestTime;

  /// No description provided for @statsStatOverviewStatusNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Sorry, but you didn\'t do any journeys in this timeframe. Therefore, no status can be displayed.'**
  String get statsStatOverviewStatusNotAvailable;

  /// No description provided for @statsStatFavoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get statsStatFavoritesTitle;

  /// No description provided for @statsStatFavoritesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your most used stops, routes and lines'**
  String get statsStatFavoritesSubtitle;

  /// No description provided for @statsStatFavortiesStops.
  ///
  /// In en, this message translates to:
  /// **'Favorite stops'**
  String get statsStatFavortiesStops;

  /// No description provided for @statsStatFavortiesLines.
  ///
  /// In en, this message translates to:
  /// **'Favorite lines'**
  String get statsStatFavortiesLines;

  /// No description provided for @statsStatFavortiesRoutes.
  ///
  /// In en, this message translates to:
  /// **'Favorite routes'**
  String get statsStatFavortiesRoutes;

  /// No description provided for @statsStatFavoritesNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Sorry, but you didn\'t do any journeys in this timeframe. Therefore, no favorites can be displayed'**
  String get statsStatFavoritesNotAvailable;

  /// No description provided for @statsStatHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'All-Time Statistics'**
  String get statsStatHistoryTitle;

  /// No description provided for @checkInCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Check-Ins'**
  String checkInCount(num count);

  /// No description provided for @monthYear.
  ///
  /// In en, this message translates to:
  /// **'{monthYear}'**
  String monthYear(DateTime monthYear);

  /// No description provided for @appInfo.
  ///
  /// In en, this message translates to:
  /// **'Using {appName} at {appUrl} running version {version}'**
  String appInfo(String appName, String appUrl, String version);

  /// No description provided for @likeOwnPostAllowed.
  ///
  /// In en, this message translates to:
  /// **'Show the like button on your own rides'**
  String get likeOwnPostAllowed;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @lang_en.
  ///
  /// In en, this message translates to:
  /// **'English - English'**
  String get lang_en;

  /// No description provided for @lang_de.
  ///
  /// In en, this message translates to:
  /// **'Deutsch - German'**
  String get lang_de;

  /// No description provided for @lang_sys.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get lang_sys;

  /// No description provided for @loggerSettings.
  ///
  /// In en, this message translates to:
  /// **'Logging'**
  String get loggerSettings;

  /// No description provided for @loggerSettingsRestart.
  ///
  /// In en, this message translates to:
  /// **'Note that changes here will only become active after a restart of the app. The app restarts when leaving this page.'**
  String get loggerSettingsRestart;

  /// No description provided for @loggerActivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable logging'**
  String get loggerActivateTitle;

  /// No description provided for @loggerActivateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable logging to make debugging easier.'**
  String get loggerActivateSubtitle;

  /// No description provided for @loggerActivateAlertContent.
  ///
  /// In en, this message translates to:
  /// **'Caution: You\'re about to enable logging. Every request that is made and (possibly) it\'s response will now be written to a file. Due to the nature of using a Check-In Service, this will likely save sensitive data to these logs. The logs are not redacted. Be careful when sharing and be mindful of your privacy, and especially the privacy of others.\nNote: unless explicitly turned on, the response of successful requests will NOT be logged.'**
  String get loggerActivateAlertContent;

  /// No description provided for @loggingActive.
  ///
  /// In en, this message translates to:
  /// **'Logging active. Check settings to configure and disable.'**
  String get loggingActive;

  /// No description provided for @loggerAlsoSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Also log the response of successful requests'**
  String get loggerAlsoSuccessTitle;

  /// No description provided for @loggerAlsoSuccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The responses will NOT be redacted'**
  String get loggerAlsoSuccessSubtitle;

  /// No description provided for @loggerAlsoSuccessAlertContent.
  ///
  /// In en, this message translates to:
  /// **'You\'re about to turn on the logging of responses of successful requests. Due to the nature of using a Check-In service, sharing this log unredacted can negatively affect your privacy. It can also negatively affect the privacy of others, i.e. when accessing a hidden status that isn\'t yours. Still proceed?'**
  String get loggerAlsoSuccessAlertContent;

  /// No description provided for @loggerAlsoBodyTitle.
  ///
  /// In en, this message translates to:
  /// **'Also log request body'**
  String get loggerAlsoBodyTitle;

  /// No description provided for @loggerAlsoBodySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log what exactly is being sent to the server'**
  String get loggerAlsoBodySubtitle;

  /// No description provided for @loggerAlsoBodyAlertContent.
  ///
  /// In en, this message translates to:
  /// **'You\'re about to add to the logs what is sent to the server (besides the URL). Note that while this isn\'t affecting the privacy of others that much, when you enable this, refresh and access tokens will be logged (among other things). These tokens might give other people access to your account. Be very careful.'**
  String get loggerAlsoBodyAlertContent;

  /// No description provided for @loggerDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Always be careful before sharing these logs. They likely contain sensitive data.'**
  String get loggerDisclaimer;

  /// No description provided for @customizePride.
  ///
  /// In en, this message translates to:
  /// **'Adjust which flags to display'**
  String get customizePride;

  /// No description provided for @customizePrideDialogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'If none are selected, no preference is taken into account.'**
  String get customizePrideDialogSubtitle;

  /// No description provided for @rainbowFlag.
  ///
  /// In en, this message translates to:
  /// **'Rainbow'**
  String get rainbowFlag;

  /// No description provided for @transFlag.
  ///
  /// In en, this message translates to:
  /// **'Transgender'**
  String get transFlag;

  /// No description provided for @interFlag.
  ///
  /// In en, this message translates to:
  /// **'Intersex'**
  String get interFlag;

  /// No description provided for @lesbianFlag.
  ///
  /// In en, this message translates to:
  /// **'Gay WLW'**
  String get lesbianFlag;

  /// No description provided for @gayFlag.
  ///
  /// In en, this message translates to:
  /// **'Gay MLM'**
  String get gayFlag;

  /// No description provided for @nbFlag.
  ///
  /// In en, this message translates to:
  /// **'Non-binary'**
  String get nbFlag;

  /// No description provided for @panFlag.
  ///
  /// In en, this message translates to:
  /// **'Pansexual'**
  String get panFlag;

  /// No description provided for @biFlag.
  ///
  /// In en, this message translates to:
  /// **'Bisexual'**
  String get biFlag;

  /// No description provided for @asexFlag.
  ///
  /// In en, this message translates to:
  /// **'Asexual'**
  String get asexFlag;

  /// No description provided for @aromFlag.
  ///
  /// In en, this message translates to:
  /// **'Aromantic'**
  String get aromFlag;

  /// No description provided for @customFlag.
  ///
  /// In en, this message translates to:
  /// **'Add own flag'**
  String get customFlag;

  /// No description provided for @customFlagAddColor.
  ///
  /// In en, this message translates to:
  /// **'Add color'**
  String get customFlagAddColor;

  /// No description provided for @customFlagTapToMod.
  ///
  /// In en, this message translates to:
  /// **'Tap to change'**
  String get customFlagTapToMod;

  /// No description provided for @customFlagTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom flag #{count}'**
  String customFlagTitle(int count);

  /// No description provided for @customFlagNote.
  ///
  /// In en, this message translates to:
  /// **'Custom flags are always active and cannot be hidden, only removed'**
  String get customFlagNote;

  /// No description provided for @updateLineIcons.
  ///
  /// In en, this message translates to:
  /// **'Update Line icons'**
  String get updateLineIcons;

  /// No description provided for @updatingLineIcons.
  ///
  /// In en, this message translates to:
  /// **'Line icons are being updated...'**
  String get updatingLineIcons;

  /// No description provided for @updatingLineIconsDone.
  ///
  /// In en, this message translates to:
  /// **'Line icons successfully updated'**
  String get updatingLineIconsDone;

  /// No description provided for @updateLineIconsLastUpdate.
  ///
  /// In en, this message translates to:
  /// **'Last updated: {date}'**
  String updateLineIconsLastUpdate(DateTime date);

  /// No description provided for @stationRadius.
  ///
  /// In en, this message translates to:
  /// **'Radius in meters around the station in which departures are searched'**
  String get stationRadius;

  /// No description provided for @darkerMode.
  ///
  /// In en, this message translates to:
  /// **'Enable darker mode'**
  String get darkerMode;

  /// No description provided for @updateNotify.
  ///
  /// In en, this message translates to:
  /// **'Träwelcross has been updated!'**
  String get updateNotify;

  /// No description provided for @jollyModeActive.
  ///
  /// In en, this message translates to:
  /// **'It\'s the season to be jolly. Configure in settings (including this message).'**
  String get jollyModeActive;

  /// No description provided for @jollyPreferences.
  ///
  /// In en, this message translates to:
  /// **'Jollyness'**
  String get jollyPreferences;

  /// No description provided for @jollyLevelQuestion.
  ///
  /// In en, this message translates to:
  /// **'How jolly are you feeling?'**
  String get jollyLevelQuestion;

  /// No description provided for @jollyLevelGrinch.
  ///
  /// In en, this message translates to:
  /// **'Not jolly at all :('**
  String get jollyLevelGrinch;

  /// No description provided for @jollyLevelGrinchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Will disable all snow'**
  String get jollyLevelGrinchSubtitle;

  /// No description provided for @jollyLevelRegular.
  ///
  /// In en, this message translates to:
  /// **'A regular amount of jollyness'**
  String get jollyLevelRegular;

  /// No description provided for @jollyLevelRegularSubtitle.
  ///
  /// In en, this message translates to:
  /// **'It snows in the title bar'**
  String get jollyLevelRegularSubtitle;

  /// No description provided for @jollyLevelExtreme.
  ///
  /// In en, this message translates to:
  /// **'Overly jolly'**
  String get jollyLevelExtreme;

  /// No description provided for @jollyLevelExtremeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Like regular, but it will also snow in the background.'**
  String get jollyLevelExtremeSubtitle;

  /// No description provided for @jollyHideStartup.
  ///
  /// In en, this message translates to:
  /// **'Hide startup message'**
  String get jollyHideStartup;

  /// No description provided for @rateTheApp.
  ///
  /// In en, this message translates to:
  /// **'Rate Träwelcross'**
  String get rateTheApp;

  /// No description provided for @shareDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Share your journey'**
  String get shareDialogTitle;

  /// No description provided for @shareDialogImageHint.
  ///
  /// In en, this message translates to:
  /// **'Even though the image may look small in this preview, it will have a regular viewing size when sharing'**
  String get shareDialogImageHint;

  /// No description provided for @shareDialogTextOnly.
  ///
  /// In en, this message translates to:
  /// **'Text only'**
  String get shareDialogTextOnly;

  /// No description provided for @shareDialogPicture.
  ///
  /// In en, this message translates to:
  /// **'Text and Image'**
  String get shareDialogPicture;

  /// No description provided for @sharePreference.
  ///
  /// In en, this message translates to:
  /// **'How should journeys be shared?'**
  String get sharePreference;

  /// No description provided for @sharePrefAsk.
  ///
  /// In en, this message translates to:
  /// **'Always ask'**
  String get sharePrefAsk;

  /// No description provided for @sharePrefImage.
  ///
  /// In en, this message translates to:
  /// **'Always as image'**
  String get sharePrefImage;

  /// No description provided for @sharePrefText.
  ///
  /// In en, this message translates to:
  /// **'Always as text'**
  String get sharePrefText;

  /// No description provided for @tapHintEasterEgg0.
  ///
  /// In en, this message translates to:
  /// **'Sorry, this ain\'t Arrakis and you\'re no Fremen. No sandworms to be found here!//Wrong settings to enable developer mode at!//Stop that! Some people want to sleep.//The saying is \"knock on wood\", not \"knock on version\".//Those who would give up essential Liberty, to purchase a little temporary Safety, deserve neither Liberty nor Safety.//Tired of tapping yet?//Your ad here!'**
  String get tapHintEasterEgg0;

  /// No description provided for @importRide.
  ///
  /// In en, this message translates to:
  /// **'Import ride'**
  String get importRide;

  /// No description provided for @importRideWhatsThis.
  ///
  /// In en, this message translates to:
  /// **'What\'s this?'**
  String get importRideWhatsThis;

  /// No description provided for @importRideExplain.
  ///
  /// In en, this message translates to:
  /// **'Here, you can import rides/travel itineraries created in external apps. Currenly supported apps are:\n- DB Navigator (Deutsche Bahn)\nYou can skip this page by sharing the Text containing a supported link with Träwelcross through the sharing dialog!'**
  String get importRideExplain;

  /// No description provided for @importRideExperimental.
  ///
  /// In en, this message translates to:
  /// **'This is, and most likely always will be, an experimental feature. Operators may change their APIs at will. While you should be fine, proceed at own risk!'**
  String get importRideExperimental;

  /// No description provided for @importRideTextFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Paste link/text containing link'**
  String get importRideTextFieldHint;

  /// No description provided for @importRideNoURLFound.
  ///
  /// In en, this message translates to:
  /// **'No URL was found in the pasted text. Please try only pasting the URL instead.'**
  String get importRideNoURLFound;

  /// No description provided for @importRideNotSupported.
  ///
  /// In en, this message translates to:
  /// **'The first found URL doesn\'t seem to be a URL that comes from a supported operator.'**
  String get importRideNotSupported;

  /// No description provided for @sorry.
  ///
  /// In en, this message translates to:
  /// **'Sorry!'**
  String get sorry;

  /// No description provided for @importRideWaiting.
  ///
  /// In en, this message translates to:
  /// **'Your journey data is being fetched and mapped to your check-in provider. Please wait...'**
  String get importRideWaiting;

  /// No description provided for @importRideFailure.
  ///
  /// In en, this message translates to:
  /// **'Sorry, Träwelcross failed to import this ride. This is because:'**
  String get importRideFailure;

  /// No description provided for @importRideFailureNoStationNameMatch.
  ///
  /// In en, this message translates to:
  /// **'At least once a name of a stop that was provided by the 3rd party app couldn\'t be mapped to a stop provided by your check-in provider.'**
  String get importRideFailureNoStationNameMatch;

  /// No description provided for @importRideFailureNoLineNameMatch.
  ///
  /// In en, this message translates to:
  /// **'At least once a line name provided by the 3rd party app couldn\'t be found at that time at a departure stop. This happens when a line has a significantly different name with the 3rd party compared to your check-in provider!'**
  String get importRideFailureNoLineNameMatch;

  /// No description provided for @importRideFailureUnexpectedResponse.
  ///
  /// In en, this message translates to:
  /// **'At least once did the operators\' API return an unexpected response or status code.'**
  String get importRideFailureUnexpectedResponse;

  /// No description provided for @importRideFailureNoLineWithStation.
  ///
  /// In en, this message translates to:
  /// **'At least one line on your journey doesn\'t stop at a stop it\'s supposed to stop at, according to the 3rd party app. This may happen when a line does extra stops that the check-in provider doesn\'t know of. It might also be because Träwelcross matched the wrong stops on accident.'**
  String get importRideFailureNoLineWithStation;

  /// No description provided for @importRideFailureListEmpty.
  ///
  /// In en, this message translates to:
  /// **'Sorry, the mapped journey is empty. This can happen when no leg of the journey could be imported. Therefore, you cannot import this ride.'**
  String get importRideFailureListEmpty;

  /// No description provided for @importRideSuccess.
  ///
  /// In en, this message translates to:
  /// **'Journey successfully imported. See below for what check-ins will be made. Note that because sometimes the station and line names deriviate between check-in provider and 3rd party operator, Träwelcross can only make an educated guess! Also: the shown indicator icons in the journey(s) are only there as an example. Your actual settings will be applied when checking in.'**
  String get importRideSuccess;

  /// No description provided for @importRideSemiSuccess.
  ///
  /// In en, this message translates to:
  /// **'Journey semi-successfully imported. See below for which check-ins can be made. Errors occured and some parts of your journey are very likely missing. Also: the shown indicator icons in the journey(s) are only there as an example. Your actual settings will be applied when checking in.'**
  String get importRideSemiSuccess;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
