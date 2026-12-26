import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/seed_produce.dart';
import '../state/veggie_store.dart';
import '../theme/app_theme.dart';
import 'market_screen.dart';

class BasketScreen extends StatefulWidget {
  final VoidCallback onShopMore;

  const BasketScreen({super.key, required this.onShopMore});

  @override
  State<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen> {
  final _promoCtrl = TextEditingController();
  String? _promoMsg;

  @override
  void dispose() {
    _promoCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<VeggieStore>();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 36),
      children: [
        const Text('Harvest Basket & Delivery', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
        const SizedBox(height: 12),

        if (store.basket.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  const Icon(Icons.shopping_basket_outlined, size: 46),
                  const SizedBox(height: 10),
                  const Text('Your harvest basket is empty', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                  const SizedBox(height: 8),
                  FilledButton(onPressed: widget.onShopMore, child: const Text('Shop Fresh Produce')),
                ],
              ),
            ),
          )
        else ...[
          ...store.basket.map((line) {
            final item = store.findById(line.produceId);
            if (item == null) return const SizedBox.shrink();
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: ProduceMonogram(item: item, size: 44),
                title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text('${line.grams}g pack · ₹${item.priceForGrams(line.grams) * line.qty}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(onPressed: () => store.updateQty(line.produceId, line.grams, -1), icon: const Icon(Icons.remove_circle_outline)),
                    Text('${line.qty}', style: const TextStyle(fontWeight: FontWeight.w800)),
                    IconButton(onPressed: () => store.updateQty(line.produceId, line.grams, 1), icon: const Icon(Icons.add_circle_outline)),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField<String>(
                    initialValue: store.slot,
                    decoration: const InputDecoration(labelText: 'Delivery slot (demo)', isDense: true),
                    items: kDeliverySlots.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                    onChanged: (v) {
                      if (v != null) store.setSlot(v);
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _promoCtrl,
                          decoration: const InputDecoration(labelText: 'Promo code (FRESH10 / FARMFREE)', isDense: true),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.tonal(
                        onPressed: () => setState(() => _promoMsg = store.applyPromo(_promoCtrl.text)),
                        child: const Text('Apply'),
                      ),
                    ],
                  ),
                  if (_promoMsg != null) ...[
                    const SizedBox(height: 6),
                    Text(_promoMsg!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  ],
                  const Divider(height: 24),
                  _Row('Subtotal', '₹${store.subtotal}'),
                  if (store.discount > 0) _Row('Promo (${store.promo})', '-₹${store.discount}'),
                  _Row('Delivery', store.deliveryFee == 0 ? 'FREE' : '₹${store.deliveryFee}'),
                  const Divider(height: 20),
                  _Row('Total', '₹${store.total}', bold: true),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        final order = store.placeDemoOrder();
                        _promoCtrl.clear();
                        setState(() => _promoMsg = null);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Demo order ${order.id} placed for ${order.slot}!')),
                        );
                      },
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('Place Demo Order'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],

        const SizedBox(height: 24),
        Text('Order Tracker (${store.orders.length})', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        if (store.orders.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('No demo harvest orders yet.'),
            ),
          )
        else
          ...store.orders.map((o) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const Icon(Icons.local_shipping_outlined, color: VeggieTheme.forest),
                  title: Text('${o.id} · ₹${o.total}', style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('${o.itemCount} pack(s) · ${o.slot}\n${o.status}'),
                  isThreeLine: true,
                ),
              )),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String val;
  final bool bold;

  const _Row(this.label, this.val, {this.bold = false});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(fontWeight: bold ? FontWeight.w800 : FontWeight.w500)),
            Text(val, style: TextStyle(fontWeight: bold ? FontWeight.w900 : FontWeight.w700, fontSize: bold ? 17 : 14)),
          ],
        ),
      );
}
