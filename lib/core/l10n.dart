import 'package:flutter/widgets.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) => Localizations.of<AppLocalizations>(context, AppLocalizations)!;

  static const _values = {
    'en': {
      'title': 'Mini E‑Commerce',
      'cart': 'Cart',
      'add_to_cart': 'Add to Cart',
      'retry': 'Retry',
      'no_internet': 'No internet. Showing cached data.',
      'total': 'Total',
      'quantity': 'Quantity',
    },
    'hi': {
      'title': 'मिनी ई‑कॉमर्स',
      'cart': 'कार्ट',
      'add_to_cart': 'कार्ट में जोड़ें',
      'retry': 'फिर से प्रयास करें',
      'no_internet': 'इंटरनेट नहीं। कैश किया डेटा दिखा रहे हैं।',
      'total': 'कुल',
      'quantity': 'मात्रा',
    }
  };

  String t(String key) => _values[locale.languageCode]?[key] ?? _values['en']![key]!;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'hi'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);

  @override
  bool shouldReload(covariant LocalizationsDelegate old) => false;
}
