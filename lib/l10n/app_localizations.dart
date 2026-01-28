import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en', ''),
  ];

  // Titles
  String get appTitle => _localized('app_title', 'Avatar Demo');
  String get allAvatars => _localized('all_avatars', 'All avatars');
  String get chooseImplementation => _localized('choose_implementation', 'Choose Implementation');

  // Filters
  String get gender => _localized('gender', 'Gender');
  String get age => _localized('age', 'Age');
  String get pose => _localized('pose', 'Pose');
  String get clearAll => _localized('clear_all', 'Clear all');
  String get clearFilters => _localized('clear_filters', 'Clear filters');
  String get save => _localized('save', 'Save');

  // Filter Options
  String get men => _localized('men', 'Men');
  String get women => _localized('women', 'Women');
  String get youngAdults => _localized('young_adults', 'Young adults');
  String get adults => _localized('adults', 'Adults');
  String get middleAged => _localized('middle_aged', 'Middle-aged adults');
  String get olderAdults => _localized('older_adults', 'Older adults');
  String get standing => _localized('standing', 'Standing');
  String get sitting => _localized('sitting', 'Sitting');
  String get selfie => _localized('selfie', 'Selfie');
  String get carSelfie => _localized('car_selfie', 'Car selfie');
  String get walking => _localized('walking', 'Walking');

  // Empty State
  String get nothingFound => _localized('nothing_found', 'Nothing was found');
  String get usingTheseFilters => _localized('using_these_filters', 'using these filters');

  // Errors
  String get errorLoadingAvatars => _localized('error_loading_avatars', 'Failed to load avatars');
  String get errorApplyingFilters => _localized('error_applying_filters', 'Failed to apply filters');

  String _localized(String key, String defaultValue) {
    // Simple implementation - in production, use ARB files or similar
    return defaultValue;
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return locale.languageCode == 'en';
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
