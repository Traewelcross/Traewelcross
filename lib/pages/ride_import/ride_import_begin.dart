import 'package:material_ui/material_ui.dart';
import 'package:traewelcross/components/alert_card.dart';
import 'package:traewelcross/components/app_bar_title.dart';
import 'package:traewelcross/components/main_scaffold.dart';
import 'package:traewelcross/l10n/app_localizations.dart';
import 'package:traewelcross/pages/ride_import/ride_importer.dart';
import 'package:traewelcross/utils/shared.dart';

class RideImportBegin extends StatelessWidget {
  RideImportBegin({super.key});
  void _showExplainDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => _InformDialog(type: .inform,),
    );
  }
  void _checkTextAndPrepare(BuildContext context){
    final text = controller.text;
    RegExp reg = .new(r"(http|https):\/\/([\w_-]+(?:(?:\.[\w_-]+)+))([\w.,@?^=%&:\/~+#-]*[\w@?^=%&\/~+#-])");
    final match = reg.firstMatch(text);
    if(match == null){
      showDialog(context: context, builder: (ctx) => _InformDialog(type: .noURLFound));
      return;
    }
    final uri = Uri.parse(match[0]!);
    final ok = acceptedImportHosts.keys.contains(uri.host);
    if(!ok){
      showDialog(context: context, builder: (ctx) => _InformDialog(type: .noSupportedOperator));
      return;
    }
    Navigator.push(context, MaterialPageRoute(builder: (ctx) => RideImporter(uri: uri)));
  }
  final controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    return MainScaffold(
      title: AppBarTitle(localize.importRide),
      body: Column(
        spacing: 8,
        children: [
        TextField(controller: controller, decoration: InputDecoration(border: OutlineInputBorder(), hintText: localize.importRideTextFieldHint), maxLines: null, minLines: 3,),
        FilledButton.icon(onPressed: () => _checkTextAndPrepare(context), label: Text(localize.importRide), icon: const Icon(Icons.file_download_outlined))
      ]),
      actions: [
        IconButton(
          onPressed: () => _showExplainDialog(context),
          icon: const Icon(Icons.help_outline),
        ),
      ],
    );
  }
}

enum _DialogType {
  inform(),
  noURLFound(),
  noSupportedOperator()
}

class _InformDialog extends StatelessWidget {
  const _InformDialog({required this.type});

  final _DialogType type;
  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    return AlertDialog(
      title: type == .inform ? Text(localize.importRideWhatsThis) : Text(localize.sorry),
      icon: type == .inform ? const Icon(Icons.help_outline) : const Icon(Icons.error),
      content: switch(type) {
       .inform => Column(
        mainAxisSize: .min,
        children: [
         Text(localize.importRideExplain, textAlign: .center,),
          Card(
            child: AlertCard(
              text: localize.importRideExperimental,
              type: .warning,
            ),
          ),
        ],
      ),
      .noURLFound => Text(localize.importRideNoURLFound),
      .noSupportedOperator => Text(localize.importRideNotSupported),
      },
      actions: [FilledButton.icon(onPressed: () => Navigator.pop(context), label: Text(localize.done), icon: const Icon(Icons.done),)],
      actionsAlignment: .center,
    );
  }
}
