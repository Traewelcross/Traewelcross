import 'package:material_ui/material_ui.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:traewelcross/components/app_bar_title.dart';
import 'package:traewelcross/components/main_scaffold.dart';
import 'package:traewelcross/components/profile_navigation_button.dart';
import 'package:traewelcross/l10n/app_localizations.dart';
import 'package:traewelcross/app.dart';
import 'package:traewelcross/components/alert_card.dart';
import 'package:traewelcross/pages/detailed_ride_view.dart';
import 'package:traewelcross/utils/api_providers/api_models.dart';

class CheckinSuccess extends StatelessWidget {
  const CheckinSuccess({
    super.key,
    required this.statusInfo,
    this.continueSuccess,
    this.checkedInWithVolume,
  });
  final CheckinResponse statusInfo;
  final bool? continueSuccess;
  final bool? checkedInWithVolume;
  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    final materialLocalize = MaterialLocalizations.of(context);
    if (checkedInWithVolume == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => Chrome()),
          (Route<dynamic> route) => false,
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (ctx) => DetailedRideView(rideData: statusInfo.status),
          ),
        );
      });
    }
    return MainScaffold(
      title: AppBarTitle(localize.checkIn),
      backButton: false,
      body: Center(
        child: Builder(
          builder: (context) {
            return ListView(
              shrinkWrap: true,
              children: [
                const Icon(Icons.check_circle, size: 64),
                Text(
                  localize.checkInSuccessful,
                  style: Theme.of(context).textTheme.displaySmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  statusInfo.status.checkin.origin.station.name,
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const Icon(Icons.arrow_downward),
                Text(
                  statusInfo.status.checkin.destination.station.name,
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Column(
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Symbols.kid_star),
                        const SizedBox(width: 4),
                        Text(
                          localize.points(
                            statusInfo.points.points.toString(),
                            statusInfo.points.points,
                          ),
                        ),
                      ],
                    ),
                    if (statusInfo.points.calculation.reason == 2)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: Text(
                                localize.morePointsNotice,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodyLarge!
                                    .copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.error,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                if (statusInfo.status.event != null) ...[
                  const SizedBox(height: 6),
                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.calendar_month),
                        const SizedBox(width: 4),
                        Text(statusInfo.status.event!.name),
                      ],
                    ),
                  ),
                ],
                if (statusInfo.alsoOnThisConnection != null &&
                    statusInfo.alsoOnThisConnection!.isNotEmpty) ...[
                  Card(
                    clipBehavior: Clip.hardEdge,
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      title: Text(localize.alsoOnThisConnection),
                      shape: const Border.fromBorderSide(
                        BorderSide(color: Colors.transparent),
                      ),
                      children: [
                        for (var user in statusInfo.alsoOnThisConnection!)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(4, 0, 0, 0),
                            child: ProfileNavigationButton(
                              user: user.user.promoteToUser(),
                              subTitle:
                                  "${user.checkin.origin.station.name} -> ${user.checkin.destination.station.name}",
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 72),
                ],
                if (continueSuccess == true)
                  AlertCard(
                    text: localize.secondCheckInSuccess,
                    type: .success,
                  ),
                if (continueSuccess == false)
                  AlertCard(text: localize.secondCheckInFailure, type: .danger),
              ],
            );
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .end,
        spacing: 6,
        children: [
          FloatingActionButton.extended(
            onPressed: () => Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => Chrome()),
              (Route<dynamic> route) => false,
            ),
            icon: const Icon(Icons.check),
            label: Text(materialLocalize.closeButtonLabel),
          ),
        ],
      ),
    );
  }
}
