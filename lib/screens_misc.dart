import 'package:flutter/material.dart';
import 'data.dart';
import 'store.dart';
import 'ui.dart';
import 'screens_db.dart';
import 'screens_map.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'News Feed'),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Text('The latest GTA VI news, analysis and updates from Taish Gaming.',
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 14),
          for (final a in articles)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: DCard(
                  onTap: () => push(context, ArticleScreen(article: a)),
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                                color: kCard2,
                                borderRadius: BorderRadius.circular(12)),
                            child: const Icon(Icons.article,
                                color: kCoral, size: 24)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                              Text(a.cat,
                                  style: const TextStyle(
                                      color: kPurple,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700)),
                              const SizedBox(height: 3),
                              Text(a.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium),
                              const SizedBox(height: 3),
                              Text('${a.date} • ${a.read}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall),
                            ])),
                      ])),
            ),
        ]),
      );
}

class ArticleScreen extends StatelessWidget {
  final Article article;
  const ArticleScreen({super.key, required this.article});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Article'),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Text(article.cat,
              style: const TextStyle(
                  color: kCoral, fontWeight: FontWeight.w700, fontSize: 12)),
          const SizedBox(height: 6),
          Text(article.title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text('${article.date} • ${article.read} • By Taish Gaming Team',
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 16),
          SunsetHero(height: 140, child: const SizedBox.expand()),
          const SizedBox(height: 16),
          Text(article.body, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 20),
          GradButton('Browse the Vehicle Database',
              icon: Icons.directions_car, onTap: () {
            final s = AppStore()..load();
            push(context, VehiclesScreen(store: s));
          }),
        ]),
      );
}

class GuidesScreen extends StatelessWidget {
  const GuidesScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Guides'),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          for (final g in guides)
            NavRow(
                icon: Icons.menu_book,
                title: g.title,
                sub: g.sub,
                onTap: () => push(context, GuideDetailScreen(guide: g))),
        ]),
      );
}

class GuideDetailScreen extends StatelessWidget {
  final Guide guide;
  const GuideDetailScreen({super.key, required this.guide});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Guide'),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Text(guide.title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(
              'Updated 2026 • Spoiler-light, and grounded in what the site has verified so far.',
              style: Theme.of(context).textTheme.bodySmall),
          const SectionTitle('Steps'),
          for (var i = 0; i < guide.steps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: DCard(
                  child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    CircleAvatar(
                        radius: 13,
                        backgroundColor: kCoral,
                        child: Text('${i + 1}',
                            style: const TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w700))),
                    const SizedBox(width: 12),
                    Expanded(child: Text(guide.steps[i])),
                  ])),
            ),
          GradButton('Open the Leonida Map',
              icon: Icons.map,
              onTap: () => push(context, const MapScreen())),
        ]),
      );
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String q = '';
  String cat = 'All';

  List<(String, String, IconData, VoidCallback)> _all(BuildContext context) => [
        for (final v in vehicles)
          (
            v.name,
            'Vehicles',
            Icons.directions_car,
            () => push(context,
                VehicleDetailScreen(vehicle: v, store: AppStore()..load()))
          ),
        for (final w in weapons)
          (
            w.name,
            'Weapons',
            Icons.gps_fixed,
            () => push(
                context, WeaponDetailScreen(weapon: w, store: AppStore()..load()))
          ),
        for (final c in characters)
          (
            c.name,
            'Characters',
            Icons.person,
            () => push(context, CharacterProfileScreen(character: c))
          ),
        for (final r in regions)
          (
            r,
            'Locations',
            Icons.place,
            () => push(context, const LocationDetailScreen())
          ),
        for (final a in articles)
          (a.title, 'News', Icons.article, () => push(context, ArticleScreen(article: a))),
      ];

  @override
  Widget build(BuildContext context) {
    final results = _all(context)
        .where((e) =>
            (cat == 'All' || e.$2 == cat) &&
            e.$1.toLowerCase().contains(q.toLowerCase()))
        .toList();
    return Scaffold(
      appBar: backBar(context, 'Search'),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        TextField(
          autofocus: true,
          onChanged: (v) => setState(() => q = v),
          decoration: InputDecoration(
              hintText: 'Search vehicles, weapons, characters…',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: kCard,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none)),
        ),
        const SizedBox(height: 12),
        Wrap(spacing: 8, children: [
          for (final c in ['All', 'Vehicles', 'Weapons', 'Characters', 'Locations', 'News'])
            ChoiceChip(
                label: Text(c),
                selected: cat == c,
                selectedColor: kCoral,
                backgroundColor: kCard,
                onSelected: (_) => setState(() => cat = c)),
        ]),
        const SizedBox(height: 8),
        Text('${results.length} results',
            style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 8),
        for (final r in results)
          NavRow(icon: r.$3, title: r.$1, sub: r.$2, onTap: r.$4),
      ]),
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Notifications'),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Text('Local updates list for this version — push notifications arrive in a later phase.',
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 14),
          for (final n in appNotifications)
            NavRow(
                icon: Icons.notifications,
                title: n.title,
                sub: '${n.body} • ${n.when}',
                iconColor: kPurple),
          Text('Notification preferences live in Profile → Settings.',
              style: Theme.of(context).textTheme.bodySmall),
        ]),
      );
}

class ProfileScreen extends StatelessWidget {
  final AppStore store;
  const ProfileScreen({super.key, required this.store});
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: store,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SunsetHero(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Row(children: const [
                    CircleAvatar(
                        radius: 26,
                        backgroundColor: kCard,
                        child: Icon(Icons.person, color: Colors.white, size: 28)),
                    SizedBox(width: 14),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('PlayerOne',
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.w800)),
                          Text('LEVEL 37 • Guest (on-device)',
                              style: TextStyle(color: Colors.white70, fontSize: 12)),
                        ]),
                  ]),
                  const SizedBox(height: 14),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('34 Vehicles', style: TextStyle(fontSize: 12)),
                        Text('18 Locations', style: TextStyle(fontSize: 12)),
                        Text('Guides & Tools', style: TextStyle(fontSize: 12)),
                      ]),
                ])),
            const SectionTitle('My Favourites'),
            NavRow(
                icon: Icons.favorite,
                title: 'Favourites',
                sub: store.favourites.isEmpty
                    ? 'Nothing saved yet — tap a heart to save'
                    : '${store.favourites.length} saved on this device',
                onTap: () => push(context, FavouritesScreen(store: store))),
            const SectionTitle('Settings'),
            NavRow(
                icon: Icons.person_outline,
                title: 'Account',
                sub: 'Guest mode — profile stored on this device',
                onTap: () => push(context, SettingsScreen(store: store))),
            NavRow(
                icon: Icons.notifications_none,
                title: 'Notifications',
                sub: 'News, updates and alerts',
                iconColor: kPurple,
                onTap: () => push(context, const NotificationsScreen())),
            NavRow(
                icon: Icons.visibility_off,
                title: 'Spoiler Controls',
                sub: 'Manage story and content spoilers',
                onTap: () => push(context, SettingsScreen(store: store))),
            NavRow(
                icon: Icons.dark_mode,
                title: 'Appearance',
                sub: 'Theme, accent colour and display',
                iconColor: kPurple,
                onTap: () => push(context, SettingsScreen(store: store))),
            NavRow(
                icon: Icons.bookmark_border,
                title: 'Saved Content',
                sub: 'Your bookmarked vehicles, locations and guides',
                onTap: () => push(context, FavouritesScreen(store: store))),
            NavRow(
                icon: Icons.help_outline,
                title: 'Help & Support',
                sub: 'FAQs, contact us and app feedback',
                iconColor: kPurple,
                onTap: () => push(context, SettingsScreen(store: store))),
            disclaimerFooter(),
          ],
        ),
      );
}

class FavouritesScreen extends StatelessWidget {
  final AppStore store;
  const FavouritesScreen({super.key, required this.store});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Favourites'),
        body: AnimatedBuilder(
          animation: store,
          builder: (context, _) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Your saved vehicles, weapons, places and guides in one place — stored on this device.',
                  style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 14),
              if (store.favourites.isEmpty)
                Text('Nothing saved yet. Tap the heart on a vehicle or weapon to save it here.',
                    style: Theme.of(context).textTheme.bodyMedium),
              for (final id in store.favourites)
                NavRow(
                    icon: id.startsWith('weapon')
                        ? Icons.gps_fixed
                        : Icons.directions_car,
                    title: id.split(':').last,
                    sub: id.startsWith('weapon') ? 'Weapon' : 'Vehicle',
                    iconColor: kPurple,
                    onTap: () => store.toggleFav(id)),
              const SizedBox(height: 8),
              Text('Tap a favourite to remove it.',
                  style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      );
}

class SettingsScreen extends StatefulWidget {
  final AppStore store;
  const SettingsScreen({super.key, required this.store});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool spoilersOff = false;
  bool notifOn = true;
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Settings'),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          NavRow(
              icon: Icons.person_outline,
              title: 'Account',
              sub: 'Guest mode — no sign-in in this version'),
          DCard(
              child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  secondary: const Icon(Icons.visibility_off, color: kCoral),
                  title: const Text('Spoiler Controls'),
                  subtitle: const Text('Hide story and content spoilers'),
                  value: spoilersOff,
                  onChanged: (v) => setState(() => spoilersOff = v))),
          const SizedBox(height: 10),
          DCard(
              child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  secondary: const Icon(Icons.notifications_none, color: kPurple),
                  title: const Text('Notifications'),
                  subtitle: const Text('News, database and map updates'),
                  value: notifOn,
                  onChanged: (v) => setState(() => notifOn = v))),
          const SizedBox(height: 10),
          NavRow(
              icon: Icons.settings,
              title: 'App Preferences',
              sub: 'Theme, region and display',
              iconColor: kPurple),
          NavRow(
              icon: Icons.info_outline,
              title: 'About',
              sub: disclaimer),
          disclaimerFooter(),
        ]),
      );
}
