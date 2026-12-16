import 'package:material_ui/material_ui.dart';
import 'package:traewelcross/dialogs/add_tag_dialog.dart';
import 'package:traewelcross/components/tag_icon.dart';
import 'package:traewelcross/l10n/app_localizations.dart';
import 'package:traewelcross/utils/api_providers/api_models.dart';

class StatusTag extends StatelessWidget {
  const StatusTag({
    super.key,
    required this.tag,
    required this.rideId,
    required this.deleteCallback,
    this.addCallback,
    required this.canEdit,
    this.isScreenshot = false
  });
  final Tag tag;
  final int rideId;
  final void Function(String key) deleteCallback;
  final void Function(Tag data)? addCallback;
  final bool canEdit;
  final bool isScreenshot;
  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    return Tooltip(
      triggerMode: TooltipTriggerMode.tap,
      message: switch (tag.key) {
        final key when key == "trwl:journey_number" =>
          localize.tagTipJourneyNumber,
        "trwl:locomotive_class" => localize.tagTipLocomotiveClass,
        "trwl:passenger_rights" => localize.tagTipPassengerRights,
        "trwl:price" => localize.tagTipPrice,
        "trwl:role" => localize.tagTipRole,
        "trwl:seat" => localize.tagTipSeat,
        "trwl:ticket" => localize.tagTipTicket,
        "trwl:travel_class" => localize.tagTipTravelClass,
        "trwl:vehicle_number" => localize.tagTipVehicleNumber,
        "trwl:wagon" => localize.tagTipWagon,
        "trwl:wagon_class" => localize.tagTipWagonClass,
        _ => localize.tagUnknownTip(tag.key!),
      },
      child: GestureDetector(
        onTap: canEdit
            ? () {
                showDialog(
                  context: context,
                  builder: (context) => AddTagDialog(
                    tags: [],
                    rideId: rideId,
                    tagCanChange: false,
                    tag: tag,
                    deleteCallback: deleteCallback,
                    addCallback: addCallback,
                  ),
                );
              }
            : null,
            // For some reason, Chip doesn't want to render with captureFromWidget (🫩) so we have to build our own
            // Maybe there's an elegeant solution to make Chip render. I do not care, this works.
        child: !isScreenshot ? Chip(
          avatar: TagIcon(tag: tag.key ?? ""),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          labelPadding: const EdgeInsets.symmetric(horizontal: 2),
          label: Text(tag.value ?? ""),
        ) : Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceBright,
            border: .all(color: Theme.of(context).colorScheme.surfaceDim, width: 1),
            borderRadius: .all(Radius.circular(8))
          ),
          child: Row(
            spacing: 2,
            children: [
              TagIcon(tag: tag.key ?? "", color: Theme.of(context).primaryColor),
              Text(tag.value ?? "")
            ],
          ),
        ) ,
      ),
    );
  }
}
