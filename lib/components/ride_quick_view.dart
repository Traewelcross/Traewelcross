import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:traewelcross/app.dart';
import 'package:traewelcross/components/app_bar_title.dart';
import 'package:traewelcross/components/cancel_chip.dart';
import 'package:traewelcross/components/main_scaffold.dart';
import 'package:traewelcross/components/masto_emoji.dart';
import 'package:traewelcross/components/pride_gradient.dart';
import 'package:traewelcross/components/profile_picture.dart';
import 'package:traewelcross/components/ride_icon_tag.dart';
import 'package:traewelcross/components/status_tags.dart';
import 'package:traewelcross/components/time_progress.dart';
import 'package:traewelcross/config/config.dart';
import 'package:traewelcross/dialogs/share_dialog.dart';
import 'package:traewelcross/pages/detailed_ride_view.dart';
import 'package:traewelcross/pages/checkin/checkin.dart';
import 'package:traewelcross/l10n/app_localizations.dart';
import 'package:traewelcross/pages/profile_view.dart';
import 'package:traewelcross/pages/checkin/select_connection.dart';
import 'package:traewelcross/utils/api_providers/api_models.dart';
import 'package:traewelcross/utils/check_in_info.dart';
import 'package:traewelcross/utils/ride_icon_tag_info.dart';
import 'package:traewelcross/utils/shared.dart';
import 'package:intl/intl.dart';
import 'package:traewelcross/utils/api_service.dart';
import 'package:traewelcross/utils/api_providers/status_api_provider.dart';
import 'dart:async';

import 'package:traewelcross/utils/time_span.dart';
import 'package:traewelcross/utils/volume_buttons.dart';

class RideQuickView extends StatefulWidget {
  const RideQuickView({
    super.key,
    required this.rideData,
    required this.authUserId,
    this.detailedView,
    this.likeCallback,
    this.onDelete,
    this.onUpdate,
    this.isScreenshot = false,
  });
  final Status rideData;
  final int authUserId;
  final bool? detailedView;
  final Function()? likeCallback;
  final Function()? onDelete;
  final ValueChanged<Status>? onUpdate;
  final bool isScreenshot;
  @override
  State<RideQuickView> createState() => _RideQuickViewState();
}

class _RideQuickViewState extends State<RideQuickView> {
  late Status _rideData;
  static final RegExp _emojiPattern = RegExp(r':\w+:');
  InlineSpan? _cachedBody;
  ThemeData? _cachedTheme;
  StreamSubscription<VolumeEvent>? _volumeSubscription;
  final List<TapGestureRecognizer> _recognizers = [];
  Color? _tintColor;
  DateTime? _createdAtDate;
  DateTime? _startDate;
  DateTime? _endDate;
  double _averageSpeed = 0.0;
  String _distanceString = "";
  String _durationString = "";
  String _averageSpeedString = "";
  DateTime? _originTime;
  DateTime? _originPlannedTime;
  bool _originHasTimeDifference = false;
  DateTime? _destinationTime;
  DateTime? _destinationPlannedTime;
  bool _destinationHasTimeDifference = false;
  final GlobalKey _key = GlobalKey();
  ScreenshotController sCtrl = .new();

  @override
  void initState() {
    super.initState();
    _rideData = widget.rideData;
    _initData();
    if (widget.detailedView == true) {
      _volumeSubscription = VolumeButtonService().stream.listen((e) {
        if (e.action == .held) {
          _updateTime(TimeOfDay.now(), e.button == .down);
        }
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _cachedTheme = SharedFunctions.deriviateThemeFromRouteColor(
      _rideData.checkin.routeColor,
      context,
    );
    _cachedBody = _parseBodyText();
    _durationString = _getNeededTime(_rideData.checkin.duration);
  }

  @override
  void didUpdateWidget(covariant RideQuickView ow) {
    super.didUpdateWidget(ow);
    if (ow.rideData != widget.rideData) {
      _rideData = widget.rideData;
      _initData();
      _cachedTheme = SharedFunctions.deriviateThemeFromRouteColor(
        _rideData.checkin.routeColor,
        context,
      );
      _cachedBody = _parseBodyText();
      _durationString = _getNeededTime(_rideData.checkin.duration);
    }
  }

  @override
  void dispose() {
    _volumeSubscription?.cancel();
    _clearRecognizers();
    super.dispose();
  }

  void _clearRecognizers() {
    for (final reg in _recognizers) {
      reg.dispose();
    }
    _recognizers.clear();
  }

  void _initData() {
    // Calculate Theme/Tint Color
    final rawHex = _rideData.checkin.routeColor;
    if (rawHex != null && getIt<Config>().appearance.routeColorColorScheme) {
      _tintColor = Color(
        int.parse("FF${_rideData.checkin.routeColor}", radix: 16),
      );
    } else {
      _tintColor = null;
    }

    // Parse dates needed for Strings
    _createdAtDate = DateTime.parse(_rideData.createdAt).toLocal();

    _startDate = DateTime.parse(
      (_rideData.checkin.manualDeparture ??
          _rideData.checkin.origin.departureReal ??
          _rideData.checkin.origin.departurePlanned ??
          "1970-01-01"),
    ).toLocal();

    _endDate = DateTime.parse(
      (_rideData.checkin.manualArrival ??
          _rideData.checkin.destination.arrivalReal ??
          _rideData.checkin.destination.departurePlanned ??
          "1970-01-01"),
    ).toLocal();

    // Build Strings
    if (_rideData.checkin.duration > 0) {
      _averageSpeed =
          ((_rideData.checkin.distance / 1000.0) /
          (_rideData.checkin.duration / 60.0));
    } else {
      _averageSpeed = 0.0;
    }
    _averageSpeedString =
        "${_averageSpeed.isInfinite || _averageSpeed.isNaN ? "0" : _averageSpeed.round()} km/h";
    final distanceKilometer = _rideData.checkin.distance / 1000;
    if (distanceKilometer < 1) {
      _distanceString = "${_rideData.checkin.distance} m";
    } else {
      _distanceString = "${(_rideData.checkin.distance / 1000).round()} km";
    }

    // Calculate/Parse Times for _StationText
    final hideOnTimeOverride =
        getIt<Config>().behavior.hideManualOnTimeOverride;
    // Origin times
    final originPlannedStr = _rideData.checkin.origin.departurePlanned!;
    final originRealStr = _rideData.checkin.origin.departureReal;
    final originManualStr = _rideData.checkin.manualDeparture;
    _originTime = DateTime.parse(
      originManualStr ?? originRealStr ?? originPlannedStr,
    );
    if (originManualStr != null) {
      _originHasTimeDifference =
          !(hideOnTimeOverride && originManualStr == originPlannedStr);
    } else {
      _originHasTimeDifference = _rideData.checkin.origin.isDepartureDelayed;
    }
    if (_originHasTimeDifference) {
      _originPlannedTime = DateTime.parse(originPlannedStr);
    } else {
      _originPlannedTime = null;
    }

    // Destination times
    final destPlannedStr = _rideData.checkin.destination.arrivalPlanned!;
    final destRealStr = _rideData.checkin.destination.arrivalReal;
    final destManualStr = _rideData.checkin.manualArrival;
    _destinationTime = DateTime.parse(
      destManualStr ?? destRealStr ?? destPlannedStr,
    );
    if (destManualStr != null) {
      _destinationHasTimeDifference =
          !(hideOnTimeOverride && destManualStr == destPlannedStr);
    } else {
      _destinationHasTimeDifference =
          _rideData.checkin.destination.isArrivalDelayed;
    }
    if (_destinationHasTimeDifference) {
      _destinationPlannedTime = DateTime.parse(destPlannedStr);
    } else {
      _destinationPlannedTime = null;
    }
  }

  TextSpan _getEmojis(String element) {
    int cursor = 0;
    List<String> segments = [];
    for (RegExpMatch match in _emojiPattern.allMatches(element)) {
      if (match.start > cursor) {
        segments.add(element.substring(cursor, match.start));
      }
      segments.add(match.group(0)!);
      cursor = match.end;
    }
    if (cursor < element.length) {
      segments.add(element.substring(cursor));
    }
    return TextSpan(
      children: segments.map((segment) {
        if (_emojiPattern.hasMatch(segment)) {
          return WidgetSpan(
            alignment: .middle,
            baseline: .alphabetic,
            child: MastoEmoji(
              mastodonUrl: _rideData.user.mastodon?.server,
              shortCode: segment,
              width: 24,
            ),
          );
        }
        return TextSpan(
          text: segment,
          style: Theme.of(context).textTheme.bodyMedium,
        );
      }).toList(),
    );
  }

  InlineSpan _parseBodyText() {
    _clearRecognizers();
    List<String> result = [];
    List<int> bodyBytes = utf8.encode(_rideData.body);
    int cursor = 0;
    if (_rideData.bodyMentions.isEmpty) {
      return _getEmojis(_rideData.body);
    }
    _rideData.bodyMentions.sort((a, b) => a.position.compareTo(b.position));
    for (Mention mention in _rideData.bodyMentions) {
      int startPos = mention.position;
      int endPos = mention.position + mention.length;
      if (startPos < cursor || endPos > bodyBytes.length) continue;
      if (startPos > cursor) {
        result.add(utf8.decode(bodyBytes.sublist(cursor, startPos)));
      }
      result.add(utf8.decode(bodyBytes.sublist(startPos, endPos)));
      cursor = endPos;
    }
    if (cursor < bodyBytes.length) {
      result.add(utf8.decode(bodyBytes.sublist(cursor)));
    }
    return TextSpan(
      children: result.map((element) {
        final recog = TapGestureRecognizer()
          ..onTap = () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MainScaffold(
                  title: AppBarTitle(element),
                  body: ProfileView(
                    isOtherUser: true,
                    username: element.replaceAll("@", ""),
                    tempScrollController: true,
                    scrollController: ScrollController(),
                  ),
                ),
              ),
            );
          };
        _recognizers.add(recog);
        // Element start with @ and does not contain a space, valid mention
        if (element.startsWith("@") && !element.contains(" ")) {
          return TextSpan(
            text: element,
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w500,
            ),
            recognizer: recog,
          );
        }
        // Element is not a mention, but it might contain an emoji
        return _getEmojis(element);
      }).toList(),
      style: Theme.of(context).textTheme.bodyMedium,
    );
  }

  void _updateRideData(Status newRideData) {
    setState(() {
      _rideData = newRideData;
      _initData();
      _cachedBody = _parseBodyText();
    });
    widget.onUpdate?.call(newRideData);
  }

  Future<void> _updateLikes() async {
    final apiService = getIt<ApiService>();
    bool likeIntend = false;
    try {
      final LikeCountResponse res;
      if (!_rideData.liked) {
        if (!_rideData.isLikable) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppLocalizations.of(context)!.notLikeable)),
          );
          return;
        }
        res = await apiService.status.like(_rideData.id, _rideData.likes);
        likeIntend = true;
      } else {
        res = await apiService.status.unlike(_rideData.id, _rideData.likes);
      }
      if (!mounted) return;
      _rideData.liked = res.wasSuccess && likeIntend;
      _rideData.likes = res.newCount;
      widget.likeCallback?.call();
      _updateRideData(_rideData);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${AppLocalizations.of(context)!.genericErrorSnackBar} $e',
          ),
        ),
      );
    }
  }

  Future<void> _updateTime(TimeOfDay? newTime, bool isDestination) async {
    DateTime time = DateTime.now();
    if (newTime != null) {
      final DateTime updatedDateTime = DateTime(
        time.year,
        time.month,
        time.day,
        newTime.hour,
        newTime.minute,
      );

      final apiService = getIt<ApiService>();
      final Map<String, dynamic> payload;

      if (isDestination) {
        payload = {
          "manualArrival": updatedDateTime.toUtc().toIso8601String(),
          "visibility": _rideData.visibility.value,
          "business": _rideData.business.value,
          "body": _rideData.body,
        };
      } else {
        payload = {
          "manualDeparture": updatedDateTime.toUtc().toIso8601String(),
          "visibility": _rideData.visibility.value,
          "business": _rideData.business.value,
          "body": _rideData.body,
        };
      }

      try {
        final updatedRideData = await apiService.status.update(
          _rideData.id,
          payload,
        );
        if (updatedRideData != null && mounted) {
          _updateRideData(updatedRideData);
        }
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${AppLocalizations.of(context)!.genericErrorSnackBar} $e',
            ),
          ),
        );
      }
    }
  }

  Future<void> _deleteStatus() async {
    final apiService = getIt<ApiService>();
    final success = await apiService.status.delete(_rideData.id);
    if (success && mounted) {
      if (widget.detailedView ?? false) {
        Navigator.pop(context);
      } else {
        widget.onDelete?.call();
      }
    }
  }

  Future<Uint8List?> _createImage() async {
    /*RenderRepaintBoundary boundary =
        _key.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final img = await boundary.toImage(pixelRatio: 1.5);
    ByteData? bD = await img.toByteData(format: .png);
    Uint8List png = bD!.buffer.asUint8List();
    if (!mounted) return null;*/
    final c = ScreenshotController();
    final png = await c.captureFromWidget(
      Localizations.override(
        context: context,
        child: UnconstrainedBox(
          alignment: .topLeft,
          child: Overlay(
            alwaysSizeToContent: true,
            initialEntries: [
              OverlayEntry(
                canSizeOverlay: true,
                builder: (ctx) => SizedBox(
                  width: 600,
                  child: RideQuickView(rideData: this._rideData, authUserId: 0, isScreenshot: true,),
                ),
              ),
            ],
          ),
        ),
      ),
      context: context,
      targetSize: Size(600, .infinity),
      pixelRatio: 2,
    );
    return png;
  }

  void _shareRide() {
    final sb = getIt<Config>().behavior.shareBehavior;
    if(sb == .text){
      SharePlus.instance.share(.new(text: "https://traewelling.de/status/${_rideData.id} #Träwelling"));
      return;
    }
    showDialog(
      context: context,
      builder: (ctx) =>
          ShareDialog(id: this._rideData.id.toString(), image: _createImage(), immediateShare: sb == .image,),
    );
  }

  void _openReport() {
    TextEditingController controller = TextEditingController();
    String reason = "inappropriate";
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: true,
          title: Text(AppLocalizations.of(context)!.reportBoxTitle),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownMenu(
                initialSelection: "inappropriate",
                onSelected: (value) => reason = value ?? "inappropriate",
                label: Text(
                  AppLocalizations.of(context)!.reportBoxReportReason,
                ),
                requestFocusOnTap: false,
                dropdownMenuEntries: [
                  DropdownMenuEntry(
                    value: "inappropriate",
                    leadingIcon: const Icon(Icons.sentiment_very_dissatisfied),
                    label: AppLocalizations.of(
                      context,
                    )!.reportBoxReportReasonInappropriate,
                  ),
                  DropdownMenuEntry(
                    value: "implausible",
                    leadingIcon: const Icon(Icons.question_mark),
                    label: AppLocalizations.of(
                      context,
                    )!.reportBoxReportReasonImplausible,
                  ),
                  DropdownMenuEntry(
                    value: "spam",
                    leadingIcon: const Icon(Icons.report),
                    label: AppLocalizations.of(
                      context,
                    )!.reportBoxReportReasonSpam,
                  ),
                  DropdownMenuEntry(
                    value: "illegal",
                    leadingIcon: const Icon(Icons.gavel),
                    label: AppLocalizations.of(
                      context,
                    )!.reportBoxReportReasonIllegal,
                  ),
                  DropdownMenuEntry(
                    value: "other",
                    leadingIcon: const Icon(Icons.more),
                    label: AppLocalizations.of(
                      context,
                    )!.reportBoxReportReasonOther,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                maxLines: null,
                controller: controller,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  label: Text(
                    AppLocalizations.of(context)!.reportBoxDescriptionTitle,
                  ),
                ),
                minLines: 1,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(AppLocalizations.of(context)!.reportCancel),
            ),
            TextButton(
              onPressed: () => _sendReport(reason, controller.text),
              child: Text(AppLocalizations.of(context)!.reportConfirm),
            ),
          ],
        );
      },
    );
  }

  void _sendReport(String reason, String desc) async {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.reportSending),
        duration: Durations.short2,
      ),
    );
    final apiService = getIt<ApiService>();
    await apiService.status.report(
      id: _rideData.id,
      reason: reason,
      description: desc,
    );
  }

  void _copyCheckIn(Status status) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (BuildContext context) => CheckIn(
          checkInInfo: CheckInInfo(
            destination: status.checkin.destination.station.name,
            destinationId: status.checkin.destination.station.id,
            departureId: status.checkin.origin.station.id,
            tripId: status.checkin.hafasId,
            lineName: status.checkin.lineName,
            category: status.checkin.category,
            departureTime: status.checkin.origin.departurePlanned,
            arrivalTime: status.checkin.destination.arrivalPlanned,
            event: status.event,
          ),
          isEdit: false,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    final theme = _cachedTheme ?? Theme.of(context);
    final dfHm = DateFormat.Hm(Localizations.localeOf(context).languageCode);

    return RepaintBoundary(
      key: _key,
      child: Theme(
        data: theme,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              child: InkWell(
                hoverColor: Colors.transparent,
                onTap: (widget.detailedView == true)
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailedRideView(
                              rideData: _rideData,
                              authUserId: widget.authUserId,
                            ),
                          ),
                        );
                      },
                onDoubleTap: !_rideData.liked
                    ? (_isAuthUser()
                          ? (getIt<Config>().behavior.showLikeButtonForOwnRides
                                ? _updateLikes
                                : null)
                          : _updateLikes)
                    : null,
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _StationText(
                        stopover: _rideData.checkin.origin,
                        time: _originTime!,
                        plannedTime: _originPlannedTime,
                        hasTimeDifference: _originHasTimeDifference,
                        manualArrival: null,
                        manualDeparture: _rideData.checkin.manualDeparture,
                        isDestination: false,
                        onUpdateTime: _updateTime,
                        isAuthUser: _isAuthUser(),
                      ),
                      Card(
                        surfaceTintColor: _tintColor,
                        child: LayoutBuilder(
                          builder: (ctx, constraints) {
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  minWidth: constraints.maxWidth,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.info_outline),
                                      const SizedBox(
                                        height: 24,
                                        child: VerticalDivider(),
                                      ),
                                      RideIconTag(
                                        iconInfo: RideIconTagInfo(
                                          category: _rideData.checkin.category,
                                          width: 24,
                                          lineName: _rideData.checkin.lineName,
                                          operatorIdentifier:
                                              _rideData.checkin.operator?.name,
                                          routeColor:
                                              SharedFunctions.tryParseColor(
                                                _rideData.checkin.routeColor,
                                              ),
                                          routeTextColor:
                                              SharedFunctions.tryParseColor(
                                                _rideData
                                                    .checkin
                                                    .routeTextColor,
                                              ),
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 20,
                                        child: VerticalDivider(),
                                      ),
                                      const Icon(Icons.timer_outlined),
                                      const SizedBox(width: 4),
                                      Text(_durationString),
                                      const SizedBox(
                                        height: 20,
                                        child: VerticalDivider(),
                                      ),
                                      const Icon(Symbols.distance),
                                      const SizedBox(width: 4),
                                      Tooltip(
                                        message:
                                            "${_rideData.checkin.distance.toString()} m",
                                        triggerMode: .tap,
                                        child: Text(_distanceString),
                                      ),
                                      const SizedBox(
                                        height: 20,
                                        child: VerticalDivider(),
                                      ),
                                      const Icon(Icons.speed),
                                      const SizedBox(width: 4),
                                      Text(_averageSpeedString),
                                      const SizedBox(
                                        height: 20,
                                        child: VerticalDivider(),
                                      ),
                                      switch (_rideData.business) {
                                        .private => const Icon(Icons.home),
                                        .business => const Icon(Icons.work),
                                        .commute => const Icon(Icons.home_work),
                                      },
                                      if (_rideData.event != null &&
                                          !widget.isScreenshot) ...[
                                        const SizedBox(
                                          height: 20,
                                          child: VerticalDivider(),
                                        ),
                                        const Icon(Icons.calendar_month),
                                        const SizedBox(width: 4),
                                        Text(_rideData.event!.name),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      if (_rideData.event != null && widget.isScreenshot) ...[
                        Card(
                          surfaceTintColor: _tintColor,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                const Icon(Icons.calendar_month),
                                const SizedBox(
                                          height: 20,
                                          child: VerticalDivider(),
                                        ),
                                const SizedBox(width: 4),
                                Text(_rideData.event!.name),
                              ],
                            ),
                          ),
                        ),
                      ],
                      if (_rideData.body != "")
                        Card(
                          surfaceTintColor: _tintColor,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                const Icon(Icons.format_quote),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: RichText(
                                    text:
                                        _cachedBody ?? const TextSpan(text: ""),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      _StationText(
                        stopover: _rideData.checkin.destination,
                        time: _destinationTime!,
                        plannedTime: _destinationPlannedTime,
                        hasTimeDifference: _destinationHasTimeDifference,
                        manualArrival: _rideData.checkin.manualArrival,
                        manualDeparture: null,
                        isDestination: true,
                        onUpdateTime: _updateTime,
                        isAuthUser: _isAuthUser(),
                      ),
                      const SizedBox(height: 4),
                      TimeProgress(
                        startDate: _startDate ?? DateTime(1970),
                        endDate: _endDate ?? DateTime(1970),
                        rideId: _rideData.id,
                      ),
                      const SizedBox(height: 8),
                      StatusTags(
                        isScreenshot: widget.isScreenshot,
                        tags: _rideData.tags,
                        canAdd: _isAuthUser(),
                        rideId: _rideData.id,
                        onAddTag: _addTag,
                        onDeleteTag: _deleteTag,
                      ),
                      const Divider(indent: 0, endIndent: 0),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          LikeButton(
                            rideData: _rideData,
                            onUpdateLikes: _updateLikes,
                            likesAvailable: _rideData.isLikable,
                            isOwnRide: _isAuthUser(),
                          ),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                ProfilePicture(
                                  imageUrl: _rideData.user.profilePicture,
                                  maxWidth: 42,
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: TextButton(
                                    style: ButtonStyle(
                                      padding: const WidgetStatePropertyAll(
                                        EdgeInsets.zero,
                                      ),
                                      minimumSize: const WidgetStatePropertyAll(
                                        Size.zero,
                                      ),
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      shape: WidgetStatePropertyAll(
                                        RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            0,
                                          ),
                                        ),
                                      ),
                                    ),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => MainScaffold(
                                            title: AppBarTitle(
                                              _rideData.user.displayName,
                                            ),
                                            body: ProfileView(
                                              isOtherUser: true,
                                              username: _rideData.user.username,
                                              tempScrollController: true,
                                              scrollController:
                                                  ScrollController(),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      "${_rideData.user.displayName}, ${dfHm.format(_createdAtDate!)}",
                                      overflow: TextOverflow.fade,
                                      maxLines: 1,
                                      softWrap: false,
                                      style: TextStyle(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.onSurface,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                  child: VerticalDivider(),
                                ),
                                Icon(_rideData.visibility.icon),
                                const SizedBox(
                                  height: 24,
                                  child: VerticalDivider(),
                                ),
                                if(!widget.isScreenshot)
                                PopupMenuButton(
                                  icon: const Icon(Icons.more_vert, size: 24),
                                  style: ButtonStyle(
                                    padding: const WidgetStatePropertyAll(
                                      EdgeInsets.zero,
                                    ),
                                    minimumSize: const WidgetStatePropertyAll(
                                      Size.zero,
                                    ),
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    shape: WidgetStatePropertyAll(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(0),
                                      ),
                                    ),
                                  ),
                                  itemBuilder: (context) => <PopupMenuEntry>[
                                    if (_isAuthUser()) ...[
                                      PopupMenuItem(
                                        onTap: () => _shareRide(),
                                        child: Row(
                                          children: [
                                            const Icon(Icons.share),
                                            const SizedBox(width: 8),
                                            Text(localize.share),
                                          ],
                                        ),
                                      ),
                                      PopupMenuItem(
                                        onTap: () => Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (BuildContext context) =>
                                                CheckIn(
                                                  checkInInfo: CheckInInfo(
                                                    departureId: _rideData
                                                        .checkin
                                                        .origin
                                                        .station
                                                        .id,
                                                    destination: _rideData
                                                        .checkin
                                                        .destination
                                                        .station
                                                        .name,
                                                    destinationId: _rideData
                                                        .checkin
                                                        .destination
                                                        .station
                                                        .id,
                                                    rideId: _rideData.id,
                                                    body: _rideData.body,
                                                    visibility:
                                                        _rideData.visibility,
                                                    tripType:
                                                        _rideData.business,
                                                    tripId: _rideData
                                                        .checkin
                                                        .hafasId,
                                                    category: _rideData
                                                        .checkin
                                                        .category,
                                                    lineName: _rideData
                                                        .checkin
                                                        .lineName,
                                                    event: _rideData.event,
                                                    manualArrive: _rideData
                                                        .checkin
                                                        .manualArrival,
                                                    manualDepart: _rideData
                                                        .checkin
                                                        .manualDeparture,
                                                    departureTime: _rideData
                                                        .checkin
                                                        .origin
                                                        .departurePlanned,
                                                    arrivalTime: _rideData
                                                        .checkin
                                                        .destination
                                                        .arrivalPlanned,
                                                    rideDataCallback:
                                                        (rideData) =>
                                                            _updateRideData(
                                                              rideData,
                                                            ),
                                                  ),
                                                  isEdit: true,
                                                ),
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(Icons.edit),
                                            const SizedBox(width: 8),
                                            Text(localize.edit),
                                          ],
                                        ),
                                      ),
                                      PopupMenuItem(
                                        onTap: () {
                                          if (getIt<Config>()
                                              .behavior
                                              .confirmDelete) {
                                            showDialog(
                                              context: context,
                                              builder: (context) => AlertDialog(
                                                icon: const Icon(Icons.delete),
                                                title: Text(localize.delete),
                                                content: Text(
                                                  localize.areYouSure,
                                                  textAlign: TextAlign.center,
                                                ),
                                                actions: [
                                                  TextButton.icon(
                                                    onPressed: () =>
                                                        Navigator.pop(context),
                                                    label: Text(localize.no),
                                                    icon: const Icon(
                                                      Icons.cancel,
                                                    ),
                                                  ),
                                                  FilledButton.icon(
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                      _deleteStatus();
                                                    },
                                                    label: Text(localize.yes),
                                                    icon: const Icon(
                                                      Icons.check,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          } else {
                                            _deleteStatus();
                                          }
                                        },
                                        child: Row(
                                          children: [
                                            const Icon(Icons.delete),
                                            const SizedBox(width: 8),
                                            Text(localize.delete),
                                          ],
                                        ),
                                      ),
                                    ] else ...[
                                      PopupMenuItem(
                                        onTap: () => _copyCheckIn(_rideData),
                                        child: Row(
                                          children: [
                                            const Icon(Icons.group_add),
                                            const SizedBox(width: 8),
                                            Text(localize.join_ride),
                                          ],
                                        ),
                                      ),
                                      PopupMenuItem(
                                        onTap: () => _openReport(),
                                        child: Row(
                                          children: [
                                            const Icon(Icons.report),
                                            const SizedBox(width: 8),
                                            Text(localize.report),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ],
                                )
                                else
                                TraewelcrossLogo(value: 1, style: .new(inherit: true, fontWeight: .bold, fontSize: 16), width: 18,),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Status is by logged in User
  bool _isAuthUser() {
    return _rideData.user.id == widget.authUserId;
  }

  void _addTag(Tag newTag) {
    setState(() {
      _rideData.tags.add(newTag);
    });
  }

  void _deleteTag(String key) {
    setState(() {
      _rideData.tags.removeWhere((tag) => tag.key == key);
    });
  }

  String _getNeededTime(int duration) {
    TimeSpan ts = SharedFunctions.parseDuration(duration);
    if (ts.duration <= 0) {
      return "${ts.hours} ${AppLocalizations.of(context)!.abrvHour} ${ts.minutes} ${AppLocalizations.of(context)!.abrvMinute}";
    }
    String concatString = "";
    if (ts.days != 0) {
      concatString += "${ts.days} ${AppLocalizations.of(context)!.abrvDay}";
    }
    if (ts.hours != 0) {
      concatString += " ${ts.hours} ${AppLocalizations.of(context)!.abrvHour}";
    }
    if (ts.minutes != 0) {
      concatString +=
          " ${ts.minutes} ${AppLocalizations.of(context)!.abrvMinute}";
    }
    return concatString.trim();
  }
}

class LikeButton extends StatelessWidget {
  const LikeButton({
    super.key,
    required this.rideData,
    required this.onUpdateLikes,
    required this.likesAvailable,
    required this.isOwnRide,
  });
  final Status rideData;
  final Function() onUpdateLikes;
  final bool likesAvailable;
  final bool isOwnRide;
  @override
  Widget build(BuildContext context) {
    if (likesAvailable) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (getIt<Config>().appearance.isPrideActive) ...[
            TextButton.icon(
              style: const ButtonStyle(
                padding: WidgetStatePropertyAll(EdgeInsets.all(8)),
                minimumSize: WidgetStatePropertyAll(Size.zero),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
              ),
              onPressed: isOwnRide
                  ? (getIt<Config>().behavior.showLikeButtonForOwnRides
                        ? onUpdateLikes
                        : null)
                  : onUpdateLikes,
              icon: PrideGradient(
                rotation: 90,
                child: Icon(
                  rideData.liked
                      ? Icons.favorite
                      : Icons.favorite_outline_outlined,
                  color: Colors.red,
                  opticalSize: 24,
                  size: 24,
                ),
              ),
              label: Text(
                rideData.likes.toString(),
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ] else ...[
            TextButton.icon(
              style: const ButtonStyle(
                padding: WidgetStatePropertyAll(EdgeInsets.all(8)),
                minimumSize: WidgetStatePropertyAll(Size.zero),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
              ),
              onPressed: isOwnRide
                  ? (getIt<Config>().behavior.showLikeButtonForOwnRides
                        ? onUpdateLikes
                        : null)
                  : onUpdateLikes,
              icon: Icon(
                rideData.liked
                    ? Icons.favorite
                    : Icons.favorite_outline_outlined,
                color: Colors.red,
                opticalSize: 24,
                size: 24,
              ),
              label: Text(
                rideData.likes.toString(),
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ],
      );
    }
    return const SizedBox.shrink();
  }
}

/*class _LikeButton extends StatefulWidget {
  const _LikeButton({
    super.key,
    required this.rideData,
    required this.onUpdateLikes,
  });
  final Status rideData;
  final Function() onUpdateLikes;
  @override
  State<StatefulWidget> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<_LikeButton> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (getIt<Config>().appearance.isPrideActive) ...[
          TextButton.icon(
            style: const ButtonStyle(
              padding: WidgetStatePropertyAll(EdgeInsets.all(8)),
              minimumSize: WidgetStatePropertyAll(Size.zero),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
            onPressed: () =>
                widget.rideData.isLikable ? widget.onUpdateLikes() : null,
            icon: PrideGradient(
              rotation: 90,
              child: Icon(
                      widget.rideData.liked ? Icons.favorite : Icons.favorite_outline_outlined,
                      color: Colors.red,
                      opticalSize: 24,
                      size: 24,
                    )
            ),
            label: Text(
              widget.rideData.likes.toString(),
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ] else ...[
          TextButton.icon(
            style: const ButtonStyle(
              padding: WidgetStatePropertyAll(EdgeInsets.all(8)),
              minimumSize: WidgetStatePropertyAll(Size.zero),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
            onPressed: () =>
                widget.rideData.isLikable ? widget.onUpdateLikes() : null,
            icon: Icon(
                      widget.rideData.liked ? Icons.favorite : Icons.favorite_outline_outlined,
                      color: Colors.red,
                      opticalSize: 24,
                      size: 24,
                    ),
            label: Text(
              widget.rideData.likes.toString(),
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ],
    );
  }
}*/

class _StationText extends StatelessWidget {
  const _StationText({
    required this.isDestination,
    required this.onUpdateTime,
    required this.isAuthUser,
    required this.stopover,
    required this.time,
    required this.plannedTime,
    required this.hasTimeDifference,
    this.manualArrival,
    this.manualDeparture,
  });

  final bool isDestination;
  final Function(TimeOfDay?, bool) onUpdateTime;
  final bool isAuthUser;
  final String? manualArrival;
  final String? manualDeparture;
  final Stopover stopover;
  final DateTime time;
  final DateTime? plannedTime;
  final bool hasTimeDifference;

  @override
  Widget build(BuildContext context) {
    final dfHm = DateFormat.Hm(Localizations.localeOf(context).languageCode);
    final stationText = TextStyle(
      fontSize: 21,
      color: Theme.of(context).colorScheme.primary,
      fontWeight: FontWeight.w600,
    );

    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Icon(Icons.location_on, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 4),
        Expanded(
          child: Row(
            spacing: 8,
            children: [
              Flexible(
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) => SelectConnection(
                          stationId: stopover.station.id,
                          stationName: stopover.station.name,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    stopover.station.name,
                    style: stationText,
                    softWrap: true,
                  ),
                ),
              ),
              if (stopover.cancelled) CancelChip(),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            TextButton(
              style: ButtonStyle(
                padding: const WidgetStatePropertyAll(EdgeInsets.zero),
                minimumSize: const WidgetStatePropertyAll(Size.zero),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                  ),
                ),
              ),
              onPressed: () {
                final config = getIt<Config>();
                if (isAuthUser && config.behavior.overrideOnTimeTap) {
                  TimeOfDay initTime = TimeOfDay.fromDateTime(DateTime.now());
                  // Allow 0 as a valid override value, disable only on negative
                  if (config.behavior.delaySystemTimeOverride >= 0) {
                    final plannedDateTime = DateTime.parse(
                      isDestination
                          ? stopover.arrivalPlanned!
                          : stopover.departurePlanned!,
                    ).toLocal();

                    final thresholdDateTime = plannedDateTime.add(
                      Duration(
                        minutes: config.behavior.delaySystemTimeOverride,
                      ),
                    );

                    if (DateTime.now().isAfter(thresholdDateTime)) {
                      initTime = TimeOfDay.fromDateTime(plannedDateTime);
                    }
                  }
                  if (manualArrival != null && isDestination) {
                    initTime = TimeOfDay.fromDateTime(
                      DateTime.parse(manualArrival!).toLocal(),
                    );
                  }
                  if (manualDeparture != null && !isDestination) {
                    initTime = TimeOfDay.fromDateTime(
                      DateTime.parse(manualDeparture!).toLocal(),
                    );
                  }
                  showTimePicker(
                    context: context,
                    initialTime: initTime,
                  ).then((val) => onUpdateTime(val, isDestination));
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SelectConnection(
                        stationId: stopover.station.id,
                        stationName: stopover.station.name,
                      ),
                    ),
                  );
                }
              },
              child: Text(dfHm.format(time.toLocal()), style: stationText),
            ),
            if (hasTimeDifference && plannedTime != null)
              Text(
                dfHm.format(plannedTime!.toLocal()),
                style: const TextStyle(decoration: TextDecoration.lineThrough),
              ),
          ],
        ),
      ],
    );
  }
}
