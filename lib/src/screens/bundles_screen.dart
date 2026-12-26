import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/seed_produce.dart';
import '../state/veggie_store.dart';
import 'market_screen.dart';

class BundlesScreen extends StatelessWidget {
  const BundlesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<VeggieStore>();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 36),
      children: [
        const Text('Curated Harvest Bundles', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
        const SizedBox(height: 4),
        Text(
          'Add an entire kitchen starter box to your basket in one tap.',
          style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7)),
        ),
        const SizedBox(height: 14),
        ...kSeedBundles.map((b) {
          final items = b.itemIds.map(store.findById).where((x) => x != null).toList();
          final estTotal = items.fold<int>(0, (s, p) => s + p!.priceForGrams(b.defaultGrams));
          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(b.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 2),
                            Text(b.subtitle, style: TextStyle(fontSize: 12.5, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.65))),
                          ],
                        ),
                      ),
                      Text('₹$estTotal', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: items
                        .map((item) => Chip(
                              avatar: ProduceMonogram(item: item!, size: 24),
                              label: Text('${item.name} (${b.defaultGrams}g)'),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () {
                      store.addBundle(b);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Added "${b.title}" (${items.length} items) to basket!')),
                      );
                    },
                    icon: const Icon(Icons.add_shopping_cart, size: 18),
                    label: const Text('Add Whole Bundle to Basket'),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
