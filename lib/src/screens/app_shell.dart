import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/veggie_store.dart';
import 'basket_screen.dart';
import 'bundles_screen.dart';
import 'mandi_farmer_screen.dart';
import 'market_screen.dart';

class VeggieShell extends StatefulWidget {
  const VeggieShell({super.key});

  @override
  State<VeggieShell> createState() => _VeggieShellState();
}

class _VeggieShellState extends State<VeggieShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final store = context.watch<VeggieStore>();
    final isWide = MediaQuery.of(context).size.width >= 900;
    final count = store.basketCount;

    final pages = [
      MarketScreen(onOpenBundles: () => setState(() => _tab = 1)),
      const BundlesScreen(),
      const MandiFarmerScreen(),
      BasketScreen(onShopMore: () => setState(() => _tab = 0)),
    ];

    Widget basketIcon(bool sel) => Badge(
          isLabelVisible: count > 0,
          label: Text('$count'),
          child: Icon(sel ? Icons.shopping_basket : Icons.shopping_basket_outlined),
        );

    const navMeta = [
      (Icons.eco_outlined, Icons.eco, 'Market'),
      (Icons.inventory_2_outlined, Icons.inventory_2, 'Bundles'),
      (Icons.storefront_outlined, Icons.storefront, 'Mandi'),
      (Icons.shopping_basket_outlined, Icons.shopping_basket, 'Basket'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.eco, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            const Text('VeggieMart', style: TextStyle(fontWeight: FontWeight.w900)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: store.toggleTheme,
            tooltip: store.darkMode ? 'Light mode' : 'Dark mode',
            icon: Icon(store.darkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
          ),
          IconButton(
            onPressed: () => setState(() => _tab = 3),
            tooltip: 'Open basket',
            icon: basketIcon(_tab == 3),
          ),
        ],
      ),
      body: isWide
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: _tab,
                  onDestinationSelected: (i) => setState(() => _tab = i),
                  labelType: NavigationRailLabelType.all,
                  destinations: List.generate(
                    navMeta.length,
                    (i) => NavigationRailDestination(
                      icon: i == 3 ? basketIcon(false) : Icon(navMeta[i].$1),
                      selectedIcon: i == 3 ? basketIcon(true) : Icon(navMeta[i].$2),
                      label: Text(navMeta[i].$3),
                    ),
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: pages[_tab]),
              ],
            )
          : pages[_tab],
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: _tab,
              onDestinationSelected: (i) => setState(() => _tab = i),
              destinations: List.generate(
                navMeta.length,
                (i) => NavigationDestination(
                  icon: i == 3 ? basketIcon(false) : Icon(navMeta[i].$1),
                  selectedIcon: i == 3 ? basketIcon(true) : Icon(navMeta[i].$2),
                  label: navMeta[i].$3,
                ),
              ),
            ),
    );
  }
}
