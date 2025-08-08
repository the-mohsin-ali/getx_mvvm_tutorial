import 'package:get/get.dart';

class Languages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'email_hint': 'Email',
      'internet_exception':
          "We're unable to show results.\nPlease check your data\nconnection",
      'general_exception':
          "We're unable to process your request.\nPlease try again later",
      'welcome_back' : "Welcome\nBack",  
      'login' : "Login",
      'password_hint' : "Password",
    },
    'ur_PK': {
      'email_hint': 'ای میل',
      'internet_exception':
          'ہم نتائج ظاہر کرنے سے قاصر ہیں۔\nبراہ کرم اپنا انٹرنیٹ کنکشن چیک کریں',
      'general_exception':
          'ہم آپ کی درخواست پر عملدرآمد کرنے سے قاصر ہیں۔\nبراہ کرم بعد میں دوبارہ کوشش کریں',
      'welcome_back' : "خوش آمدید",
      'login' : "لاگ ان",
      'password_hint' : "پاس ورڈ",
    },
  };
}
