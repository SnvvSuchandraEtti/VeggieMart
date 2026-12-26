import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/seed_produce.dart';
import '../models/produce_models.dart';
import '../state/veggie_store.dart';
import '../theme/app_theme.dart';

class ProduceMonogram extends StatelessWidget {
  final ProduceItem item;
  final double size;

  const ProduceMonogram({super.key, required this.item, this.size = 54});

  @override
  Widget build(BuildContext context) {
    final c = Color(item.accentHex);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.withValues(alpha: 0.45)),
      ),
      alignment: Alignment.center,
      child: Text(
        item.glyphCode,
        style: TextStyle(fontSize: size * 0.34, fontWeight: FontWeight.w900, color: c, letterSpacing: -0.5),
      ),
    );
  }
}

class MarketScreen extends StatelessWidget {
  final VoidCallback onOpenBundles;

  const MarketScreen({super.key, required this.onOpenBundles});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<VeggieStore>();
    final items = store.filteredProduce;
    final width = MediaQuery.of(context).size.width;
    final cols = width >= 1200 ? 4 : width >= 820 ? 3 : width >= 540 ? 2 : 1;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 36),
      children: [
        // Hero farm strip
        Card(
          color: VeggieTheme.forest,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Wrap(
              spacing: 16,
              runSpacing: 12,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFF86EFAC),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'FARM-TO-HOME DEMO · WEIGHT PRICING',
                          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: Color(0xFF0F2918)),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Fresh harvest produce straight from demo farmer lots.',
                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, height: 1.18),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Compare farm-gate mandi rates, pick 250g / 500g / 1kg packs, or add curated meal bundles.',
                        style: TextStyle(color: Color(0xFFD1FAE5), fontSize: 13.5),
                      ),
                    ],
                  ),
                ),
                FilledButton.tonalIcon(
                  onPressed: onOpenBundles,
                  icon: const Icon(Icons.inventory_2_outlined),
                  label: const Text('View Meal Bundles'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),

        TextField(
          onChanged: store.setSearch,
          decoration: const InputDecoration(
            hintText: 'Search vegetables, fruits, herbs, or farm origin...',
            prefixIcon: Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 10),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ...kVeggieCategories.map((cat) => ChoiceChip(
                  label: Text(cat),
                  selected: store.category == cat,
                  onSelected: (_) => store.setCategory(cat),
                )),
            FilterChip(
              label: const Text('Organic'),
              selected: store.organicOnly,
              onSelected: store.setOrganicOnly,
            ),
            FilterChip(
              label: const Text('In Season'),
              selected: store.inSeasonOnly,
              onSelected: store.setInSeasonOnly,
            ),
          ],
        ),
        const SizedBox(height: 12),

        Text('${items.length} produce item(s)', style: TextStyle(fontSize: 13, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.65))),
        const SizedBox(height: 10),

        if (items.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  const Text('No produce matched your filters.', style: TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  FilledButton(onPressed: store.resetFilters, child: const Text('Reset Filters')),
                ],
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: cols,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: cols == 1 ? 255 : 268,
            ),
            itemBuilder: (_, i) => _ProduceCard(item: items[i]),
          ),
      ],
    );
  }
}

class _ProduceCard extends StatefulWidget {
  final ProduceItem item;

  const _ProduceCard({required this.item});

  @override
  State<_ProduceCard> createState() => _ProduceCardState();
}

class _ProduceCardState extends State<_ProduceCard> {
  int _grams = 500;

  @override
  Widget build(BuildContext context) {
    final store = context.watch<VeggieStore>();
    final item = widget.item;
    final fav = store.favorites.contains(item.id);
    final price = item.priceForGrams(_grams);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProduceMonogram(item: item, size: 48),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                      const SizedBox(height: 2),
                      Text(item.farmOrigin, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11.5, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.65))),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => store.toggleFavorite(item.id),
                  tooltip: fav ? 'Remove favorite' : 'Save favorite',
                  icon: Icon(fav ? Icons.favorite : Icons.favorite_border, color: fav ? VeggieTheme.tomato : null, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                if (item.isOrganic)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(4)),
                    child: const Text('ORGANIC', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF166534))),
                  ),
                if (item.isFarmerListing)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(4)),
                    child: const Text('FARMER LOT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF92400E))),
                  ),
                Text(item.freshnessNote, style: TextStyle(fontSize: 11, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.65))),
              ],
            ),
            const Spacer(),
            Wrap(
              spacing: 6,
              children: [250, 500, 1000].map((g) {
                final selected = _grams == g;
                final label = g == 1000 ? '1kg' : '${g}g';
                return ChoiceChip(
                  label: Text(label, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
                  selected: selected,
                  visualDensity: VisualDensity.compact,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _grams = g),
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('₹$price', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                    Text('₹${item.pricePerKg}/kg · Mandi ₹${item.mandiPricePerKg}', style: TextStyle(fontSize: 10.5, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6))),
                  ],
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: () {
                    store.addToBasket(item.id, _grams);
                    ScaffoldMessenger.of(context)
                      ..clearSnackBars()
                      ..showSnackBar(SnackBar(content: Text('Added ${_grams}g ${item.name}')));
                  },
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('Add'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
