import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_state.dart';
import 'models.dart';
import 'screens/bag_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/confirmed_screen.dart';
import 'screens/customise_screen.dart';
import 'screens/shell.dart';
import 'screens/tracking_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = AppState();
  await state.load();
  runApp(AureliaApp(state: state));
}

class AureliaApp extends StatelessWidget {
  const AureliaApp({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: ListenableBuilder(
        listenable: state,
        builder: (context, _) {
          final c = state.colors;
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Aurelia',
            theme: aureliaTheme(c),
            builder: (context, child) {
              return AnnotatedRegion<SystemUiOverlayStyle>(
                value: SystemUiOverlayStyle(
                  statusBarColor: Colors.transparent,
                  statusBarIconBrightness:
                      c.dark ? Brightness.light : Brightness.dark,
                  systemNavigationBarColor: c.nav,
                  systemNavigationBarIconBrightness:
                      c.dark ? Brightness.light : Brightness.dark,
                ),
                child: child ?? const SizedBox.shrink(),
              );
            },
            home: state.entered ? const MainShell() : const WelcomeScreen(),
            onGenerateRoute: (settings) {
              switch (settings.name) {
                case '/bag':
                  return _page(const BagScreen());
                case '/checkout':
                  return _page(const CheckoutScreen());
                case '/confirmed':
                  return _page(const ConfirmedScreen());
                case '/tracking':
                  return _page(const TrackingScreen());
                case '/customise':
                  final item = settings.arguments as MenuItem;
                  return _page(CustomiseScreen(item: item));
              }
              return null;
            },
          );
        },
      ),
    );
  }
}

PageRouteBuilder<void> _page(Widget child) {
  return PageRouteBuilder(
    pageBuilder: (_, __, ___) => child,
    transitionDuration: const Duration(milliseconds: 260),
    reverseTransitionDuration: const Duration(milliseconds: 200),
    transitionsBuilder: (_, anim, __, page) {
      final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween(begin: const Offset(0, 0.04), end: Offset.zero)
              .animate(curved),
          child: page,
        ),
      );
    },
  );
}
