import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../features/catalog/views/home_page.dart';
import '../features/cart/views/cart_page.dart';
import '../features/detail/views/product_detail_page.dart';
import 'l10n.dart';
import 'theme.dart';

class MiniApp extends StatefulWidget {
  const MiniApp({super.key});

  @override
  State<MiniApp> createState() => _MiniAppState();
}

class _MiniAppState extends State<MiniApp> {
  ThemeMode _mode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _mode = _mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini E‑Commerce',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _mode,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('hi')],
      builder: (context, child) => ResponsiveBreakpoints.builder(
        child: child!,
        breakpoints: [
          const Breakpoint(start: 0, end: 450, name: MOBILE),
          const Breakpoint(start: 451, end: 800, name: TABLET),
          const Breakpoint(start: 801, end: 1920, name: DESKTOP),
        ],
      ),
      routes: {
        '/': (_) => HomePage(onToggleTheme: _toggleTheme),
        CartPage.route: (_) => const CartPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == ProductDetailPage.route && settings.arguments != null) {
          return MaterialPageRoute(
            builder: (_) => ProductDetailPage(product: settings.arguments as Map<String, dynamic>),
          );
        }
        return null;
      },
    );
  }
}
