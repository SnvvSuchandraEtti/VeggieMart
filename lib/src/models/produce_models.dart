class ProduceItem {
  final String id;
  final String name;
  final String category; // Leafy Greens | Root Veggies | Fruits | Herbs & Spices | Essentials
  final int pricePerKg; // INR demo
  final int mandiPricePerKg; // Farm-gate reference (demo)
  final String farmOrigin;
  final bool isOrganic;
  final bool inSeason;
  final String freshnessNote;
  final String storageTip;
  final String trend; // up | down | steady
  final int accentHex;
  final String glyphCode; // e.g. TM, SP, CR (clean monogram — no emoji)
  final bool isFarmerListing;

  const ProduceItem({
    required this.id,
    required this.name,
    required this.category,
    required this.pricePerKg,
    required this.mandiPricePerKg,
    required this.farmOrigin,
    required this.isOrganic,
    required this.inSeason,
    required this.freshnessNote,
    required this.storageTip,
    required this.trend,
    required this.accentHex,
    required this.glyphCode,
    this.isFarmerListing = false,
  });

  int priceForGrams(int grams) => ((pricePerKg * grams) / 1000).round();

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'pricePerKg': pricePerKg,
        'mandiPricePerKg': mandiPricePerKg,
        'farmOrigin': farmOrigin,
        'isOrganic': isOrganic,
        'inSeason': inSeason,
        'freshnessNote': freshnessNote,
        'storageTip': storageTip,
        'trend': trend,
        'accentHex': accentHex,
        'glyphCode': glyphCode,
        'isFarmerListing': isFarmerListing,
      };

  factory ProduceItem.fromJson(Map<String, dynamic> json) => ProduceItem(
        id: json['id'] as String,
        name: json['name'] as String,
        category: json['category'] as String? ?? 'Essentials',
        pricePerKg: (json['pricePerKg'] as num).toInt(),
        mandiPricePerKg: (json['mandiPricePerKg'] as num?)?.toInt() ?? (json['pricePerKg'] as num).toInt(),
        farmOrigin: json['farmOrigin'] as String? ?? 'Local Demo Farm',
        isOrganic: json['isOrganic'] as bool? ?? false,
        inSeason: json['inSeason'] as bool? ?? true,
        freshnessNote: json['freshnessNote'] as String? ?? 'Harvested fresh (demo)',
        storageTip: json['storageTip'] as String? ?? 'Store cool and dry.',
        trend: json['trend'] as String? ?? 'steady',
        accentHex: (json['accentHex'] as num?)?.toInt() ?? 0xFF1E4D2B,
        glyphCode: json['glyphCode'] as String? ?? 'VG',
        isFarmerListing: json['isFarmerListing'] as bool? ?? true,
      );
}

class ProduceBundle {
  final String id;
  final String title;
  final String subtitle;
  final List<String> itemIds;
  final int defaultGrams;

  const ProduceBundle({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.itemIds,
    this.defaultGrams = 500,
  });
}

class BasketLine {
  final String produceId;
  final int grams; // 250 | 500 | 1000
  final int qty;

  const BasketLine({
    required this.produceId,
    required this.grams,
    required this.qty,
  });

  BasketLine copyWith({int? qty}) => BasketLine(
        produceId: produceId,
        grams: grams,
        qty: qty ?? this.qty,
      );

  Map<String, dynamic> toJson() => {'produceId': produceId, 'grams': grams, 'qty': qty};

  factory BasketLine.fromJson(Map<String, dynamic> json) => BasketLine(
        produceId: json['produceId'] as String,
        grams: (json['grams'] as num?)?.toInt() ?? 500,
        qty: (json['qty'] as num?)?.toInt() ?? 1,
      );
}

class HarvestOrder {
  final String id;
  final String createdIso;
  final String slot;
  final int itemCount;
  final int total;
  final String status;

  const HarvestOrder({
    required this.id,
    required this.createdIso,
    required this.slot,
    required this.itemCount,
    required this.total,
    required this.status,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'createdIso': createdIso,
        'slot': slot,
        'itemCount': itemCount,
        'total': total,
        'status': status,
      };

  factory HarvestOrder.fromJson(Map<String, dynamic> json) => HarvestOrder(
        id: json['id'] as String,
        createdIso: json['createdIso'] as String,
        slot: json['slot'] as String? ?? 'Tomorrow 7–9 AM',
        itemCount: (json['itemCount'] as num).toInt(),
        total: (json['total'] as num).toInt(),
        status: json['status'] as String? ?? 'Confirmed · Packing (Demo)',
      );
}
