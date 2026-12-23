import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:simple_icons/simple_icons.dart';
import 'package:traewelcross/utils/api_providers/api_models.dart' as models;
import 'package:traewelcross/utils/shared.dart';

class ProfileLinkButton extends StatelessWidget {
  const ProfileLinkButton({
    super.key,
    required this.link,
  });

  final models.ProfileLink link;
  static const Map<String, Widget> linkNameMap = {
    "website": Icon(Icons.language),
    "instagram": Icon(SimpleIcons.instagram),
    "bluesky": Icon(SimpleIcons.bluesky),
    "facebook": Icon(SimpleIcons.facebook),
    "mastodon": Icon(SimpleIcons.mastodon),
    "tiktok": Icon(SimpleIcons.tiktok),
    "github": Icon(SimpleIcons.github),
  };
  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(onPressed: () => SharedFunctions.launchURL(Uri.parse(link.url)), icon: linkNameMap[link.name] ?? Icon(Icons.language), tooltip: link.name.capitalize,);
  }
}
