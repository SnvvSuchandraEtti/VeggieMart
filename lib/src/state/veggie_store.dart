import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/seed_produce.dart';
import '../models/produce_models.dart';

class VeggieStore extends ChangeNotifier {
  static const _kDarkKey = 'veggiemart_dark_v1';
  static const _kBasketKey = 'veggiemart_basket_v1';
  static const _kFavKey = 'veggiemart_fav_v1';
  static const _kFarmerKey = 'veggiemart_farmer_v1';
  static const _kOrdersKey = 'veggiemart_orders_v1';

  bool _darkMode = false;
  String _category = 'All';
  String _search = '';
  bool _organicOnly = false;
  bool _inSeasonOnly = false;
  String? _promo;
  String _slot = kDeliverySlots.first;

  final List<ProduceItem> _farmerItems = [];
  final List<BasketLine> _basket = [];
  final Set<String> _favorites = {'v-tomato', 'v-spinach'};
  final List<HarvestOrder> _orders = [];

  bool get darkMode => _darkMode;
  String get category => _category;
  String get search => _search;
  bool get organicOnly => _organicOnly;
  bool get inSeasonOnly => _inSeasonOnly;
  String? get promo => _promo;
  String get slot => _slot;
  List<ProduceItem> get farmerItems => List.unmodifiable(_farmerItems);
  List<BasketLine> get basket => List.unmodifiable(_basket);
  Set<String> get favorites => Set.unmodifiable(_favorites);
  List<HarvestOrder> get orders => List.unmodifiable(_orders);

  List<ProduceItem> get allProduce => [..._farmerItems, ...kSeedProduce];

  int get basketCount => _basket.fold(0, (s, i) => s + i.qty);

  ProduceItem? findById(String id) {
    for (final p in allProduce) {
      if (p.id == id) return p;
    }
    return null;
  }

  List<ProduceItem> get filteredProduce {
    final q = _search.trim().toLowerCase();
    return allProduce.where((p) {
      if (_category != 'All' && p.category != _category) return false;
      if (_organicOnly && !p.isOrganic) return false;
      if (_inSeasonOnly && !p.inSeason) return false;
      if (q.isEmpty) return true;
      return p.name.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q) ||
          p.farmOrigin.toLowerCase().contains(q);
    }).toList();
  }

  int get subtotal {
    var sum = 0;
    for (final line in _basket) {
      final item = findById(line.produceId);
      if (item != null) sum += item.priceForGrams(line.grams) * line.qty;
    }
    return sum;
  }

  int get discount => _promo == 'FRESH10' ? (subtotal * 0.10).round() : 0;

  int get deliveryFee {
    if (_basket.isEmpty) return 0;
    if (_promo == 'FARMFREE' || subtotal >= 299) return 0;
    return 29;
  }

  int get total => (subtotal - discount + deliveryFee).clamp(0, 999999);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _darkMode = prefs.getBool(_kDarkKey) ?? false;
    final favs = prefs.getStringList(_kFavKey);
    if (favs != null) _favorites..clear()..addAll(favs);

    final fRaw = prefs.getString(_kFarmerKey);
    if (fRaw != null) {
      final list = jsonDecode(fRaw) as List<dynamic>;
      _farmerItems
        ..clear()
        ..addAll(list.map((e) => ProduceItem.fromJson(e as Map<String, dynamic>)));
    }

    final bRaw = prefs.getString(_kBasketKey);
    if (bRaw != null) {
      final list = jsonDecode(bRaw) as List<dynamic>;
      _basket
        ..clear()
        ..addAll(list.map((e) => BasketLine.fromJson(e as Map<String, dynamic>)));
    }

    final oRaw = prefs.getString(_kOrdersKey);
    if (oRaw != null) {
      final list = jsonDecode(oRaw) as List<dynamic>;
      _orders
        ..clear()
        ..addAll(list.map((e) => HarvestOrder.fromJson(e as Map<String, dynamic>)));
    }
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kDarkKey, _darkMode);
    await prefs.setStringList(_kFavKey, _favorites.toList());
    await prefs.setString(_kFarmerKey, jsonEncode(_farmerItems.map((e) => e.toJson()).toList()));
    await prefs.setString(_kBasketKey, jsonEncode(_basket.map((e) => e.toJson()).toList()));
    await prefs.setString(_kOrdersKey, jsonEncode(_orders.map((e) => e.toJson()).toList()));
  }

  void toggleTheme() {
    _darkMode = !_darkMode;
    notifyListeners();
    _persist();
  }

  void setCategory(String c) {
    _category = c;
    notifyListeners();
  }

  void setSearch(String q) {
    _search = q;
    notifyListeners();
  }

  void setOrganicOnly(bool v) {
    _organicOnly = v;
    notifyListeners();
  }

  void setInSeasonOnly(bool v) {
    _inSeasonOnly = v;
    notifyListeners();
  }

  void setSlot(String s) {
    _slot = s;
    notifyListeners();
  }

  void resetFilters() {
    _category = 'All';
    _search = '';
    _organicOnly = false;
    _inSeasonOnly = false;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    if (!_favorites.remove(id)) _favorites.add(id);
    notifyListeners();
    _persist();
  }

  void addToBasket(String produceId, int grams) {
    final idx = _basket.indexWhere((b) => b.produceId == produceId && b.grams == grams);
    if (idx >= 0) {
      _basket[idx] = _basket[idx].copyWith(qty: (_basket[idx].qty + 1).clamp(1, 20));
    } else {
      _basket.add(BasketLine(produceId: produceId, grams: grams, qty: 1));
    }
    notifyListeners();
    _persist();
  }

  void addBundle(ProduceBundle bundle) {
    for (final id in bundle.itemIds) {
      addToBasket(id, bundle.defaultGrams);
    }
  }

  void updateQty(String produceId, int grams, int delta) {
    final idx = _basket.indexWhere((b) => b.produceId == produceId && b.grams == grams);
    if (idx < 0) return;
    final next = _basket[idx].qty + delta;
    if (next <= 0) {
      _basket.removeAt(idx);
    } else {
      _basket[idx] = _basket[idx].copyWith(qty: next.clamp(1, 20));
    }
    notifyListeners();
    _persist();
  }

  String applyPromo(String raw) {
    final c = raw.trim().toUpperCase();
    if (c == 'FRESH10') {
      _promo = c;
      notifyListeners();
      return 'FRESH10 applied — 10% off demo harvest basket.';
    }
    if (c == 'FARMFREE') {
      _promo = c;
      notifyListeners();
      return 'FARMFREE applied — free delivery unlocked.';
    }
    return 'Try demo codes: FRESH10 or FARMFREE.';
  }

  HarvestOrder placeDemoOrder() {
    final order = HarvestOrder(
      id: 'VM-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      createdIso: DateTime.now().toIso8601String(),
      slot: _slot,
      itemCount: basketCount,
      total: total,
      status: 'Confirmed · Packing Fresh Harvest (Demo)',
    );
    _orders.insert(0, order);
    _basket.clear();
    _promo = null;
    notifyListeners();
    _persist();
    return order;
  }

  void addFarmerListing(ProduceItem item) {
    _farmerItems.insert(0, item);
    notifyListeners();
    _persist();
  }

  void removeFarmerListing(String id) {
    _farmerItems.removeWhere((p) => p.id == id);
    _basket.removeWhere((b) => b.produceId == id);
    _favorites.remove(id);
    notifyListeners();
    _persist();
  }
}
