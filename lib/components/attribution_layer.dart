import 'package:flutter/gestures.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class AttributionLayer extends StatelessWidget {
  const AttributionLayer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ExpandableAttributionLayer(
      initialExpansionDuration: const Duration(seconds: 5),
      expandedBuilder: (context) => Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: 'OpenStreetMap, ',
              style: TextStyle(
                decoration: TextDecoration.underline,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () => launchUrl(
                  Uri.parse('https://openstreetmap.org/copyright'),
                ),
            ),
            TextSpan(
              text: 'OpenRailwayMap',
              style: TextStyle(
                decoration: TextDecoration.underline,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () => launchUrl(
                  Uri.parse('https://www.openrailwaymap.org/'),
                ),
            ),
          ],
        ),
      ),
    );
  }
}
