import 'package:material_ui/material_ui.dart';
import 'package:traewelcross/app.dart';
import 'package:traewelcross/components/alert_card.dart';
import 'package:traewelcross/components/app_bar_title.dart';
import 'package:traewelcross/components/main_scaffold.dart';
import 'package:traewelcross/l10n/app_localizations.dart';
import 'package:traewelcross/pages/ride_import/ride_importer.dart';
import 'package:traewelcross/utils/shared.dart';

class RideImportBegin extends StatefulWidget {
  const RideImportBegin({super.key, this.initText = ""});
  final String initText;

  @override
  State<RideImportBegin> createState() => _RideImportBeginState();
}

class _RideImportBeginState extends State<RideImportBegin> {
  void _showExplainDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => ImportErrorInformDialog(type: .inform,),
    );
  }

  void _checkTextAndPrepare(BuildContext context){
    final text = controller.text;
    RegExp reg = .new(r"(http|https):\/\/([\w_-]+(?:(?:\.[\w_-]+)+))([\w.,@?^=%&:\/~+#-]*[\w@?^=%&\/~+#-])");
    final match = reg.firstMatch(text);
    if(match == null){
      showDialog(context: context, builder: (ctx) => ImportErrorInformDialog(type: .noURLFound));
      return;
    }
    final uri = Uri.parse(match[0]!);
    final ok = acceptedImportHosts.keys.contains(uri.host);
    if(!ok){
      showDialog(context: context, builder: (ctx) => ImportErrorInformDialog(type: .noSupportedOperator));
      return;
    }
    Navigator.push(context, MaterialPageRoute(builder: (ctx) => RideImporter(uri: uri)));
  }

  final controller = TextEditingController();
  @override
  void initState(){
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.text = widget.initText);
  }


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

enum DialogType {
  inform(),
  noURLFound(),
  noSupportedOperator()
}

class ImportErrorInformDialog extends StatelessWidget {
  const ImportErrorInformDialog({super.key, required this.type, this.toHomescreen = false});

  final DialogType type;
  final bool toHomescreen;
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
      actions: [FilledButton.icon(onPressed: () {
        if(toHomescreen){
           Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => Chrome()),
          (Route<dynamic> route) => false,
        );
        }
        else {
          Navigator.pop(context);
        }
      }, label: Text(localize.done), icon: const Icon(Icons.done),)],
      actionsAlignment: .center,
    );
  }
}
