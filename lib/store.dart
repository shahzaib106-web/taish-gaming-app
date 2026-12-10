import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data.dart';

/// On-device store (guest-only v1): favourites, completion progress and
/// garage contents persist locally via shared_preferences. No accounts,
/// no backend, no sync.
class AppStore extends ChangeNotifier {
  final Set<String> favourites = {};
  final Set<int> completed = {};
  final List<String> garage = [];

  static const _kFav = 'favourites';
  static const _kDone = 'completion';
  static const _kGarage = 'garage';

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    favourites
      ..clear()
      ..addAll(p.getStringList(_kFav) ?? []);
    completed
      ..clear()
      ..addAll((p.getStringList(_kDone) ?? []).map(int.parse));
    garage
      ..clear()
      ..addAll(p.getStringList(_kGarage) ??
          ['Karin Contender', 'Vapid Riata', 'Declasse Yosemite 1500']);
    notifyListeners();
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setStringList(_kFav, favourites.toList());
    await p.setStringList(_kDone, completed.map((e) => '$e').toList());
    await p.setStringList(_kGarage, garage);
  }

  bool isFav(String id) => favourites.contains(id);
  void toggleFav(String id) {
    favourites.contains(id) ? favourites.remove(id) : favourites.add(id);
    _save();
    notifyListeners();
  }

  void toggleDone(int i) {
    completed.contains(i) ? completed.remove(i) : completed.add(i);
    _save();
    notifyListeners();
  }

  void addToGarage(String name) {
    if (!garage.contains(name)) {
      garage.add(name);
      _save();
      notifyListeners();
    }
  }

  void removeFromGarage(String name) {
    garage.remove(name);
    _save();
    notifyListeners();
  }

  int get garageValue => garage.fold(0, (sum, name) {
        final v = vehicles.where((e) => e.name == name);
        return sum + (v.isEmpty ? 0 : (v.first.price ?? 0));
      });
}
