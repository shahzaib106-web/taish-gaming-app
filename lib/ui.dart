import 'package:flutter/material.dart';
import 'data.dart';
import 'store.dart';
import 'screens_misc.dart';

const kBg = Color(0xFF0B0B18);
const kCard = Color(0xFF17172B);
const kCard2 = Color(0xFF1F1F38);
const kCoral = Color(0xFFFF6B81);
const kPink = Color(0xFFFF2E9A);
const kPurple = Color(0xFFA855F7);
const kMuted = Color(0xFFB9B9D0);

const kGrad = LinearGradient(colors: [Color(0xFFFF7A8A), Color(0xFFFF2E7E)]);
const kSunset = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF3B1D5E), Color(0xFFB83280), Color(0xFFFF7A59)],
);

ThemeData buildTheme() => ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: kBg,
      colorScheme: const ColorScheme.dark(
          primary: kCoral, secondary: kPurple, surface: kCard),
      appBarTheme: const AppBarTheme(
          backgroundColor: kBg, elevation: 0, foregroundColor: Colors.white),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
            color: Colors.white, fontWeight: FontWeight.w800, fontSize: 26),
        titleLarge: TextStyle(
            color: Colors.white, fontWeight: FontWeight.w700, fontSize: 19),
        titleMedium: TextStyle(
            color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16),
        bodyMedium: TextStyle(color: Color(0xFFE4E4F0), fontSize: 14, height: 1.45),
        bodySmall: TextStyle(color: kMuted, fontSize: 12.5, height: 1.4),
      ),
      iconTheme: const IconThemeData(color: Colors.white, size: 22),
    );

/// Pink "T" logo treatment used across the app (flat vector shapes only).
Widget tLogo({double size = 30}) => Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
          gradient: kGrad, borderRadius: BorderRadius.all(Radius.circular(8))),
      alignment: Alignment.center,
      child: Text('T',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: size * 0.62)),
    );

Widget logoRow() => Row(mainAxisSize: MainAxisSize.min, children: [
      tLogo(size: 28),
      const SizedBox(width: 8),
      const Text('Taish Gaming',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.w800, fontSize: 17)),
    ]);

/// Standard app bar for main-shell screens: logo left, flat search + bell
/// Material icons right.
AppBar shellBar(BuildContext context) => AppBar(
      title: logoRow(),
      actions: [
        IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SearchScreen()))),
        IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const NotificationsScreen()))),
      ],
    );

AppBar backBar(BuildContext context, String title,
        {List<Widget> actions = const []}) =>
    AppBar(
      leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context)),
      title: Text(title,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
      actions: actions,
    );

class DCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  const DCard(
      {super.key,
      required this.child,
      this.onTap,
      this.padding = const EdgeInsets.all(14)});
  @override
  Widget build(BuildContext context) {
    final c = Container(
        padding: padding,
        decoration: BoxDecoration(
            color: kCard, borderRadius: BorderRadius.circular(16)),
        child: child);
    return onTap == null
        ? c
        : InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: c);
  }
}

class GradButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  const GradButton(this.label, {super.key, required this.onTap, this.icon});
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          decoration: BoxDecoration(
              gradient: kGrad, borderRadius: BorderRadius.circular(14)),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 8)
            ],
            Text(label,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 15)),
          ]),
        ),
      );
}

/// Vice City sunset gradient hero panel (gradient art only, no icons).
class SunsetHero extends StatelessWidget {
  final Widget child;
  final double? height;
  const SunsetHero({super.key, required this.child, this.height});
  @override
  Widget build(BuildContext context) => Container(
        height: height,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
            gradient: kSunset, borderRadius: BorderRadius.circular(18)),
        child: child,
      );
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 10),
        child: Text(text, style: Theme.of(context).textTheme.titleLarge),
      );
}

/// Row with a flat Material icon tile, title, subtitle and chevron.
class NavRow extends StatelessWidget {
  final IconData icon;
  final String title, sub;
  final VoidCallback? onTap;
  final Color iconColor;
  const NavRow(
      {super.key,
      required this.icon,
      required this.title,
      this.sub = '',
      this.onTap,
      this.iconColor = kCoral});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: DCard(
          onTap: onTap,
          child: Row(children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                  color: kCard2, borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(title,
                      style: Theme.of(context).textTheme.titleMedium),
                  if (sub.isNotEmpty)
                    Text(sub, style: Theme.of(context).textTheme.bodySmall),
                ])),
            const Icon(Icons.chevron_right, color: kMuted, size: 22),
          ]),
        ),
      );
}

class FavButton extends StatelessWidget {
  final String id;
  final AppStore store;
  const FavButton({super.key, required this.id, required this.store});
  @override
  Widget build(BuildContext context) => IconButton(
        icon: Icon(store.isFav(id) ? Icons.favorite : Icons.favorite_border,
            color: store.isFav(id) ? kCoral : Colors.white),
        onPressed: () => store.toggleFav(id),
      );
}

Widget disclaimerFooter() => const Padding(
      padding: EdgeInsets.symmetric(vertical: 22),
      child: Text('$disclaimer\ntaishgaming.com',
          textAlign: TextAlign.center,
          style: TextStyle(color: kMuted, fontSize: 11.5, height: 1.5)),
    );

void push(BuildContext context, Widget screen) =>
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
