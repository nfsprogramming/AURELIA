enum ItemKind { espresso, milk, iced, cold, bake, beans }

class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.blurb,
    required this.price,
    required this.category,
    required this.kind,
    this.featured = false,
  });

  final String id;
  final String name;
  final String blurb;
  final int price;
  final String category;
  final ItemKind kind;
  final bool featured;

  bool get isDrink =>
      kind == ItemKind.espresso ||
      kind == ItemKind.milk ||
      kind == ItemKind.iced ||
      kind == ItemKind.cold;
}

class LineOptions {
  const LineOptions({
    this.size = 'Medium',
    this.shots = 2,
    this.milk = 'Oat milk',
    this.sweetness = 'Medium',
  });

  final String size;
  final int shots;
  final String milk;
  final String sweetness;

  String get key => '$size|$shots|$milk|$sweetness';

  String get summary {
    final parts = <String>[];
    if (size.isNotEmpty) parts.add(size);
    if (milk.isNotEmpty) parts.add(_milkLabel);
    if (shots > 0) parts.add('$shots shot${shots == 1 ? '' : 's'}');
    if (sweetness.isNotEmpty && sweetness != 'Medium') {
      parts.add('${sweetness.toLowerCase()} sweet');
    }
    return parts.join(' · ');
  }

  String get _milkLabel => switch (milk) {
        'Whole' => 'whole milk',
        'Skim' => 'skim milk',
        'Almond' => 'almond milk',
        _ => milk.toLowerCase(),
      };

  int extraFor(MenuItem item) {
    if (!item.isDrink) return 0;
    var extra = 0;
    if (size == 'Small') extra -= 20;
    if (size == 'Large') extra += 20;
    if (shots > 2) extra += (shots - 2) * 30;
    return extra;
  }
}

class CartLine {
  CartLine({
    required this.item,
    required this.options,
    this.qty = 1,
  });

  final MenuItem item;
  final LineOptions options;
  int qty;

  String get id => '${item.id}|${options.key}';

  int get unit => item.price + options.extraFor(item);
  int get total => unit * qty;
}

class StoreSpot {
  const StoreSpot({
    required this.id,
    required this.name,
    required this.address,
    required this.hours,
    required this.distance,
    required this.closes,
  });

  final String id;
  final String name;
  final String address;
  final String hours;
  final String distance;
  final String closes;
}

class PastOrder {
  const PastOrder({
    required this.number,
    required this.when,
    required this.points,
    required this.total,
    required this.payment,
    required this.lines,
  });

  final int number;
  final String when;
  final int points;
  final int total;
  final String payment;
  final List<String> lines;
}

const categories = ['Hot', 'Iced', 'Cold brew', 'Bakes', 'Beans'];

const catalog = <MenuItem>[
  MenuItem(
    id: 'espresso',
    name: 'Espresso',
    blurb: 'Single origin, bold and short',
    price: 150,
    category: 'Hot',
    kind: ItemKind.espresso,
  ),
  MenuItem(
    id: 'flatwhite',
    name: 'Flat White',
    blurb: 'Velvety microfoam, double shot',
    price: 220,
    category: 'Hot',
    kind: ItemKind.milk,
  ),
  MenuItem(
    id: 'cappuccino',
    name: 'Cappuccino',
    blurb: 'Thick foam, cocoa dust',
    price: 230,
    category: 'Hot',
    kind: ItemKind.milk,
  ),
  MenuItem(
    id: 'hazelnut',
    name: 'Hazelnut Latte',
    blurb: 'Toasted and nutty',
    price: 240,
    category: 'Hot',
    kind: ItemKind.milk,
  ),
  MenuItem(
    id: 'caramel-hot',
    name: 'Caramel Cloud Latte',
    blurb: 'Slow-cooked caramel, steamed milk',
    price: 260,
    category: 'Hot',
    kind: ItemKind.milk,
  ),
  MenuItem(
    id: 'caramel-iced',
    name: 'Caramel Cloud Iced Latte',
    blurb: 'Double espresso, cold milk, slow-cooked caramel',
    price: 260,
    category: 'Iced',
    kind: ItemKind.iced,
    featured: true,
  ),
  MenuItem(
    id: 'iced-latte',
    name: 'Iced Latte',
    blurb: 'Cold milk over a double shot',
    price: 250,
    category: 'Iced',
    kind: ItemKind.iced,
  ),
  MenuItem(
    id: 'iced-americano',
    name: 'Iced Americano',
    blurb: 'Long, bright, over ice',
    price: 180,
    category: 'Iced',
    kind: ItemKind.iced,
  ),
  MenuItem(
    id: 'mocha',
    name: 'Mocha Frappe',
    blurb: 'Chocolate, espresso, crushed ice',
    price: 280,
    category: 'Iced',
    kind: ItemKind.iced,
  ),
  MenuItem(
    id: 'coldbrew',
    name: 'Classic Cold Brew',
    blurb: '18-hour steep, unsweetened',
    price: 260,
    category: 'Cold brew',
    kind: ItemKind.cold,
  ),
  MenuItem(
    id: 'vanilla-cb',
    name: 'Vanilla Cold Brew',
    blurb: 'Madagascar vanilla, slow steep',
    price: 280,
    category: 'Cold brew',
    kind: ItemKind.cold,
  ),
  MenuItem(
    id: 'tonic',
    name: 'Espresso Tonic',
    blurb: 'Citrus sparkle, double shot',
    price: 270,
    category: 'Cold brew',
    kind: ItemKind.cold,
  ),
  MenuItem(
    id: 'croissant',
    name: 'Croissant',
    blurb: 'Buttery, laminated, baked at dawn',
    price: 120,
    category: 'Bakes',
    kind: ItemKind.bake,
  ),
  MenuItem(
    id: 'brownie',
    name: 'Brownie',
    blurb: 'Dark chocolate, sea salt flake',
    price: 110,
    category: 'Bakes',
    kind: ItemKind.bake,
  ),
  MenuItem(
    id: 'cookie',
    name: 'Almond Cookie',
    blurb: 'Toasted almond, brown sugar',
    price: 90,
    category: 'Bakes',
    kind: ItemKind.bake,
  ),
  MenuItem(
    id: 'banana',
    name: 'Banana Bread',
    blurb: 'Warm slice, brown butter',
    price: 130,
    category: 'Bakes',
    kind: ItemKind.bake,
  ),
  MenuItem(
    id: 'house',
    name: 'House Blend 250g',
    blurb: 'Chocolate, red apple, balanced',
    price: 650,
    category: 'Beans',
    kind: ItemKind.beans,
  ),
  MenuItem(
    id: 'ethiopia',
    name: 'Ethiopia Yirgacheffe',
    blurb: 'Jasmine, bergamot, washed',
    price: 820,
    category: 'Beans',
    kind: ItemKind.beans,
  ),
  MenuItem(
    id: 'sumatra',
    name: 'Sumatra Mandheling',
    blurb: 'Cedar, cocoa, heavy body',
    price: 780,
    category: 'Beans',
    kind: ItemKind.beans,
  ),
];

const stores = <StoreSpot>[
  StoreSpot(
    id: 'bandra',
    name: 'Aurelia Bandra',
    address: 'Hill Road, Bandra West',
    hours: 'Open · closes 11:00 PM',
    distance: '1.2 km',
    closes: '11:00 PM',
  ),
  StoreSpot(
    id: 'colaba',
    name: 'Aurelia Colaba',
    address: 'Causeway, Colaba',
    hours: 'Open · closes 10:00 PM',
    distance: '3.4 km',
    closes: '10:00 PM',
  ),
  StoreSpot(
    id: 'powai',
    name: 'Aurelia Powai',
    address: 'Hiranandani, Powai',
    hours: 'Open · closes 11:30 PM',
    distance: '8.1 km',
    closes: '11:30 PM',
  ),
];

MenuItem itemById(String id) => catalog.firstWhere((e) => e.id == id);

const popularIds = [
  'flatwhite',
  'coldbrew',
  'iced-latte',
  'cappuccino',
  'hazelnut'
];

const sweetnessStops = ['None', 'Light', 'Medium', 'Extra', 'Sweet'];
const milkOptions = ['Whole', 'Skim', 'Oat milk', 'Almond'];
const sizeOptions = [
  ('Small', '12 oz'),
  ('Medium', '16 oz'),
  ('Large', '20 oz'),
];
