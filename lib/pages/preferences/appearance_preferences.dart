// ignore_for_file: deprecated_member_use

import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:logger/logger.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:traewelcross/components/color_circle.dart';
import 'package:traewelcross/components/main_scaffold.dart';
import 'package:traewelcross/config/config.dart';
import 'package:traewelcross/dialogs/flag_selector.dart';
import 'package:traewelcross/enums/map_type_enum.dart';
import 'package:traewelcross/l10n/app_localizations.dart';
import "package:traewelcross/utils/color_scheme.dart";
import 'package:traewelcross/utils/line_colors.dart';
import 'package:traewelcross/utils/shared.dart';

class AppearancePreferences extends StatefulWidget {
  const AppearancePreferences({super.key});

  @override
  State<AppearancePreferences> createState() => _AppearancePreferencesState();
}

class _AppearancePreferencesState extends State<AppearancePreferences> {
  late Future<bool> dynamicSupportFuture;
  bool updatingLineIcons = false;
  @override
  void initState() {
    super.initState();
    dynamicSupportFuture = SharedFunctions.dynamicColorSupport();
  }

  void _updateLineColors(AppLocalizations localize) async {
    if (updatingLineIcons) return;
    setState(() {
      updatingLineIcons = true;
    });
    //SharedFunctions.sendSnackBar(localize.updatingLineIcons);
    try {
      await getIt<LineColors>().updateLineColors();
    } catch (e, st) {
      getIt<Logger>().w(
        "Failed to update line icons",
        error: e,
        stackTrace: st,
      );
      SharedFunctions.sendSnackBar(e.toString());
      return;
    }
    SharedFunctions.sendSnackBar(localize.updatingLineIconsDone);
    if (!mounted) return;
    setState(() {
      updatingLineIcons = false;
      getIt<Config>().appearance.lastLineIconUpdate = DateTime.now();
    });
  }

  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    Config config = getIt<Config>();
    return MainScaffold(
      title: Text(localize.appearance),
      body: FutureBuilder(
        future: dynamicSupportFuture,
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (asyncSnapshot.hasError) {
            return Center(child: Text(asyncSnapshot.error!.toString()));
          }
          return ListView(
            shrinkWrap: true,
            children: [
              ListTile(title: Text(localize.selectMode)),
              ListTile(
                title: SegmentedButton(
                  segments: [
                    ButtonSegment(
                      value: ThemeMode.light,
                      icon: const Icon(Icons.sunny),
                      label: Text(localize.lightMode),
                    ),
                    ButtonSegment(
                      value: ThemeMode.system,
                      icon: const Icon(Icons.settings),
                      label: Text(localize.systemMode),
                    ),
                    ButtonSegment(
                      value: ThemeMode.dark,
                      icon: const Icon(Icons.dark_mode),
                      label: Text(localize.darkMode),
                    ),
                  ],
                  selected: {config.appearance.themeMode},
                  onSelectionChanged: (val) =>
                      config.appearance.themeMode = val.first,
                ),
              ),
              if(Theme.of(context).brightness == .dark)
              ListTile(
                title: Text(localize.darkerMode),
                trailing: Switch(value: config.appearance.blackerBlack, onChanged: (v) => setState(() => config.appearance.blackerBlack = v)),
                onTap: () => setState(() => config.appearance.blackerBlack = !config.appearance.blackerBlack),
              ),
              Divider(),
              ListTile(
                title: Text(localize.useSystemAccent),
                trailing: Switch(
                  key: const ValueKey("useSystemAccent"),
                  value: config.appearance.useSystemAccent,
                  onChanged: asyncSnapshot.data!
                      ? (val) => config.appearance.useSystemAccent = val
                      : null,
                ),
                onTap: () => config.appearance.useSystemAccent =
                    !config.appearance.useSystemAccent,
                enabled: asyncSnapshot.data!,
              ),
              if (!config.appearance.useSystemAccent)
                Column(
                  spacing: 4,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      title: Text(
                        localize.selectAccent,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ColorCircleList(),
                    ),
                  ],
                ),
              ListTile(
                title: Text(localize.alwaysUsePride),
                subtitle: Text(localize.alwaysUsePrideSub),
                onTap: () => DateTime.now().month != 6
                    ? setState(() {
                        config.appearance.prideModePreference =
                            !config.appearance.prideModePreference;
                      })
                    : null,
                trailing: Switch(
                  key: const ValueKey("isPrideActive"),
                  value: config.appearance.isPrideActive,
                  onChanged: DateTime.now().month != 6
                      ? (val) => setState(() {
                          config.appearance.prideModePreference = val;
                        })
                      : null,
                ),
              ),
              if (config.appearance.isPrideActive)
                Center(
                  child: TextButton(
                    onPressed: () => showDialog(
                      context: context,
                      builder: (ctx) => PrideFlagSelector(),
                    ),
                    child: Text(localize.customizePride),
                  ),
                ),
              Divider(),
              ExpansionTile(
                title: Text(localize.fontFamilyChooser),
                shape: const Border.fromBorderSide(
                  BorderSide(color: Colors.transparent),
                ),
                children: [
                  RadioGroup(
                    groupValue: config.appearance.fontFam,
                    onChanged: (value) => setState(() {
                      config.appearance.fontFam = value!;
                    }),
                    child: Column(
                      children: [
                        // this doesn't work
                        /*RadioListTile(
                          value:"system",
                          title: Text(localize.systemFont, style: TextStyle(fontFamily: PlatformDispatcher.instance.systemFontFamily),),
                          subtitle: Text(localize.systemFontDesc),
                        ),*/
                        RadioListTile(
                          value: "Outfit",
                          title: Text(
                            "Outfit",
                            style: TextStyle(fontFamily: "Outfit"),
                          ),
                          subtitle: Text(localize.outfitFontDesc),
                        ),
                        RadioListTile(
                          value: "Rubik",
                          title: Text(
                            "Rubik",
                            style: TextStyle(fontFamily: "Rubik"),
                          ),
                          subtitle: Text(localize.rubikFontDesc),
                        ),
                        RadioListTile(
                          value: "Nunito",
                          title: Text(
                            "Nunito",
                            style: TextStyle(fontFamily: "Nunito"),
                          ),
                          subtitle: Text(localize.nunitoFontDesc),
                        ),
                        RadioListTile(
                          value: "IntelOneMono",
                          title: Text(
                            "Intel One Mono",
                            style: TextStyle(fontFamily: "IntelOneMono"),
                          ),
                          subtitle: Text(localize.iomFontDesc),
                        ),
                        RadioListTile(
                          value: "SUSE",
                          title: Text(
                            "SUSE",
                            style: TextStyle(fontFamily: "SUSE"),
                          ),
                          subtitle: Text(localize.suseFontDesc),
                        ),
                        RadioListTile(
                          value: "OpenDyslexic3",
                          title: Text(
                            "Open Dyslexic 3",
                            style: TextStyle(fontFamily: "OpenDyslexic3"),
                          ),
                          subtitle: Text(localize.openDysFontDesc),
                        ),
                        RadioListTile(
                          value: "Linefont",
                          title: Text(
                            "Linefont",
                            style: TextStyle(fontFamily: "Linefont"),
                          ),
                          subtitle: Text(localize.linefontFontDesc),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Divider(),
              ListTile(
                onTap: () => setState(() {
                  config.appearance.customLineIcons =
                      !config.appearance.customLineIcons;
                }),
                title: Text(localize.useLineIcons),
                trailing: Switch(
                  key: const ValueKey("customLineIcons"),
                  value: config.appearance.customLineIcons,
                  onChanged: (val) => setState(() {
                    config.appearance.customLineIcons = val;
                    if (val) {
                      _updateLineColors(localize);
                    }
                  }),
                ),
              ),
              if (config.appearance.customLineIcons)
                ListTile(
                  onTap: () => _updateLineColors(localize),
                  leading: updatingLineIcons
                      ? const CircularProgressIndicator()
                      : const Icon(Icons.update),
                  title: Text(localize.updateLineIcons),
                  subtitle: Text(
                    localize.updateLineIconsLastUpdate(
                      config.appearance.lastLineIconUpdate ??
                          DateTime(2026, 11, 24, 18, 46),
                    ),
                  ),
                ),
              ListTile(
                onTap: () => setState(() {
                  config.appearance.routeColorColorScheme =
                      !config.appearance.routeColorColorScheme;
                }),
                title: Text(localize.routeColorColorSchemeTitle),
                subtitle: Text(localize.routeColorColorSchemeSubtitle),
                trailing: Switch(
                  key: const ValueKey("routeColorColorScheme"),

                  value: config.appearance.routeColorColorScheme,
                  onChanged: (val) => setState(() {
                    config.appearance.routeColorColorScheme = val;
                  }),
                ),
              ),
              Divider(),
              ListTile(title: Text(localize.selectMapType)),
              RadioGroup(
                groupValue: config.appearance.mapType,
                onChanged: (value) => setState(() {
                  config.appearance.mapType = value as MapTypeEnum;
                }),
                child: Column(
                  children: [
                    ListTile(
                      onTap: () => setState(() {
                        config.appearance.mapType = MapTypeEnum.standard;
                      }),
                      leading: Radio(value: MapTypeEnum.standard),
                      title: Text(localize.selectMapStandard),
                    ),
                    ListTile(
                      onTap: () => setState(() {
                        config.appearance.mapType = MapTypeEnum.signals;
                      }),
                      leading: Radio(value: MapTypeEnum.signals),
                      title: Text(localize.selectMapSignals),
                    ),
                    ListTile(
                      onTap: () => setState(() {
                        config.appearance.mapType = MapTypeEnum.maxSpeed;
                      }),
                      leading: Radio(value: MapTypeEnum.maxSpeed),
                      title: Text(localize.selectMapMaxSpeed),
                    ),
                  ],
                ),
              ),
              Divider(),
              ListTile(
                onTap: () => setState(() {
                  config.behavior.showActiveRideCard =
                      !config.behavior.showActiveRideCard;
                }),
                title: Text(localize.showActiveRideCard),
                subtitle: Text(localize.showActiveRideCardDesc),
                trailing: Switch(
                  key: const ValueKey("showActiveRideCard"),
                  value: config.behavior.showActiveRideCard,
                  onChanged: (val) => setState(() {
                    config.behavior.showActiveRideCard = val;
                  }),
                ),
              ),
              ListTile(
                onTap: () => setState(() {
                  config.behavior.hideTicketButton =
                      !config.behavior.hideTicketButton;
                }),
                title: Text(localize.hideTicketButton),
                trailing: Switch(
                  key: const ValueKey("hideTicketButton"),
                  value: config.behavior.hideTicketButton,
                  onChanged: (val) => setState(() {
                    config.behavior.hideTicketButton = val;
                  }),
                ),
              ),
              ListTile(
                onTap: () => setState(() {
                  config.behavior.showLikeButtonForOwnRides =
                      !config.behavior.showLikeButtonForOwnRides;
                }),
                title: Text(localize.likeOwnPostAllowed),
                trailing: Switch(
                  key: const ValueKey("showLikeButtonForOwnRides"),
                  value: config.behavior.showLikeButtonForOwnRides,
                  onChanged: (val) => setState(() {
                    config.behavior.showLikeButtonForOwnRides = val;
                  }),
                ),
              ),
              const SizedBox(height: 48),
            ],
          );
        },
      ),
    );
  }
}

class ColorCircleList extends StatelessWidget {
  ColorCircleList({super.key});
  final List<Color> colors = [
    tcColorLight,
    const Color(0xFF0a2239),
    const Color(0xFF1D84B5), // Turquoise
    const Color(0xFFF87060), // Coral
    const Color(0xFFE53935), // Red
    const Color(0xFFD81B60), // Pink
    const Color(0xFF8E24AA), // Purple
    const Color(0xFF673AB7), // Deep Purple
    const Color(0xFF3F51B5), // Indigo
    const Color(0xFF1E88E5), // Blue
    const Color(0xFF03A9F4), // Light Blue
    const Color(0xFF009688), // Teal
    const Color(0xFF4CAF50), // Green
    const Color(0xFF8BC34A), // Light Green
    const Color(0xFFCDDC39), // Lime
    const Color(0xFFFF9800), // Orange
    const Color(0xFF795548), // Brown
    const Color(0xFF607D8B), // Blue Grey
    Colors.black,
  ];

  @override
  Widget build(BuildContext context) {
    final localize = AppLocalizations.of(context)!;
    final config = getIt<Config>();
    Color pickerColor = config.appearance.accentColor ?? Colors.white;
    List<ColorCircle> colorCircles = colors
        .map(
          (color) => ColorCircle(
            color: color,
            icon: ColorCircleIcon(color: color, config: config),
            width: 48,
            onTap: (color) => config.appearance.accentColor = color,
          ),
        )
        .toList();
    colorCircles.add(
      ColorCircle(
        color: config.appearance.accentColor ?? Colors.white,
        icon: Icon(
          Icons.colorize,
          color:
              ThemeData.estimateBrightnessForColor(
                    config.appearance.accentColor ?? Colors.white,
                  ) ==
                  Brightness.light
              ? Colors.black
              : Colors.white,
        ),
        width: 48,
        onTap: (color) => showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Text(localize.selectAccent),
              content: SingleChildScrollView(
                child: ColorPicker(
                  color: pickerColor,
                  onColorChanged: (color) => pickerColor = color,
                  pickersEnabled: const {
                    ColorPickerType.both: false,
                    ColorPickerType.primary: false,
                    ColorPickerType.accent: false,
                    ColorPickerType.bw: false,
                    ColorPickerType.custom: false,
                    ColorPickerType.customSecondary: false,
                    ColorPickerType.wheel: true,
                  },
                  enableShadesSelection: false,
                  enableTooltips: false,
                  showColorCode: true,
                  colorCodeHasColor: true,
                ),
              ),
              actions: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(localize.cancel),
                ),
                FilledButton.icon(
                  onPressed: () {
                    config.appearance.accentColor = pickerColor;
                    Navigator.pop(context);
                  },
                  label: Text(localize.save),
                  icon: const Icon(Icons.save),
                ),
              ],
            );
          },
        ),
      ),
    );
    return Padding(
      padding:
          Theme.of(context).listTileTheme.contentPadding ?? EdgeInsets.all(0),
      child: Wrap(spacing: 8, runSpacing: 4, children: colorCircles),
    );
  }
}

class ColorCircleIcon extends StatelessWidget {
  const ColorCircleIcon({super.key, required this.color, required this.config});
  final Config config;
  final Color color;
  @override
  Widget build(BuildContext context) {
    if ((color == tcColorDark || color == tcColorLight) &&
        color == config.appearance.accentColor) {
      return SvgPicture.asset(
        "icons/raw_icon.svg",
        width: 18,
        color: ThemeData.estimateBrightnessForColor(color) == Brightness.light
            ? Colors.black
            : Colors.white,
      );
    }
    if (color == config.appearance.accentColor) {
      return Icon(
        Icons.check,
        color: ThemeData.estimateBrightnessForColor(color) == Brightness.light
            ? Colors.black
            : Colors.white,
      );
    }
    return const SizedBox(height: 0);
  }
}
