import 'package:flutter/material.dart';
import 'data.dart';
import 'store.dart';
import 'ui.dart';
import 'screens_map.dart';
import 'screens_misc.dart';
import 'screens_tools.dart';

class DatabaseHubScreen extends StatelessWidget {
  final AppStore store;
  const DatabaseHubScreen({super.key, required this.store});
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SunsetHero(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                Text('Database',
                    style:
                        TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                SizedBox(height: 6),
                Text(
                    'A growing GTA VI database for vehicles, weapons, characters, missions, locations and collectibles.',
                    style: TextStyle(color: Colors.white70)),
              ])),
          const SizedBox(height: 16),
          NavRow(
              icon: Icons.directions_car,
              title: 'Vehicles',
              sub: '34 entries from taishgaming.com — pickups, cars, bikes, boats, planes',
              onTap: () => push(context, VehiclesScreen(store: store))),
          NavRow(
              icon: Icons.gps_fixed,
              title: 'Weapons',
              sub: '48 entries from taishgaming.com, with evidence',
              iconColor: kPurple,
              onTap: () => push(context, WeaponsScreen(store: store))),
          NavRow(
              icon: Icons.people,
              title: 'Characters',
              sub: '8 characters, allies & factions',
              onTap: () => push(context, const CharactersScreen())),
          NavRow(
              icon: Icons.flag,
              title: 'Missions',
              sub: 'Story, side & activities (est.)',
              iconColor: kPurple),
          NavRow(
              icon: Icons.place,
              title: 'Locations',
              sub: '18 locations in Leonida',
              onTap: () => push(context, const LocationDetailScreen())),
          NavRow(
              icon: Icons.diamond,
              title: 'Collectibles',
              sub: 'Hidden items, stunts, easter eggs',
              iconColor: kPurple),
          const SectionTitle('More'),
          NavRow(
              icon: Icons.menu_book,
              title: 'Guides',
              sub: 'Beginner, money, vehicles & first-session guides',
              onTap: () => push(context, const GuidesScreen())),
          NavRow(
              icon: Icons.public,
              title: 'Leonida World',
              sub: 'Wildlife, radio & regions',
              iconColor: kPurple,
              onTap: () => push(context, const LeonidaWorldScreen())),
        ],
      );
}

class VehiclesScreen extends StatelessWidget {
  final AppStore store;
  const VehiclesScreen({super.key, required this.store});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Vehicle Catalogue', actions: [
          IconButton(
              icon: const Icon(Icons.compare_arrows),
              tooltip: 'Compare',
              onPressed: () => push(context, const CompareScreen())),
        ]),
        body: AnimatedBuilder(
          animation: store,
          builder: (context, _) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('All known and estimated vehicles in GTA VI.',
                  style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 10),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final c in vehicleClasses.take(5))
                  Chip(
                      label: Text(c, style: const TextStyle(fontSize: 12)),
                      backgroundColor: kCard),
              ]),
              const SizedBox(height: 12),
              for (final v in vehicles)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: DCard(
                    onTap: () =>
                        push(context, VehicleDetailScreen(vehicle: v, store: store)),
                    child: Row(children: [
                      Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                              color: kCard2,
                              borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.directions_car,
                              color: kCoral, size: 24)),
                      const SizedBox(width: 12),
                      Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                            Text(v.name,
                                style:
                                    Theme.of(context).textTheme.titleMedium),
                            Text(
                                '${v.cls} • ${v.priceLabel}${v.example ? ' • Example entry' : ''}',
                                style: Theme.of(context).textTheme.bodySmall),
                            Text('Source: ${v.source} • Estimated',
                                style: Theme.of(context).textTheme.bodySmall),
                          ])),
                      FavButton(id: 'vehicle:${v.name}', store: store),
                    ]),
                  ),
                ),
              Text('Showing ${vehicles.length} entries pulled from taishgaming.com guides — the site lists 30 in its stats and its guides name more; the full database list is JavaScript-rendered on the site.',
                  style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      );
}

class VehicleDetailScreen extends StatelessWidget {
  final Vehicle vehicle;
  final AppStore store;
  const VehicleDetailScreen(
      {super.key, required this.vehicle, required this.store});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Vehicle Detail', actions: [
          AnimatedBuilder(
              animation: store,
              builder: (context, _) =>
                  FavButton(id: 'vehicle:${vehicle.name}', store: store)),
        ]),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          SunsetHero(
              height: 170,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(vehicle.name,
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.w800)),
                    Text('${vehicle.cls} • (Est.) GTA VI / Leonida',
                        style: const TextStyle(color: Colors.white70)),
                  ])),
          const SectionTitle('Overview'),
          Text(
              vehicle.example
                  ? 'Example entry from the design mockups, kept as a labelled example for v1.'
                  : 'Listed in the Taish Gaming vehicle database, with evidence as shown on taishgaming.com.',
              style: Theme.of(context).textTheme.bodyMedium),
          const SectionTitle('Specs'),
          Row(children: [
            _spec(context, Icons.directions_car, 'Class', vehicle.cls),
            _spec(context, Icons.settings, 'Drive', vehicle.drive),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            _spec(context, Icons.speed, 'Top Speed', 'Unknown'),
            _spec(context, Icons.event_seat, 'Seats', vehicle.seats == 0 ? 'Not listed' : '${vehicle.seats}'),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            _spec(context, Icons.attach_money, 'Price', vehicle.priceLabel),
            _spec(context, Icons.verified, 'Status', 'Estimated'),
          ]),
          const SectionTitle('Source & Evidence'),
          NavRow(
              icon: Icons.play_circle_outline,
              title: vehicle.source,
              sub: 'Reviewed evidence, as listed on the site'),
          const SizedBox(height: 8),
          GradButton('Add to Garage',
              icon: Icons.garage,
              onTap: () {
                store.addToGarage(vehicle.name);
                push(context, GarageScreen(store: store));
              }),
        ]),
      );

  Widget _spec(BuildContext context, IconData icon, String k, String v) =>
      Expanded(
        child: DCard(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              Icon(icon, color: kPurple, size: 20),
              const SizedBox(height: 6),
              Text(k, style: Theme.of(context).textTheme.bodySmall),
              Text(v,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ])),
      );
}

class CompareScreen extends StatelessWidget {
  const CompareScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final a = vehicles[0], b = vehicles[2];
    Widget row(String k, String va, String vb) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(children: [
            SizedBox(width: 86, child: Text(k, style: const TextStyle(color: kMuted))),
            Expanded(child: Text(va)),
            Expanded(child: Text(vb)),
          ]),
        );
    return Scaffold(
      appBar: backBar(context, 'Vehicle Comparison'),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Row(children: [
          Expanded(
              child: DCard(
                  child: Column(children: [
            const Icon(Icons.directions_car, color: kCoral, size: 30),
            const SizedBox(height: 8),
            Text(a.name, textAlign: TextAlign.center),
            Text(a.priceLabel, style: const TextStyle(color: kMuted, fontSize: 12)),
          ]))),
          const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Text('VS', style: TextStyle(fontWeight: FontWeight.w800))),
          Expanded(
              child: DCard(
                  child: Column(children: [
            const Icon(Icons.directions_car, color: kPurple, size: 30),
            const SizedBox(height: 8),
            Text(b.name, textAlign: TextAlign.center),
            Text(b.priceLabel, style: const TextStyle(color: kMuted, fontSize: 12)),
          ]))),
        ]),
        const SectionTitle('Spec Comparison'),
        DCard(
            child: Column(children: [
          row('Class', a.cls, b.cls),
          row('Drive', a.drive, b.drive),
          row('Top Speed', 'Unknown', 'Unknown'),
          row('Seats', a.seats == 0 ? 'Not listed' : '${a.seats}', b.seats == 0 ? 'Not listed' : '${b.seats}'),
          row('Price (site)', a.priceLabel, b.priceLabel),
        ])),
        const SizedBox(height: 12),
        Text(
            'Fields are marked "Unknown" where there is no reliable, reviewed evidence yet. Values update as new footage or in-game data becomes available.',
            style: Theme.of(context).textTheme.bodySmall),
      ]),
    );
  }
}

class WeaponsScreen extends StatelessWidget {
  final AppStore store;
  const WeaponsScreen({super.key, required this.store});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Weapons Database'),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Text(
              'Catalogue of weapons in GTA VI (Leonida). 48 entries pulled from taishgaming.com — the site lists 56.',
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final t in weaponTypes)
              Chip(label: Text(t, style: const TextStyle(fontSize: 12)), backgroundColor: kCard),
          ]),
          const SizedBox(height: 14),
          for (final w in weapons)
            NavRow(
                icon: Icons.gps_fixed,
                title: w.name,
                sub: '${w.type} • ${w.status}${w.example ? ' • Example entry' : ''}',
                iconColor: kPurple,
                onTap: () => push(context, WeaponDetailScreen(weapon: w, store: store))),
          Text('Showing ${weapons.length} of the site\'s 56 weapons — pulled from taishgaming.com; the full list is JavaScript-rendered on the site.',
              style: Theme.of(context).textTheme.bodySmall),
        ]),
      );
}

class WeaponDetailScreen extends StatelessWidget {
  final Weapon weapon;
  final AppStore store;
  const WeaponDetailScreen({super.key, required this.weapon, required this.store});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Weapon Detail', actions: [
          AnimatedBuilder(
              animation: store,
              builder: (context, _) =>
                  FavButton(id: 'weapon:${weapon.name}', store: store)),
        ]),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          SunsetHero(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                const Icon(Icons.gps_fixed, color: Colors.white, size: 28),
                const SizedBox(height: 10),
                Text(weapon.name,
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.w800)),
                Text('${weapon.type} • (GTA VI / Leonida) — as listed on taishgaming.com',
                    style: const TextStyle(color: Colors.white70)),
              ])),
          const SectionTitle('Details'),
          NavRow(icon: Icons.category, title: 'Category', sub: weapon.type),
          NavRow(
              icon: Icons.verified,
              title: 'Status',
              sub: weapon.status,
              iconColor: kPurple),
          NavRow(icon: Icons.info_outline, title: 'Stats', sub: 'Damage and range unknown'),
          const SectionTitle('Notes'),
          Text(
              '• Status on taishgaming.com: ${weapon.status}.\n• Magazine size and damage are unknown unless the site lists them.\n• Final in-game stats may differ from estimates.',
              style: Theme.of(context).textTheme.bodyMedium),
        ]),
      );
}

class CharactersScreen extends StatelessWidget {
  const CharactersScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Characters'),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Text('Known characters for GTA VI — 8 in the site database.',
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 14),
          for (final c in characters)
            NavRow(
                icon: Icons.person,
                title: c.name,
                sub: c.role,
                iconColor: c.role == 'Protagonist' ? kCoral : kPurple,
                onTap: () => push(context, CharacterProfileScreen(character: c))),
        ]),
      );
}

class CharacterProfileScreen extends StatelessWidget {
  final GameCharacter character;
  const CharacterProfileScreen({super.key, required this.character});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Character Profile'),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          SunsetHero(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                const Icon(Icons.person, color: Colors.white, size: 30),
                const SizedBox(height: 10),
                Text(character.name,
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.w800)),
                Text(character.role,
                    style: const TextStyle(color: Colors.white70)),
              ])),
          const SectionTitle('Overview'),
          Text(character.desc, style: Theme.of(context).textTheme.bodyMedium),
          const SectionTitle('Details'),
          NavRow(icon: Icons.badge, title: 'Role', sub: character.role),
          if (character.name == 'Lucia Caminos') ...[
            NavRow(
                icon: Icons.place,
                title: 'Origin',
                sub: 'Leonida (Vice City)',
                iconColor: kPurple),
            NavRow(
                icon: Icons.people,
                title: 'Affiliation',
                sub: 'Jason Duval'),
            NavRow(
                icon: Icons.play_circle_outline,
                title: 'First Shown',
                sub: 'Official Trailer 1 (Dec 2023)',
                iconColor: kPurple),
          ],
        ]),
      );
}
