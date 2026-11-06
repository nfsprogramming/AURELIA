import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:aurelia/app_state.dart';
import 'package:aurelia/models.dart';
import 'package:aurelia/theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AppState Tests', () {
    late AppState state;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      state = AppState();
      await state.load();
    });

    test('Initial state loads defaults and seeds cart', () {
      expect(state.entered, isFalse);
      expect(state.name, equals('Maya Kapoor'));
      expect(state.themeId, equals(AureliaThemeId.espresso));
      expect(state.cart.length, equals(2));
      expect(state.promo, isTrue);
      expect(state.discount, equals(40));
    });

    test('Theme switching updates themeId and colors', () {
      state.setTheme(AureliaThemeId.cream);
      expect(state.themeId, equals(AureliaThemeId.cream));
      expect(state.colors.id, equals(AureliaThemeId.cream));

      state.setTheme(AureliaThemeId.amber);
      expect(state.themeId, equals(AureliaThemeId.amber));
      expect(state.colors.id, equals(AureliaThemeId.amber));
    });

    test('Cart price calculations and customization extras', () {
      final initialCount = state.count;
      expect(initialCount, equals(2));

      // Test pricing logic
      final caramelItem = itemById('caramel-iced');
      const mediumOptions = LineOptions(size: 'Medium', shots: 2);
      expect(mediumOptions.extraFor(caramelItem), equals(0));

      const largeThreeShots = LineOptions(size: 'Large', shots: 3);
      // Large (+20) + 1 extra shot (+30) = 50
      expect(largeThreeShots.extraFor(caramelItem), equals(50));

      const smallOptions = LineOptions(size: 'Small', shots: 2);
      // Small (-20)
      expect(smallOptions.extraFor(caramelItem), equals(-20));
    });

    test('Promo code application and removal', () {
      expect(state.promo, isTrue);
      expect(state.discount, equals(40));

      state.clearPromo();
      expect(state.promo, isFalse);
      expect(state.discount, equals(0));

      // Reapply valid code
      state.applyPromo('AURELIA');
      expect(state.promo, isTrue);
      expect(state.promoError, isNull);

      // Apply invalid code
      state.applyPromo('INVALID123');
      expect(state.promo, isFalse);
      expect(state.promoError, isNotNull);
    });

    test('Order placement clears cart and updates points', () {
      final initialPoints = state.points;
      final initialTotal = state.total;
      expect(initialTotal, greaterThan(0));

      final order = state.placeOrder();
      expect(state.cart, isEmpty);
      expect(state.activeOrder, isNotNull);
      expect(state.activeOrder!.number, equals(order.number));
      expect(state.points, equals(initialPoints + (initialTotal / 10).round()));
      expect(state.history.length, equals(1));
    });
  });

  group('Model catalog and store tests', () {
    test('Menu catalog has all required items and categories', () {
      expect(catalog, isNotEmpty);
      expect(categories,
          containsAll(['Hot', 'Iced', 'Cold brew', 'Bakes', 'Beans']));
      expect(stores.length, greaterThanOrEqualTo(3));
    });
  });
}
