import 'package:flutter/material.dart';
import 'store.dart';
import 'ui.dart';
import 'screens_entry.dart';
import 'screens_map.dart';
import 'screens_db.dart';
import 'screens_tools.dart';
import 'screens_misc.dart';

void main() {
  runApp(const TaishApp());
}

class TaishApp extends StatelessWidget {
  const TaishApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Taish Gaming',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        home: const SplashScreen(),
      );
}

/// Main shell: 5 bottom tabs with flat Material icons —
/// Home | Map | Database | Tools | Profile.
class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int index = 0;
  final store = AppStore();

  @override
  void initState() {
    super.initState();
    store.load();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      HomeScreen(store: store),
      const MapScreen(),
      DatabaseHubScreen(store: store),
      ToolsDashboardScreen(store: store),
      ProfileScreen(store: store),
    ];
    return Scaffold(
      appBar: shellBar(context),
      body: IndexedStack(index: index, children: tabs),
      bottomNavigationBar: NavigationBar(
        backgroundColor: kCard,
        selectedIndex: index,
        indicatorColor: Colors.transparent,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined, color: kMuted),
              selectedIcon: Icon(Icons.home, color: kCoral),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.map_outlined, color: kMuted),
              selectedIcon: Icon(Icons.map, color: kCoral),
              label: 'Map'),
          NavigationDestination(
              icon: Icon(Icons.storage_outlined, color: kMuted),
              selectedIcon: Icon(Icons.storage, color: kCoral),
              label: 'Database'),
          NavigationDestination(
              icon: Icon(Icons.build_outlined, color: kMuted),
              selectedIcon: Icon(Icons.build, color: kCoral),
              label: 'Tools'),
          NavigationDestination(
              icon: Icon(Icons.person_outline, color: kMuted),
              selectedIcon: Icon(Icons.person, color: kCoral),
              label: 'Profile'),
        ],
      ),
    );
  }
}
