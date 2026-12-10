import 'package:flutter/material.dart';
import 'data.dart';
import 'ui.dart';

/// Simplified bundled map for v1: a stylised static panel with the site's
/// regions. Clearly labelled as a fan-made community reconstruction.
class MapScreen extends StatelessWidget {
  const MapScreen({super.key});
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Leonida Map', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text("Explore Leonida's cities, keys, wetlands and more.",
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 14),
          Container(
            height: 300,
            decoration: BoxDecoration(
                gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF123B4F), Color(0xFF1D5C46), Color(0xFF123B4F)]),
                borderRadius: BorderRadius.circular(18)),
            child: Stack(children: [
              const Positioned(
                  top: 12,
                  right: 14,
                  child: Icon(Icons.north, color: Colors.white70, size: 20)),
              _pin(context, 'Mount Kalaga', 0.30, 0.12),
              _pin(context, 'Port Gellhorn', 0.58, 0.30),
              _pin(context, 'Vice City', 0.42, 0.48),
              _pin(context, 'Ambrosia', 0.24, 0.58),
              _pin(context, 'Grassrivers', 0.55, 0.68),
              _pin(context, 'Leonida Keys', 0.38, 0.84),
            ]),
          ),
          const SizedBox(height: 10),
          Text(
              'Fan-made community reconstruction — not official. Pin and place totals are shown as they appear on taishgaming.com.',
              style: Theme.of(context).textTheme.bodySmall),
          const SectionTitle('Regions'),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final r in regions)
              ActionChip(
                  avatar: const Icon(Icons.place, size: 16, color: kCoral),
                  label: Text(r),
                  backgroundColor: kCard,
                  onPressed: () => push(context, const LocationDetailScreen())),
          ]),
          const SectionTitle('Leonida World'),
          NavRow(
              icon: Icons.public,
              title: 'Leonida World',
              sub: 'Wildlife, radio stations and the regions of Leonida',
              iconColor: kPurple,
              onTap: () => push(context, const LeonidaWorldScreen())),
          NavRow(
              icon: Icons.place,
              title: 'Vice City',
              sub: 'Major City • Leonida',
              onTap: () => push(context, const LocationDetailScreen())),
        ],
      );

  Widget _pin(BuildContext context, String label, double dx, double dy) =>
      Positioned(
        left: dx * 320,
        top: dy * 260,
        child: GestureDetector(
          onTap: () => push(context, const LocationDetailScreen()),
          child: Column(children: [
            const Icon(Icons.place, color: kCoral, size: 24),
            Text(label,
                style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: Colors.white)),
          ]),
        ),
      );
}

class LocationDetailScreen extends StatelessWidget {
  const LocationDetailScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Location Detail'),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          SunsetHero(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                Icon(Icons.place, color: Colors.white, size: 28),
                SizedBox(height: 10),
                Text('Vice City',
                    style:
                        TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                SizedBox(height: 4),
                Text('Major City • Leonida',
                    style: TextStyle(color: Colors.white70)),
              ])),
          const SizedBox(height: 16),
          Text(
              "Leonida's flagship city and cultural hub, known for its beaches, nightlife, high-rises and vibrant street life. Vice City appears to be a major setting in GTA VI, based on trailer footage, screenshots and promotional material.",
              style: Theme.of(context).textTheme.bodyMedium),
          const SectionTitle('Details'),
          _detail(context, Icons.place, 'Region', 'Southeast Leonida'),
          _detail(context, Icons.layers, 'Type', 'Major City'),
          _detail(context, Icons.image, 'Evidence',
              'Trailers, screenshots, artwork'),
          _detail(context, Icons.info_outline, 'Status',
              'Estimated (not officially confirmed)'),
          const SectionTitle('Evidence & Sources'),
          NavRow(
              icon: Icons.play_circle_outline,
              title: 'Trailer 1 (0:24 – 0:31)',
              sub: 'Beachfront, skyline and boardwalk area'),
          NavRow(
              icon: Icons.image,
              title: 'Screenshot (Promo)',
              sub: 'Vice City streets and buildings',
              iconColor: kPurple),
        ]),
      );

  Widget _detail(BuildContext context, IconData icon, String k, String v) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: DCard(
            child: Row(children: [
          Icon(icon, color: kPurple, size: 20),
          const SizedBox(width: 12),
          SizedBox(
              width: 80,
              child:
                  Text(k, style: Theme.of(context).textTheme.bodySmall)),
          Expanded(child: Text(v)),
        ])),
      );
}

class LeonidaWorldScreen extends StatelessWidget {
  const LeonidaWorldScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Leonida World'),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Text('Explore the world of GTA VI, from wildlife and radio to its regions.',
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 16),
          NavRow(
              icon: Icons.pets,
              title: 'Wildlife',
              sub: 'Animals, habitats and sightings across Leonida'),
          NavRow(
              icon: Icons.radio,
              title: 'Radio',
              sub: 'Stations, music and shows',
              iconColor: kPurple),
          NavRow(
              icon: Icons.place,
              title: 'Regions',
              sub: 'Cities, counties and key areas — 18 locations',
              onTap: () => push(context, const LocationDetailScreen())),
          const SectionTitle('Regions'),
          for (final r in regions)
            NavRow(
                icon: Icons.map,
                title: r,
                iconColor: kPurple,
                onTap: () => push(context, const LocationDetailScreen())),
          NavRow(
              icon: Icons.map,
              title: 'Open the Map',
              sub: 'Community pins across all regions, as shown on the site',
              onTap: () => push(context, const MapScreen())),
        ]),
      );
}
