import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:traewelcross/components/alert_card.dart';
import 'package:traewelcross/l10n/app_localizations.dart';
import "package:path/path.dart" as path;

/*
    SharePlus.instance.share(
      ShareParams(
        text: "https://traewelling.de/status/${_rideData.id} #Träwelling",
      ),
    );
*/

class ShareDialog extends StatelessWidget {
  const ShareDialog({super.key, required this.image, required this.id, required this.immediateShare});
  final String id;
  final bool immediateShare;
  final Future<Uint8List?> image;
  void _saveAndShare(BuildContext ctx) async {
    final img = await image;
    if (img == null) {
      SharePlus.instance.share(
        .new(text: "https://traewelling.de/status/$id #Träwelling"),
      );
      if (!ctx.mounted) return;
      Navigator.pop(ctx);
      return;
    }
    final dir = await getApplicationCacheDirectory();
    final imgPath = await File(path.join(dir.path, "shareimage.png")).create();
    await imgPath.writeAsBytes(img);
    final xImage = XFile(imgPath.path, mimeType: "image/png");
    await SharePlus.instance.share(
      .new(text: "https://traewelling.de/status/$id #Träwelling", files: [xImage], previewThumbnail: xImage),
    );
    if(!ctx.mounted) return;
    Navigator.pop(ctx);
  }

  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    return AlertDialog(
      scrollable: true,
      icon: const Icon(Icons.share),
      title: Text(localize.shareDialogTitle),
      content: FutureBuilder(
        future: image,
        builder: (ctx, data) {
          if (data.connectionState == .waiting) {
            return Row(
              mainAxisSize: .min,
              mainAxisAlignment: .center,
              children: [CircularProgressIndicator()],
            );
          }
          if (data.connectionState == .done) {
            if(immediateShare){
              _saveAndShare(ctx);
            }
            return Column(
              mainAxisSize: .min,
              children: [
                if (data.hasData) ...[
                  Image.memory(data.data!),
                  AlertCard(text: localize.shareDialogImageHint, type: .info),
                  Divider(),
                ],
                TextFormField(
                  initialValue: "https://traewelling.de/status/$id",
                  readOnly: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "URL",
                  ),
                ),
              ],
            );
          }
          return SizedBox.shrink();
        },
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: TextButton.icon(
                onPressed: () => Navigator.pop(context),
                label: Text(localize.cancel),
                icon: const Icon(Icons.cancel),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: FilledButton.tonalIcon(
                onPressed: () {SharePlus.instance.share(
                  .new(text: "https://traewelling.de/status/$id #Träwelling"),
                ); Navigator.pop(context);},
                label: Text(localize.shareDialogTextOnly),
                icon: const Icon(Icons.text_fields),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => _saveAndShare(context),
                label: Text(localize.shareDialogPicture),
                icon: const Icon(Icons.share),
              ),
            ),
          ],
        ),
      ],
      actionsOverflowButtonSpacing: 5,
      actionsOverflowDirection: .up,
      actionsOverflowAlignment: .center,
    );
  }
}
