class AppText {
  static const Map<String, Map<String, String>> values = {
    'en': {
      'title': 'Electrical Load Calculator',
      'history': 'History',
      'calculate': 'Calculate',
      'clear': 'Clear',
      'appliance': 'Appliance Name',
      'voltage': 'Voltage',
      'current': 'Current',
      'hours': 'Usage Hours per Day',
      'rate': 'Electricity Rate',
      'saved': 'Calculation saved to history',
      'empty': 'No saved calculations yet.',
      'cleared': 'History cleared',
      'result_for': 'Result for',
      'required': 'This field is required',
      'invalid': 'Enter a valid number',
      'greater': 'Value must be greater than 0',

      'power': 'Power',
      'daily_energy': 'Daily Energy',
      'monthly_energy': 'Monthly Energy',
      'cost': 'Estimated Cost',
    },
    'am': {
      'title': 'የኤሌክትሪክ ጭነት ማስላት',
      'history': 'ታሪክ',
      'calculate': 'አስላ',
      'clear': 'አጥፋ',
      'appliance': 'መሳሪያ ስም',
      'voltage': 'ቮልቴጅ',
      'current': 'አምፔር',
      'hours': 'በቀን የሚጠቀሙት ሰዓት',
      'rate': 'የኤሌክትሪክ ዋጋ',
      'saved': 'ወደ ታሪክ ተቀምጧል',
      'empty': 'ምንም መረጃ የለም',
      'cleared': 'ታሪክ ተሰርዟል',
      'result_for': 'ውጤት ለ',
      'power': 'ኃይል (Power)',
      'daily_energy': 'የቀን ኃይል',
      'monthly_energy': 'የወር ኃይል',
      'cost': 'የወር ዋጋ',
      'required': 'ይህ መስክ አስፈላጊ ነው',
      'invalid': 'ትክክለኛ ቁጥር አስገባ',
      'greater': 'ከ 0 በላይ መሆን አለበት',
      'appliance_hint': 'ፋን፣ ሂተር፣ ሞተር',
    },
  };

  static String t(String key, String lang) {
    return values[lang]?[key]
        ?? values['en']?[key]
        ?? key;
  }}