import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:traewelcross/config/christmas_config.dart';
import 'package:traewelcross/config/config.dart';
import 'package:traewelcross/l10n/app_localizations.dart';
import 'package:traewelcross/utils/shared.dart';

class JollyToggle extends StatefulWidget {
  const JollyToggle({super.key});

  @override
  State<JollyToggle> createState() => _JollyToggleState();
}

class _JollyToggleState extends State<JollyToggle> {
  ChristmasConfig christmasConfig = getIt<Config>().christmas;
  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    return AlertDialog(
      icon: const Icon(Symbols.featured_seasonal_and_gifts),
      title: Text(localize.jollyLevelQuestion),
      content: RadioGroup<JollynessLevel>(
        onChanged: (JollynessLevel? val) => setState(() {
          christmasConfig.jollyLevel = val!;
          if (val == .grinch || val == .superJolly) {
            christmasConfig.hideStartupMessage = true;
          }
        }),
        groupValue: christmasConfig.jollyLevel,
        child: Column(
          mainAxisSize: .min,
          children: [
            RadioListTile<JollynessLevel>(
              value: .grinch,
              title: Text(localize.jollyLevelGrinch),
              subtitle: Text(localize.jollyLevelGrinchSubtitle),
            ),
            RadioListTile<JollynessLevel>(
              value: .regularJolly,
              title: Text(localize.jollyLevelRegular),
              subtitle: Text(localize.jollyLevelRegularSubtitle),
            ),
            RadioListTile<JollynessLevel>(
              value: .superJolly,
              title: Text(localize.jollyLevelExtreme),
              subtitle: Text(localize.jollyLevelExtremeSubtitle),
            ),
            ListTile(
              title: Text(localize.jollyHideStartup),
              trailing: Switch(
                value: christmasConfig.hideStartupMessage,
                onChanged: (v) =>
                    setState(() => christmasConfig.hideStartupMessage = v),
              ),
            ),
          ],
        ),
      ),
      actions: [
        FilledButton.icon(
          onPressed: () {
            Navigator.pop(context);
          },
          label: Text(localize.save),
          icon: const Icon(Icons.save),
        ),
      ],
    );
  }
}
