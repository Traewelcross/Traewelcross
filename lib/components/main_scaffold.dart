import 'package:material_ui/material_ui.dart';
import 'package:snowfall_or_anythings/snowfall_or_anythings.dart';
import 'package:traewelcross/config/config.dart';
import 'package:traewelcross/utils/shared.dart';
import 'package:watch_it/watch_it.dart';

class MainScaffold extends WatchingWidget {
  const MainScaffold({
    super.key,
    required this.title,
    this.actions,
    this.bottomNavigationBar,
    required this.body,
    this.backButton,
    this.floatingActionButton,
    this.extendBody = false,
  });
  final Widget title;
  final List<Widget>? actions;
  final Widget? bottomNavigationBar;
  final Widget body;
  final bool? backButton;
  final bool extendBody;
  final Widget? floatingActionButton;
  @override
  Widget build(BuildContext context) {
    final christmas = getIt<Config>().christmas;
    final jollyLevel = watchPropertyValue((Config c) => c.christmas.jollyLevel);
    return Scaffold(
      extendBody: extendBody,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Stack(
          children: [
            AppBar(
              title: title,
              actions: actions,
              centerTitle: true,
              animateColor: true,
              automaticallyImplyLeading: backButton ?? true,
              backgroundColor: Color.alphaBlend(
                Theme.of(context).colorScheme.primary.withValues(alpha: .02),
                Theme.of(context).colorScheme.surface,
              ),
              titleTextStyle: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Theme.of(context).colorScheme.onSurface,
                fontFamily: "SUSE",
              ),
            ),
            if (christmas.active && (jollyLevel == .regularJolly ||
                jollyLevel == .superJolly))
              Positioned.fill(
                child: SnowfallOrAnythings(
                  particleType: .snowflake,
                  numberOfParticles: 8,
                  maxFps: 35,
                  particleSpeed: 0,
                ),
              ),
          ],
        ),
      ),
      backgroundColor: Color.alphaBlend(
        Theme.of(context).colorScheme.primary.withValues(alpha: .02),
        Theme.of(context).colorScheme.surface,
      ),
      bottomNavigationBar: bottomNavigationBar,
      body: SafeArea(
        bottom: !extendBody,
        child: Stack(
          children: [
            if (christmas.active && jollyLevel == .superJolly)
              Positioned.fill(
                child: SnowfallOrAnythings(
                  particleType: .snowflake,
                  numberOfParticles: 30,
                  maxFps: 35,
                  particleSpeed: 0,
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: body,
            ),
          ],
        ),
      ),
      floatingActionButton: floatingActionButton,
    );
  }
}
