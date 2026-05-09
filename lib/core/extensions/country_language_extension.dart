extension CountryLanguageExtension on String {
  String get getLanguageCodeFromCountry {
    switch (toUpperCase()) {
      // Arabic
      case 'EG':
      case 'SA':
      case 'AE':
      case 'IQ':
      case 'DZ':
      case 'MA':
      case 'TN':
      case 'LY':
      case 'JO':
      case 'KW':
      case 'QA':
      case 'BH':
      case 'OM':
      case 'YE':
      case 'SY':
      case 'LB':
        return 'ar';

      // German
      case 'DE':
      case 'AT':
        return 'de';
        
      // English
      case 'US':
      case 'GB':
      case 'CA':
      case 'AU':
      case 'NZ':
      case 'IE':
        return 'en';

      // Spanish
      case 'ES':
      case 'MX':
      case 'AR':
      case 'CO':
      case 'CL':
      case 'PE':
        return 'es';

      // French
      case 'FR':
      case 'BE':
      case 'SN':
      case 'CI':
        return 'fr';

      // Hebrew
      case 'IL':
        return 'he';

      // Italian
      case 'IT':
        return 'it';

      // Dutch
      case 'NL':
        return 'nl';

      // Norwegian
      case 'NO':
        return 'no';

      // Portuguese
      case 'PT':
      case 'BR':
        return 'pt';

      // Russian
      case 'RU':
        return 'ru';

      // Swedish
      case 'SE':
        return 'sv';

      // Urdu
      case 'PK':
        return 'ud';

      // Chinese
      case 'CN':
      case 'TW':
      case 'HK':
        return 'zh';

      // Default fallback
      default:
        return 'en';
    }
  }
}
