import 'package:flutter/material.dart';
import 'data.dart';
import 'store.dart';
import 'ui.dart';

class ToolsDashboardScreen extends StatelessWidget {
  final AppStore store;
  const ToolsDashboardScreen({super.key, required this.store});
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Toolbox Dashboard',
              style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text('Useful tools for planning, tracking and exploring — as listed on taishgaming.com/tools.',
              style: Theme.of(context).textTheme.bodySmall),
          const SectionTitle('Featured Tools'),
          NavRow(
              icon: Icons.checklist,
              title: 'Completion Tracker',
              sub: 'Track progress towards 100% — interactive checklist',
              onTap: () => push(context, CompletionScreen(store: store))),
          NavRow(
              icon: Icons.garage,
              title: 'Garage Planner',
              sub: 'Plan your Leonida garage — add & remove vehicles',
              iconColor: kPurple,
              onTap: () => push(context, GarageScreen(store: store))),
          NavRow(
              icon: Icons.calculate,
              title: 'Money Goal Calculator',
              sub: 'Estimate runs & time to reach a money goal — simulator',
              onTap: () => push(context, const MoneyCalcScreen())),
          const SectionTitle('Tools by Group'),
          for (final e in toolGroups.entries)
            NavRow(
                icon: Icons.build,
                title: e.key,
                sub: '${e.value.take(3).join(', ')}…',
                iconColor: kPurple),
          Text('Free GTA 6 tools, calculators & trackers from taishgaming.com/tools. The three featured tools above are interactive in this version.',
              style: Theme.of(context).textTheme.bodySmall),
        ],
      );
}

class CompletionScreen extends StatelessWidget {
  final AppStore store;
  const CompletionScreen({super.key, required this.store});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Completion Tracker'),
        body: AnimatedBuilder(
          animation: store,
          builder: (context, _) {
            final pct = checklistItems.isEmpty
                ? 0
                : (store.completed.length * 100 ~/ checklistItems.length);
            return ListView(padding: const EdgeInsets.all(16), children: [
              Text('Track your progress towards 100% completion. Tap items to update your progress — saved on this device.',
                  style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 14),
              DCard(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text('$pct%  (${store.completed.length} / ${checklistItems.length})',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                        value: pct / 100,
                        color: kCoral,
                        backgroundColor: kCard2,
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4)),
                  ])),
              const SizedBox(height: 8),
              Text('Sample checklist based on trailers, leaks and community estimates. Not final. Items are labelled samples.',
                  style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 10),
              for (var i = 0; i < checklistItems.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: DCard(
                    onTap: () => store.toggleDone(i),
                    child: Row(children: [
                      Icon(
                          store.completed.contains(i)
                              ? Icons.check_box
                              : Icons.check_box_outline_blank,
                          color: store.completed.contains(i) ? kCoral : kMuted),
                      const SizedBox(width: 12),
                      Expanded(child: Text(checklistItems[i])),
                    ]),
                  ),
                ),
            ]);
          },
        ),
      );
}

class GarageScreen extends StatelessWidget {
  final AppStore store;
  const GarageScreen({super.key, required this.store});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: backBar(context, 'Garage Planner'),
        body: AnimatedBuilder(
          animation: store,
          builder: (context, _) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Plan and organise your ideal Leonida garage. Add and remove vehicles — totals update live and are saved on this device.',
                  style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 14),
              DCard(
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                    Text('${store.garage.length} / 20 slots',
                        style: Theme.of(context).textTheme.titleMedium),
                    Text('Est. value \$${_fmt(store.garageValue)}',
                        style: const TextStyle(
                            color: kCoral, fontWeight: FontWeight.w700)),
                  ])),
              const SizedBox(height: 12),
              if (store.garage.isEmpty)
                Text('Your garage is empty — add a vehicle below.',
                    style: Theme.of(context).textTheme.bodyMedium),
              for (final name in store.garage)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: DCard(
                      child: Row(children: [
                    const Icon(Icons.directions_car, color: kCoral),
                    const SizedBox(width: 12),
                    Expanded(child: Text(name)),
                    IconButton(
                        icon: const Icon(Icons.close, color: kMuted),
                        onPressed: () => store.removeFromGarage(name)),
                  ])),
                ),
              const SectionTitle('Add a Vehicle'),
              for (final v in vehicles)
                if (!store.garage.contains(v.name))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: DCard(
                        onTap: () => store.addToGarage(v.name),
                        child: Row(children: [
                          const Icon(Icons.add_circle_outline, color: kPurple),
                          const SizedBox(width: 12),
                          Expanded(
                              child: Text(
                                  '${v.name}${v.example ? ' (example)' : ''}')),
                          Text(v.priceLabel,
                              style: const TextStyle(color: kMuted, fontSize: 12)),
                        ])),
                  ),
            ],
          ),
        ),
      );

  static String _fmt(int v) {
    final s = v.toString();
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
      b.write(s[i]);
    }
    return b.toString();
  }
}

class MoneyCalcScreen extends StatefulWidget {
  const MoneyCalcScreen({super.key});
  @override
  State<MoneyCalcScreen> createState() => _MoneyCalcScreenState();
}

class _MoneyCalcScreenState extends State<MoneyCalcScreen> {
  final goal = TextEditingController(text: '10000000');
  final payout = TextEditingController(text: '1250000');
  final duration = TextEditingController(text: '45');

  @override
  void dispose() {
    goal.dispose();
    payout.dispose();
    duration.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final g = int.tryParse(goal.text) ?? 0;
    final p = int.tryParse(payout.text) ?? 0;
    final d = int.tryParse(duration.text) ?? 0;
    final runs = (p > 0 && g > 0) ? (g / p).ceil() : 0;
    final mins = runs * d;
    return Scaffold(
      appBar: backBar(context, 'Money Goal Calculator'),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text('Simulator — estimate how long it could take to reach a money goal. Type your own numbers; the result updates live.',
            style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 14),
        Wrap(spacing: 8, children: [
          for (final preset in [1000000, 5000000, 10000000, 20000000, 50000000])
            ActionChip(
                label: Text('\$${preset ~/ 1000000}M'),
                backgroundColor: kCard,
                onPressed: () => setState(() => goal.text = '$preset')),
        ]),
        const SizedBox(height: 12),
        _field('Your Goal (\$)', goal),
        _field('Est. payout per run (\$)', payout),
        _field('Avg. duration per run (minutes)', duration),
        const SizedBox(height: 8),
        DCard(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              Text('Result (Simulated)',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 10),
              _result('Runs Needed', '$runs'),
              _result('Total Time', '≈ ${mins ~/ 60} h ${mins % 60} m'),
              _result('Est. Earnings', '\$${_fmt(runs * p)}'),
            ])),
        const SizedBox(height: 12),
        Text('Simulator only. Figures are estimates based on Taish Gaming research, leaks and analysis. Not final in-game values.',
            style: Theme.of(context).textTheme.bodySmall),
      ]),
    );
  }

  Widget _field(String label, TextEditingController c) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextField(
          controller: c,
          keyboardType: TextInputType.number,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
              labelText: label,
              filled: true,
              fillColor: kCard,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none)),
        ),
      );

  Widget _result(String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(k, style: const TextStyle(color: kMuted)),
          Text(v, style: const TextStyle(fontWeight: FontWeight.w700)),
        ]),
      );

  static String _fmt(int v) {
    final s = v.toString();
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
      b.write(s[i]);
    }
    return b.toString();
  }
}
