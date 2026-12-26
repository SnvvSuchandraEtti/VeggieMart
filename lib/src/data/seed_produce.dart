import '../models/produce_models.dart';

const List<String> kVeggieCategories = [
  'All',
  'Leafy Greens',
  'Root Veggies',
  'Essentials',
  'Fruits',
  'Herbs & Spices',
];

const List<String> kDeliverySlots = [
  'Today · 6:00 PM – 8:00 PM',
  'Tomorrow · 7:00 AM – 9:00 AM',
  'Tomorrow · 11:00 AM – 1:00 PM',
  'Tomorrow · 5:00 PM – 7:00 PM',
];

const List<ProduceItem> kSeedProduce = [
  ProduceItem(id: 'v-tomato', name: 'Heirloom Country Tomatoes', category: 'Essentials', pricePerKg: 48, mandiPricePerKg: 34, farmOrigin: 'Demo Farm · Medak', isOrganic: true, inSeason: true, freshnessNote: 'Picked 6 hrs ago', storageTip: 'Keep stem-side up at cool room temp.', trend: 'down', accentHex: 0xFFD14328, glyphCode: 'TM'),
  ProduceItem(id: 'v-spinach', name: 'Baby Spinach Bunch', category: 'Leafy Greens', pricePerKg: 60, mandiPricePerKg: 40, farmOrigin: 'Demo Farm · Chevella', isOrganic: true, inSeason: true, freshnessNote: 'Dew-washed harvest', storageTip: 'Wrap loosely in dry cloth inside fridge.', trend: 'steady', accentHex: 0xFF1E6B3A, glyphCode: 'SP'),
  ProduceItem(id: 'v-onion', name: 'Nashik Red Onions', category: 'Root Veggies', pricePerKg: 42, mandiPricePerKg: 30, farmOrigin: 'Demo Mandi · Cluster B', isOrganic: false, inSeason: true, freshnessNote: 'Sun-cured dry stock', storageTip: 'Store in ventilated mesh basket.', trend: 'up', accentHex: 0xFF9F1239, glyphCode: 'ON'),
  ProduceItem(id: 'v-potato', name: 'New Harvest Baby Potatoes', category: 'Root Veggies', pricePerKg: 38, mandiPricePerKg: 26, farmOrigin: 'Demo Farm · Zaheerabad', isOrganic: false, inSeason: true, freshnessNote: 'Thin-skin seasonal batch', storageTip: 'Keep away from direct sunlight.', trend: 'steady', accentHex: 0xFFA16207, glyphCode: 'PT'),
  ProduceItem(id: 'v-carrot', name: 'Sweet Ooty Carrots', category: 'Root Veggies', pricePerKg: 76, mandiPricePerKg: 54, farmOrigin: 'Demo Hills Co-op', isOrganic: true, inSeason: true, freshnessNote: 'Crisp & sweet', storageTip: 'Trim tops and chill in damp towel.', trend: 'down', accentHex: 0xFFEA580C, glyphCode: 'CR'),
  ProduceItem(id: 'v-coriander', name: 'Fresh Coriander & Mint', category: 'Herbs & Spices', pricePerKg: 110, mandiPricePerKg: 72, farmOrigin: 'Demo Farm · Shamshabad', isOrganic: true, inSeason: true, freshnessNote: 'Morning aromatic cut', storageTip: 'Stand stems in shallow water glass.', trend: 'steady', accentHex: 0xFF15803D, glyphCode: 'HM'),
  ProduceItem(id: 'v-banana', name: 'Yelakki Bananas', category: 'Fruits', pricePerKg: 84, mandiPricePerKg: 60, farmOrigin: 'Demo Orchard · Godavari', isOrganic: true, inSeason: true, freshnessNote: 'Naturally ripened', storageTip: 'Hang bunch away from apples.', trend: 'up', accentHex: 0xFFCA8A04, glyphCode: 'BN'),
  ProduceItem(id: 'v-mango', name: 'Banganapalli Mangoes', category: 'Fruits', pricePerKg: 165, mandiPricePerKg: 120, farmOrigin: 'Demo Orchard · Nuzvid', isOrganic: false, inSeason: true, freshnessNote: 'Sweet summer pick', storageTip: 'Ripen in paper bag before chilling.', trend: 'up', accentHex: 0xFFD97706, glyphCode: 'MG'),
  ProduceItem(id: 'v-okra', name: 'Tender Green Okra (Bhindi)', category: 'Essentials', pricePerKg: 58, mandiPricePerKg: 42, farmOrigin: 'Demo Farm · Sangareddy', isOrganic: false, inSeason: true, freshnessNote: 'Snap-fresh pods', storageTip: 'Store dry before slicing.', trend: 'down', accentHex: 0xFF166534, glyphCode: 'OK'),
  ProduceItem(id: 'v-pepper', name: 'Bell Pepper Trio', category: 'Essentials', pricePerKg: 140, mandiPricePerKg: 98, farmOrigin: 'Demo Polyhouse · Ranga Reddy', isOrganic: true, inSeason: false, freshnessNote: 'Hydroponic batch', storageTip: 'Keep crisp in lower crisper drawer.', trend: 'steady', accentHex: 0xFFB91C1C, glyphCode: 'BP'),
  ProduceItem(id: 'v-ginger', name: 'Young Ginger Root', category: 'Herbs & Spices', pricePerKg: 180, mandiPricePerKg: 132, farmOrigin: 'Demo Farm · Vikarabad', isOrganic: true, inSeason: true, freshnessNote: 'High aroma rhizome', storageTip: 'Unpeeled in breathable bag.', trend: 'up', accentHex: 0xFF92400E, glyphCode: 'GN'),
  ProduceItem(id: 'v-palak', name: 'Amaranth Red Greens', category: 'Leafy Greens', pricePerKg: 64, mandiPricePerKg: 44, farmOrigin: 'Demo Farm · Chevella', isOrganic: true, inSeason: true, freshnessNote: 'Tender red stems', storageTip: 'Rinse right before cooking.', trend: 'steady', accentHex: 0xFF881337, glyphCode: 'AM'),
];

const List<ProduceBundle> kSeedBundles = [
  ProduceBundle(
    id: 'b-sambar',
    title: 'Everyday Curry Starter Pack',
    subtitle: 'Tomatoes, onions, potatoes & fresh coriander — 500g each',
    itemIds: ['v-tomato', 'v-onion', 'v-potato', 'v-coriander'],
  ),
  ProduceBundle(
    id: 'b-greens',
    title: 'Crisp Greens & Salad Bowl',
    subtitle: 'Baby spinach, carrots, bell pepper & ginger — 500g each',
    itemIds: ['v-spinach', 'v-carrot', 'v-pepper', 'v-ginger'],
  ),
  ProduceBundle(
    id: 'b-fruit',
    title: 'Seasonal Orchard Box',
    subtitle: 'Yelakki bananas & Banganapalli mangoes — 1 kg each',
    itemIds: ['v-banana', 'v-mango'],
    defaultGrams: 1000,
  ),
];
