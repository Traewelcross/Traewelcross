import 'package:material_ui/material_ui.dart';
import 'package:traewelcross/components/app_bar_title.dart';
import 'package:traewelcross/components/main_scaffold.dart';
import 'package:traewelcross/l10n/app_localizations.dart';
import 'package:traewelcross/utils/check_in_info.dart';
import 'package:traewelcross/utils/shared.dart';

class RideImporter extends StatefulWidget {
  const RideImporter({super.key, required this.uri});
  final Uri uri;
  @override
  State<RideImporter> createState() => _RideImporterState();
}

class _RideImporterState extends State<RideImporter> {
  late Future<List<CheckInInfo>> cii;
  @override
  void initState(){
    super.initState();
    final importer = acceptedImportHosts[widget.uri.host]!;
    cii = importer.fetchRides(widget.uri);
  }
  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    return MainScaffold(title: AppBarTitle(localize.importRide), body: FutureBuilder(future: cii, builder: (ctx, snp) {
      return Column();
    }));
  }
}