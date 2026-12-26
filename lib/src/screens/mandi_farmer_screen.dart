import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/seed_produce.dart';
import '../models/produce_models.dart';
import '../state/veggie_store.dart';
import '../theme/app_theme.dart';

class MandiFarmerScreen extends StatefulWidget {
  const MandiFarmerScreen({super.key});

  @override
  State<MandiFarmerScreen> createState() => _MandiFarmerScreenState();
}

class _MandiFarmerScreenState extends State<MandiFarmerScreen> {
  final _nameCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _mandiCtrl = TextEditingController();
  final _originCtrl = TextEditingController(text: 'Demo Farm · Local Co-op');
  String _category = 'Essentials';
  bool _organic = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _priceCtrl.dispose();
    _mandiCtrl.dispose();
    _originCtrl.dispose();
    super.dispose();
  }

  void _publishLot() {
    final name = _nameCtrl.text.trim();
    final price = int.tryParse(_priceCtrl.text.trim()) ?? 0;
    final mandi = int.tryParse(_mandiCtrl.text.trim()) ?? (price * 0.72).round();
    if (name.length < 2 || price <= 0) return;

    final code = name.replaceAll(RegExp(r'[^A-Za-z]'), '').toUpperCase();
    final item = ProduceItem(
      id: 'farm-${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      category: _category,
      pricePerKg: price,
      mandiPricePerKg: mandi,
      farmOrigin: _originCtrl.text.trim().isEmpty ? 'Local Demo Farm' : _originCtrl.text.trim(),
      isOrganic: _organic,
      inSeason: true,
      freshnessNote: 'Fresh farmer lot (demo)',
      storageTip: 'Store cool and dry.',
      trend: 'steady',
      accentHex: _organic ? 0xFF1E6B3A : 0xFFCA8A04,
      glyphCode: code.length >= 2 ? code.substring(0, 2) : 'FM',
      isFarmerListing: true,
    );
    context.read<VeggieStore>().addFarmerListing(item);
    _nameCtrl.clear();
    _priceCtrl.clear();
    _mandiCtrl.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Published farmer lot "${item.name}" to the Market tab!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<VeggieStore>();
    final items = store.allProduce;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 36),
      children: [
        const Text('Mandi Rate Board (Demo Data)', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
        const SizedBox(height: 4),
        Text(
          'Illustrative comparison between farm-gate mandi prices and direct retail rates — inspired by SIH 2024 farm-to-market concepts.',
          style: TextStyle(fontSize: 13, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7)),
        ),
        const SizedBox(height: 12),

        Card(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: constraints.maxWidth),
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('Produce')),
                    DataColumn(label: Text('Category')),
                    DataColumn(label: Text('Mandi (₹/kg)')),
                    DataColumn(label: Text('Direct (₹/kg)')),
                    DataColumn(label: Text('Trend')),
                  ],
                  rows: items.map((p) {
                    final icon = p.trend == 'up'
                        ? const Icon(Icons.trending_up, color: VeggieTheme.tomato, size: 18)
                        : p.trend == 'down'
                            ? const Icon(Icons.trending_down, color: VeggieTheme.forest, size: 18)
                            : const Icon(Icons.trending_flat, size: 18);
                    return DataRow(cells: [
                      DataCell(Text(p.name, style: const TextStyle(fontWeight: FontWeight.w700))),
                      DataCell(Text(p.category)),
                      DataCell(Text('₹${p.mandiPricePerKg}')),
                      DataCell(Text('₹${p.pricePerKg}', style: const TextStyle(fontWeight: FontWeight.w800))),
                      DataCell(icon),
                    ]);
                  }).toList(),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),

        const Text('Farmer Direct — List a Harvest Lot', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Produce name', hintText: 'e.g., Ridge Gourd or Sweet Corn')),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    SizedBox(
                      width: 200,
                      child: DropdownButtonFormField<String>(
                        initialValue: _category,
                        decoration: const InputDecoration(labelText: 'Category', isDense: true),
                        items: kVeggieCategories
                            .where((c) => c != 'All')
                            .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                            .toList(),
                        onChanged: (v) => setState(() => _category = v ?? 'Essentials'),
                      ),
                    ),
                    SizedBox(
                      width: 140,
                      child: TextField(controller: _priceCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Direct ₹/kg', isDense: true)),
                    ),
                    SizedBox(
                      width: 140,
                      child: TextField(controller: _mandiCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Mandi ₹/kg', isDense: true)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(controller: _originCtrl, decoration: const InputDecoration(labelText: 'Farm / Co-op label (demo)')),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Certified organic practice lot'),
                  value: _organic,
                  onChanged: (v) => setState(() => _organic = v),
                ),
                FilledButton.icon(
                  onPressed: _publishLot,
                  icon: const Icon(Icons.agriculture_outlined),
                  label: const Text('Publish Harvest Lot'),
                ),
              ],
            ),
          ),
        ),
        if (store.farmerItems.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Text('Your Published Lots', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          ...store.farmerItems.map((p) => Card(
                margin: const EdgeInsets.only(top: 8),
                child: ListTile(
                  title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('${p.farmOrigin} · ₹${p.pricePerKg}/kg'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: VeggieTheme.tomato),
                    onPressed: () => store.removeFarmerListing(p.id),
                  ),
                ),
              )),
        ],
      ],
    );
  }
}
