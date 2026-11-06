import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models.dart';
import 'theme.dart';

class AppState extends ChangeNotifier {
  AureliaThemeId themeId = AureliaThemeId.espresso;
  bool entered = false;
  String name = 'Maya Kapoor';
  String email = 'maya@aurelia.coffee';
  String address = '14 Maple Lane, Bandra West';
  String landmark = 'Leave with the lobby desk';
  int tab = 0;
  String category = 'Hot';
  String search = '';
  String slot = 'ASAP';
  String payment = 'Cash on delivery';
  int tip = 10;
  bool promo = true;
  String? promoError;
  String storeId = 'bandra';
  int points = 1240;
  int nextOrder = 2042;
  PastOrder? activeOrder;
  final List<CartLine> cart = [];
  final List<PastOrder> history = [];

  AureliaColors get colors => AureliaColors.byId(themeId);

  StoreSpot get store => stores.firstWhere((s) => s.id == storeId);

  int get count => cart.fold(0, (s, l) => s + l.qty);
  int get subtotal => cart.fold(0, (s, l) => s + l.total);
  int get discount => promo && cart.isNotEmpty ? 40 : 0;
  int get delivery => cart.isEmpty ? 0 : 30;
  int get bagTotal {
    final n = subtotal - discount + delivery;
    return n < 0 ? 0 : n;
  }

  int get total => bagTotal + (cart.isEmpty ? 0 : tip);

  int get etaMin => switch (slot) {
        'ASAP' => 8,
        'In 30 min' => 30,
        _ => 60,
      };

  String get etaCopy =>
      slot == 'ASAP' ? 'Arrives in 25 to 30 min' : 'Arrives in $etaMin min';

  String get paymentShort {
    if (payment.startsWith('Cash')) return 'cash on delivery';
    if (payment == 'UPI') return 'UPI';
    return 'card';
  }

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString('theme');
      if (saved != null) {
        themeId = AureliaThemeId.values.firstWhere(
          (t) => t.name == saved,
          orElse: () => AureliaThemeId.espresso,
        );
      }
      name = prefs.getString('name') ?? name;
      email = prefs.getString('email') ?? email;
      address = prefs.getString('address') ?? address;
      landmark = prefs.getString('landmark') ?? landmark;
      points = prefs.getInt('points') ?? points;
    } catch (e) {
      debugPrint('Aurelia storage load fallback: $e');
    }
    _seedCart();
    notifyListeners();
  }

  void _seedCart() {
    if (cart.isNotEmpty) return;
    cart.add(CartLine(
      item: itemById('caramel-iced'),
      options: const LineOptions(
          size: 'Medium', shots: 2, milk: 'Oat milk', sweetness: 'Medium'),
    ));
    cart.add(CartLine(
      item: itemById('flatwhite'),
      options: const LineOptions(
          size: 'Small', shots: 2, milk: 'Whole', sweetness: 'Medium'),
    ));
  }

  Future<void> _persist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('theme', themeId.name);
      await prefs.setString('name', name);
      await prefs.setString('email', email);
      await prefs.setString('address', address);
      await prefs.setString('landmark', landmark);
      await prefs.setInt('points', points);
    } catch (e) {
      debugPrint('Aurelia storage persist fallback: $e');
    }
  }

  void setTheme(AureliaThemeId id) {
    themeId = id;
    notifyListeners();
    _persist();
  }

  void enter({String? nextName, String? nextEmail}) {
    if (nextName != null && nextName.trim().isNotEmpty) {
      name = nextName.trim();
    }
    if (nextEmail != null && nextEmail.trim().isNotEmpty) {
      email = nextEmail.trim();
    }
    entered = true;
    tab = 0;
    notifyListeners();
    _persist();
  }

  void signOut() {
    entered = false;
    tab = 0;
    notifyListeners();
  }

  void setTab(int i) {
    tab = i;
    notifyListeners();
  }

  void openCategory(String cat) {
    category = cat;
    search = '';
    tab = 1;
    notifyListeners();
  }

  void setSearch(String value) {
    search = value;
    notifyListeners();
  }

  void setCategory(String cat) {
    category = cat;
    notifyListeners();
  }

  void updateProfile({
    required String nextName,
    required String nextAddress,
    required String nextLandmark,
  }) {
    if (nextName.trim().isNotEmpty) name = nextName.trim();
    if (nextAddress.trim().isNotEmpty) address = nextAddress.trim();
    landmark = nextLandmark.trim().isEmpty ? landmark : nextLandmark.trim();
    notifyListeners();
    _persist();
  }

  void selectStore(String id) {
    storeId = id;
    notifyListeners();
  }

  void addLine(MenuItem item, LineOptions options, int qty) {
    final draft = CartLine(item: item, options: options, qty: qty);
    final i = cart.indexWhere((l) => l.id == draft.id);
    if (i >= 0) {
      cart[i].qty += qty;
    } else {
      cart.add(draft);
    }
    notifyListeners();
  }

  void addQuick(MenuItem item) {
    final options = item.isDrink
        ? LineOptions(
            size: 'Medium',
            shots: item.kind == ItemKind.espresso ? 1 : 2,
            milk: item.kind == ItemKind.espresso ? '' : 'Oat milk',
          )
        : const LineOptions(size: '', shots: 0, milk: '', sweetness: '');
    addLine(item, options, 1);
  }

  void setQty(CartLine line, int qty) {
    if (qty <= 0) {
      cart.remove(line);
    } else {
      line.qty = qty;
    }
    notifyListeners();
  }

  void setSlot(String value) {
    slot = value;
    notifyListeners();
  }

  void setPayment(String value) {
    payment = value;
    notifyListeners();
  }

  void setTip(int value) {
    tip = value;
    notifyListeners();
  }

  void applyPromo(String code) {
    if (code.trim().toUpperCase() == 'AURELIA') {
      promo = true;
      promoError = null;
    } else {
      promo = false;
      promoError = "That code isn't active";
    }
    notifyListeners();
  }

  void clearPromo() {
    promo = false;
    promoError = null;
    notifyListeners();
  }

  PastOrder placeOrder() {
    final earned = (total / 10).round();
    final order = PastOrder(
      number: nextOrder,
      when: 'Just now',
      points: earned,
      total: total,
      payment: payment,
      lines: cart.map((l) => l.item.name).toList(),
    );
    nextOrder += 1;
    points += earned;
    history.insert(0, order);
    activeOrder = order;
    cart.clear();
    promo = false;
    notifyListeners();
    _persist();
    return order;
  }
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
      : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope missing');
    return scope!.notifier!;
  }
}

extension AureliaCtx on BuildContext {
  AppState get app => AppScope.of(this);
  AureliaColors get colors => app.colors;
}

String greetingForNow() {
  final h = DateTime.now().hour;
  if (h < 12) return 'Good morning';
  if (h < 17) return 'Good afternoon';
  return 'Good evening';
}

String firstName(String full) {
  final parts = full.trim().split(RegExp(r'\s+'));
  return parts.isEmpty || parts.first.isEmpty ? 'there' : parts.first;
}
