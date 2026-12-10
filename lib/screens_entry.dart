import 'package:flutter/material.dart';
import 'data.dart';
import 'store.dart';
import 'ui.dart';
import 'screens_db.dart';
import 'screens_map.dart';
import 'screens_misc.dart';
import 'main.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        body: SunsetHero(
          height: double.infinity,
          child: SafeArea(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                tLogo(size: 34),
                const SizedBox(width: 10),
                const Text('Taish Gaming',
                    style:
                        TextStyle(fontWeight: FontWeight.w800, fontSize: 20)),
              ]),
              const Spacer(),
              const Text('TAISHGAMING.COM',
                  style: TextStyle(
                      letterSpacing: 2, fontSize: 12, color: Colors.white70)),
              const SizedBox(height: 8),
              const Text('The Unofficial GTA VI Fan Companion',
                  style: TextStyle(
                      fontSize: 30, fontWeight: FontWeight.w900, height: 1.15)),
              const SizedBox(height: 14),
              const Text('Vehicles • Weapons • Map • Guides • Tools',
                  style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 22),
              GradButton('Get Started',
                  icon: Icons.arrow_forward,
                  onTap: () => push(
                      context,
                      OnboardingScreen(
                          onDone: () => openShell(context)))),
              const SizedBox(height: 16),
              const Text(disclaimer,
                  style: TextStyle(color: Colors.white70, fontSize: 11.5)),
            ]),
          ),
        ),
      );
}

void openShell(BuildContext context) => Navigator.pushAndRemoveUntil(context,
    MaterialPageRoute(builder: (_) => const Shell()), (_) => false);

class OnboardingScreen extends StatelessWidget {
  final VoidCallback onDone;
  const OnboardingScreen({super.key, required this.onDone});
  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                          onPressed: onDone,
                          child: const Text('Skip',
                              style: TextStyle(color: kMuted)))),
                  const Text('Explore Leonida Like a Pro',
                      style:
                          TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Text(
                      'A complete fan companion for GTA VI, with databases, a community map, guides and powerful tools.',
                      style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 22),
                  NavRow(
                      icon: Icons.directions_car,
                      title: 'In-Game Databases',
                      sub: 'Vehicles, weapons, characters and more',
                      onTap: onDone),
                  NavRow(
                      icon: Icons.map,
                      title: 'Interactive Map',
                      sub: 'Explore Leonida with community estimates',
                      iconColor: kPurple,
                      onTap: onDone),
                  NavRow(
                      icon: Icons.menu_book,
                      title: 'Guides & Tools',
                      sub: 'Missions, collectables and calculators',
                      onTap: onDone),
                  const Spacer(),
                  GradButton('Create an Account',
                      onTap: () => push(context, const GuestWelcomeScreen())),
                  const SizedBox(height: 10),
                  Center(
                      child: TextButton(
                          onPressed: onDone,
                          child: const Text('Continue as Guest',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600)))),
                ]),
          ),
        ),
      );
}

/// Guest entry — keeps the design's sign-in screen look, but v1 has no
/// accounts: the only action is Continue as Guest.
class GuestWelcomeScreen extends StatelessWidget {
  const GuestWelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Welcome'),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          SunsetHero(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                Text('Welcome to Taish Gaming',
                    style:
                        TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                SizedBox(height: 6),
                Text(
                    'Your favourites, garage plans and completion progress are saved on this device — no account needed.',
                    style: TextStyle(color: Colors.white70)),
              ])),
          const SizedBox(height: 20),
          GradButton('Continue as Guest',
              icon: Icons.arrow_forward, onTap: () => openShell(context)),
          const SizedBox(height: 14),
          Text(
              'Sign-in and sync are not part of this version. Everything works offline, on-device.',
              style: Theme.of(context).textTheme.bodySmall),
          disclaimerFooter(),
        ]),
      );
}

class HomeScreen extends StatelessWidget {
  final AppStore store;
  const HomeScreen({super.key, required this.store});
  @override
  Widget build(BuildContext context) {
    Widget quick(IconData icon, String label, VoidCallback tap, Color c) =>
        Expanded(
          child: DCard(
            onTap: tap,
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Column(children: [
              Icon(icon, color: c, size: 26),
              const SizedBox(height: 6),
              Text(label, style: const TextStyle(fontSize: 12.5)),
            ]),
          ),
        );
    return ListView(padding: const EdgeInsets.all(16), children: [
      SunsetHero(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Welcome to Taish Gaming',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            const Text('Your GTA VI fan companion for Leonida.',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 12),
            Wrap(spacing: 8, children: [
              _stat('34', 'Vehicles'),
              _stat('48', 'Weapons'),
              _stat('8', 'Characters'),
              _stat('18', 'Locations'),
            ]),
          ])),
      const SectionTitle('Quick Links'),
      Row(children: [
        quick(Icons.directions_car, 'Vehicles',
            () => push(context, VehiclesScreen(store: store)), kCoral),
        const SizedBox(width: 10),
        quick(Icons.gps_fixed, 'Weapons',
            () => push(context, WeaponsScreen(store: store)), kPurple),
        const SizedBox(width: 10),
        quick(Icons.people, 'Characters',
            () => push(context, const CharactersScreen()), kCoral),
        const SizedBox(width: 10),
        quick(Icons.map, 'Map', () => push(context, const MapScreen()),
            kPurple),
      ]),
      const SectionTitle('Latest News'),
      for (final a in articles.take(2))
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: DCard(
              onTap: () => push(context, ArticleScreen(article: a)),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(a.cat.toUpperCase(),
                        style: const TextStyle(
                            color: kCoral,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1)),
                    const SizedBox(height: 5),
                    Text(a.title,
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 5),
                    Text('${a.date} • ${a.read}',
                        style: Theme.of(context).textTheme.bodySmall),
                  ])),
        ),
      const SectionTitle('Explore the Leonida Map'),
      DCard(
          onTap: () => push(context, const MapScreen()),
          child: Row(children: [
            const Icon(Icons.map, color: kPurple, size: 26),
            const SizedBox(width: 12),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text('Leonida Map',
                      style: Theme.of(context).textTheme.titleMedium),
                  Text('Locations, regions, POIs and community estimates.',
                      style: Theme.of(context).textTheme.bodySmall),
                ])),
            const Icon(Icons.chevron_right, color: kMuted),
          ])),
      const SectionTitle('Guides'),
      NavRow(
          icon: Icons.menu_book,
          title: 'Guides & Locations',
          sub: 'Beginner, money, vehicles & first-session guides',
          onTap: () => push(context, const GuidesScreen())),
      disclaimerFooter(),
    ]);
  }

  Widget _stat(String n, String label) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
            color: Colors.black26, borderRadius: BorderRadius.circular(999)),
        child: Text('$n $label',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
      );
}
