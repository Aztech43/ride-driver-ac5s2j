import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'ar', 'ur'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) {
    final map = kTranslationsMap[key] ?? const {};
    final fullKey = locale.toString();
    String? v = map[fullKey];
    if (v == null || v.isEmpty) {
      v = map[locale.languageCode];
    }
    if (v == null || v.isEmpty) {
      v = map['en'];
    }
    return v ?? '';
  }

  String getVariableText({
    String? enText = '',
    String? arText = '',
    String? urText = '',
  }) =>
      [enText, arText, urText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // UserLocationPage
  {
    'unpbn6u3': {
      'en': 'Tracking Order',
      'ar': '',
      'ur': '',
    },
    'iwcz8qhz': {
      'en': 'Current Order',
      'ar': '',
      'ur': '',
    },
    'f3uc4doa': {
      'en': 'Pick Up: ',
      'ar': '',
      'ur': '',
    },
    'heb4pkhc': {
      'en': 'Drop Off: ',
      'ar': '',
      'ur': '',
    },
    'qj1vnhb4': {
      'en': 'Distance',
      'ar': '',
      'ur': '',
    },
    'zyc6o1yk': {
      'en': 'ETA',
      'ar': '',
      'ur': '',
    },
    'ud91i2b2': {
      'en': 'Earnings',
      'ar': '',
      'ur': '',
    },
    'uclnmfy7': {
      'en': 'Home',
      'ar': 'بيت',
      'ur': 'گھر',
    },
  },
  // CreateStart
  {
    'q7fukmwj': {
      'en': 'Qafilah',
      'ar': 'القافلة',
      'ur': 'قافلہ',
    },
    'r3478cm4': {
      'en': '.Hero',
      'ar': '.بطل',
      'ur': '.ہیرو',
    },
    'l3g3h39w': {
      'en': 'Create an account',
      'ar': 'إنشاء حساب',
      'ur': 'ایک اکاؤنٹ بنائیں',
    },
    'ahm6qxu5': {
      'en': 'Let\'s get started by filling out the form below.',
      'ar': 'لنبدأ بملء النموذج أدناه.',
      'ur': 'آئیے نیچے دیئے گئے فارم کو پُر کرکے شروعات کریں۔',
    },
    'oclxbex8': {
      'en': 'Email',
      'ar': 'بريد إلكتروني',
      'ur': 'ای میل',
    },
    'uo7chr3v': {
      'en': 'Confirm Password',
      'ar': 'تأكيد كلمة المرور',
      'ur': 'پاس ورڈ کی تصدیق کریں۔',
    },
    'mwtznflx': {
      'en': 'Password',
      'ar': 'كلمة المرور',
      'ur': 'پاس ورڈ',
    },
    'hqp203jb': {
      'en': 'Email is required',
      'ar': '',
      'ur': '',
    },
    'zpoce3wu': {
      'en': 'Must be greater than 10 characters.',
      'ar': '',
      'ur': '',
    },
    'n797jiql': {
      'en': 'Incorrect Format',
      'ar': '',
      'ur': '',
    },
    'o87ojz7o': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
      'ur': '',
    },
    'tgbmv64i': {
      'en': 'Confirm Password is required',
      'ar': '',
      'ur': '',
    },
    '9rdcpfro': {
      'en': 'Must be greater than 8 characters.',
      'ar': '',
      'ur': '',
    },
    'ymx2bu89': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
      'ur': '',
    },
    'ssh00jo2': {
      'en': 'Password is required',
      'ar': '',
      'ur': '',
    },
    '89m4103g': {
      'en': 'Must be greater than 8 characters.',
      'ar': '',
      'ur': '',
    },
    'fwit7vvb': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
      'ur': '',
    },
    'ny819lvn': {
      'en': 'Create Account',
      'ar': 'إنشاء حساب',
      'ur': 'اکاؤنٹ بنائیں',
    },
    's99hjus7': {
      'en': 'Already have an account? ',
      'ar': 'هل لديك حساب بالفعل؟',
      'ur': 'پہلے سے ہی اکاؤنٹ ہے؟',
    },
    'zpxzksdq': {
      'en': 'Sign In here',
      'ar': 'تسجيل الدخول هنا',
      'ur': 'یہاں سائن ان کریں۔',
    },
    'k6whuv33': {
      'en': 'Additional options:',
      'ar': 'خيارات إضافية:',
      'ur': 'اضافی اختیارات:',
    },
    'g6fakrp0': {
      'en': 'Continue with Google',
      'ar': 'متابعة مع جوجل',
      'ur': 'گوگل کے ساتھ جاری رکھیں',
    },
    'z7o6np1i': {
      'en': 'Continue with Apple',
      'ar': 'متابعة مع Apple',
      'ur': 'ایپل کے ساتھ جاری رکھیں',
    },
    'ftrbbere': {
      'en': 'Home',
      'ar': '',
      'ur': '',
    },
  },
  // LoginStart
  {
    'afl426z0': {
      'en': 'Qafilah',
      'ar': '',
      'ur': '',
    },
    'cy88q6c6': {
      'en': '.Hero',
      'ar': '',
      'ur': '',
    },
    'ycsk10sx': {
      'en': 'Login',
      'ar': 'تسجيل الدخول',
      'ur': 'لاگ ان',
    },
    'yil4ta4d': {
      'en': 'Let\'s get started by filling out the form below.',
      'ar': '',
      'ur': '',
    },
    'n67oelpw': {
      'en': 'Email',
      'ar': '',
      'ur': '',
    },
    'g591sb0v': {
      'en': 'Password',
      'ar': '',
      'ur': '',
    },
    '5sis4isc': {
      'en': 'Login',
      'ar': 'تسجيل الدخول',
      'ur': 'لاگ ان',
    },
    'jlhiqgvw': {
      'en': 'Don\'t have an account? ',
      'ar': 'ليس لديك حساب؟',
      'ur': 'اکاؤنٹ نہیں ہے؟',
    },
    'lr62k22r': {
      'en': 'Create an account!',
      'ar': 'إنشاء حساب!',
      'ur': 'ایک اکاؤنٹ بنائیں!',
    },
    '23obytfy': {
      'en': 'Additional options:',
      'ar': '',
      'ur': '',
    },
    'pc1s7168': {
      'en': 'Continue with Google',
      'ar': 'متابعة مع جوجل',
      'ur': 'گوگل کے ساتھ جاری رکھیں',
    },
    'l1i70f1l': {
      'en': 'Continue with Apple',
      'ar': 'متابعة مع Apple',
      'ur': 'ایپل کے ساتھ جاری رکھیں',
    },
    'xc6lpdjh': {
      'en': 'Forgot Password? ',
      'ar': 'هل نسيت كلمة السر؟',
      'ur': 'پاس ورڈ بھول گئے؟',
    },
    'j5w9y5h9': {
      'en': 'Reset It Now',
      'ar': 'إعادة تعيينه الآن',
      'ur': 'اسے ابھی ری سیٹ کریں۔',
    },
    'm5uz3fol': {
      'en': 'Home',
      'ar': '',
      'ur': '',
    },
  },
  // PhoneValidate
  {
    'lzwe44to': {
      'en': 'Qafilah',
      'ar': '',
      'ur': '',
    },
    '39audbce': {
      'en': '.Hero',
      'ar': '',
      'ur': '',
    },
    '5r38yjpp': {
      'en': 'Validate Phone Number',
      'ar': 'التحقق من صحة رقم الهاتف',
      'ur': 'فون نمبر کی توثیق کریں۔',
    },
    'tlasq64a': {
      'en': 'Input your number below in order to continue.',
      'ar': 'أدخل رقمك أدناه للمتابعة.',
      'ur': 'جاری رکھنے کے لیے نیچے اپنا نمبر درج کریں۔',
    },
    'ja35kk46': {
      'en': 'Select your country...',
      'ar': 'اختر بلدك...',
      'ur': 'اپنا ملک منتخب کریں...',
    },
    'cg9f70zz': {
      'en': 'Search...',
      'ar': 'يبحث...',
      'ur': 'تلاش کریں...',
    },
    'ffhkji29': {
      'en': 'Your phone number...',
      'ar': 'رقم هاتفك...',
      'ur': 'آپ کا فون نمبر...',
    },
    '85217oan': {
      'en': 'Verify',
      'ar': 'يؤكد',
      'ur': 'تصدیق کریں۔',
    },
    '5kcrocg2': {
      'en': 'Home',
      'ar': '',
      'ur': '',
    },
  },
  // VerifyPhone
  {
    'q0v1mnaw': {
      'en': 'Qafilah',
      'ar': '',
      'ur': '',
    },
    'ps832bmy': {
      'en': '.Hero',
      'ar': '',
      'ur': '',
    },
    'o694jbxc': {
      'en': 'Verification Code',
      'ar': 'رمز التحقق',
      'ur': 'تصدیقی کوڈ',
    },
    'jmpzdy6j': {
      'en': 'Enter the 6 digit code that you received at: ',
      'ar': 'أدخل الرمز المكون من 6 أرقام الذي تلقيته في:',
      'ur': '6 ہندسوں کا کوڈ درج کریں جو آپ کو موصول ہوا ہے:',
    },
    '07dnr0dx': {
      'en': ' change number?',
      'ar': 'تغيير الرقم؟',
      'ur': 'نمبر تبدیل کریں؟',
    },
    'ff72wtot': {
      'en': 'Resend will be available in:',
      'ar': 'ستكون إعادة الإرسال متاحة في:',
      'ur': 'دوبارہ بھیجنا اس میں دستیاب ہوگا:',
    },
    '5qus122m': {
      'en': ' s',
      'ar': 'س',
      'ur': 's',
    },
    '94z8k7qf': {
      'en': 'Didn\'t get the code?',
      'ar': 'لم تحصل على الرمز؟',
      'ur': 'کوڈ نہیں ملا؟',
    },
    'd3h12xps': {
      'en': 'Resend',
      'ar': 'إعادة الإرسال',
      'ur': 'دوبارہ بھیجیں۔',
    },
    'c4a1d26z': {
      'en': 'Continue',
      'ar': 'يكمل',
      'ur': 'جاری رکھیں',
    },
    '0h9c165j': {
      'en': 'Home',
      'ar': '',
      'ur': '',
    },
  },
  // auth_3_ForgotPassword
  {
    'nuqna7v6': {
      'en': 'Qafilah',
      'ar': '',
      'ur': '',
    },
    'hasss6ox': {
      'en': '.Hero',
      'ar': '',
      'ur': '',
    },
    'uard0ziy': {
      'en': 'Forgot Password',
      'ar': 'هل نسيت كلمة السر',
      'ur': 'پاس ورڈ بھول گئے۔',
    },
    'e7ap4uy8': {
      'en': 'Enter your email below in order be sent a reset password link.',
      'ar':
          'أدخل بريدك الإلكتروني أدناه حتى يتم إرسال رابط إعادة تعيين كلمة المرور إليك.',
      'ur': 'ری سیٹ پاس ورڈ کا لنک بھیجنے کے لیے نیچے اپنا ای میل درج کریں۔',
    },
    'i3rml8gc': {
      'en': 'Your email address...',
      'ar': 'عنوان بريدك  الإلكتروني...',
      'ur': 'آپ کا ای میل پتہ...',
    },
    'c0h5eb6z': {
      'en': 'Send Reset Link',
      'ar': 'إرسال رابط إعادة التعيين',
      'ur': 'ری سیٹ لنک بھیجیں۔',
    },
    '29vy5t3e': {
      'en': 'Home',
      'ar': '',
      'ur': '',
    },
  },
  // Home
  {
    'wqwkagoh': {
      'en': 'Below is a summary of your day.',
      'ar': 'فيما يلي ملخص ليومك.',
      'ur': 'ذیل میں آپ کے دن کا خلاصہ ہے۔',
    },
    'cvc33z7t': {
      'en': 'Total Orders',
      'ar': 'إجمالي الطلبات',
      'ur': 'کل آرڈرز',
    },
    '7yb9488m': {
      'en': 'Orders Today',
      'ar': 'الطلبات اليوم',
      'ur': 'آج ہی آرڈر کریں۔',
    },
    'ej6q8chw': {
      'en': 'Total OMR',
      'ar': 'إجمالي الدخل',
      'ur': 'کل آمدنی',
    },
    'wl9zeny0': {
      'en': 'Order ',
      'ar': 'طلب',
      'ur': 'آرڈر',
    },
    'zwy9wfci': {
      'en': 'tracking',
      'ar': 'التتبع',
      'ur': 'ٹریکنگ',
    },
    'u0b8fns0': {
      'en': 'Current Delivery',
      'ar': '',
      'ur': '',
    },
    'rtlfszp5': {
      'en': 'PICKUP',
      'ar': '',
      'ur': '',
    },
    'sd7kj7as': {
      'en': 'DELIVERY',
      'ar': '',
      'ur': '',
    },
    'a0l9069r': {
      'en': 'New ',
      'ar': 'جديد',
      'ur': 'نیا',
    },
    'xpzyjlwl': {
      'en': 'orders',
      'ar': 'طلبات',
      'ur': 'احکامات',
    },
    '95xa1dbg': {
      'en': 'Accept',
      'ar': '',
      'ur': '',
    },
    'cu0som05': {
      'en': 'Home',
      'ar': '',
      'ur': '',
    },
  },
  // ProfileSettings
  {
    'v4rnguun': {
      'en': 'Qafila',
      'ar': '',
      'ur': '',
    },
    'f4dm72al': {
      'en': 'Tech.',
      'ar': '',
      'ur': '',
    },
    'l04vi362': {
      'en': 'Platform Navigation',
      'ar': '',
      'ur': '',
    },
    'bevvp6k0': {
      'en': 'Support Center',
      'ar': '',
      'ur': '',
    },
    'z2d24gwm': {
      'en': 'Payment methods',
      'ar': '',
      'ur': '',
    },
    '0ylfqt2p': {
      'en': 'Active Vehicle',
      'ar': '',
      'ur': '',
    },
    'sc6m5oto': {
      'en': 'Gatepass',
      'ar': '',
      'ur': '',
    },
    'cp4j4cco': {
      'en': 'Light Mode',
      'ar': '',
      'ur': '',
    },
    'kvhzkirg': {
      'en': 'Dark Mode',
      'ar': '',
      'ur': '',
    },
    'ujoedz4o': {
      'en': 'Your Account',
      'ar': 'حسابك',
      'ur': 'آپ کا اکاؤنٹ',
    },
    'rq8r23rk': {
      'en': 'Active',
      'ar': 'نشيط',
      'ur': 'فعال',
    },
    'pgotie2y': {
      'en': 'Driver Profile',
      'ar': 'تعديل الملف الشخصي',
      'ur': 'پروفائل میں ترمیم کریں۔',
    },
    'j7rkugkz': {
      'en': 'App Settings',
      'ar': 'إعدادات التطبيق',
      'ur': 'ایپ کی ترتیبات',
    },
    '1js3ob20': {
      'en': 'Settings',
      'ar': 'إعدادات',
      'ur': 'ترتیبات',
    },
    '5ysc19he': {
      'en': 'Terms of Service',
      'ar': 'شروط الخدمة',
      'ur': 'سروس کی شرائط',
    },
    'ctr23cbg': {
      'en': 'Log Out',
      'ar': 'تسجيل الخروج',
      'ur': 'لاگ آؤٹ کریں۔',
    },
    '7mzvm8ta': {
      'en': 'Profile',
      'ar': 'حساب تعريفي',
      'ur': 'پروفائل',
    },
  },
  // Settings
  {
    'edyei6ek': {
      'en': 'Settings',
      'ar': 'إعدادات الحساب',
      'ur': 'اکاؤنٹ کی ترتیبات',
    },
    '6p022tu4': {
      'en':
          'Choose what notifcations you want to recieve below and we will update the settings.',
      'ar': 'يرجى تقييم خياراتك أدناه.',
      'ur': 'براہ کرم ذیل میں اپنے اختیارات کا جائزہ لیں۔',
    },
    'alir0rq4': {
      'en': 'Push Notifications',
      'ar': '',
      'ur': '',
    },
    'llkv5585': {
      'en':
          'Receive Push notifications from our application on a semi regular basis.',
      'ar': '',
      'ur': '',
    },
    'a43c9h4m': {
      'en': 'Email Notifications',
      'ar': '',
      'ur': '',
    },
    'xqxgp44a': {
      'en':
          'Receive email notifications from our marketing team about new features.',
      'ar': '',
      'ur': '',
    },
    'usmn1461': {
      'en': 'Location Services',
      'ar': '',
      'ur': '',
    },
    '9bsn9q0l': {
      'en':
          'Allow us to track your location, this helps keep track of spending and keeps you safe.',
      'ar': '',
      'ur': '',
    },
    '3hnuhrf6': {
      'en': 'Save Changes',
      'ar': '',
      'ur': '',
    },
    'jji42q43': {
      'en': 'Follow us on',
      'ar': 'تابعونا على',
      'ur': 'ہمیں فالو کریں۔',
    },
    'amnu8h17': {
      'en': 'App Versions',
      'ar': 'إصدارات التطبيق',
      'ur': 'ایپ کے ورژن',
    },
    'hac271l5': {
      'en': 'v0.0.1',
      'ar': 'الإصدار 0.0.1',
      'ur': 'v0.0.1',
    },
    'weee1097': {
      'en': 'Home',
      'ar': '',
      'ur': '',
    },
  },
  // profile_Edit
  {
    'tbhzxryy': {
      'en': 'Change Photo',
      'ar': 'تغيير الصورة',
      'ur': 'تصویر تبدیل کریں۔',
    },
    'z0ak5emp': {
      'en': 'Display Name',
      'ar': 'الاسم الكامل',
      'ur': 'پورا نام',
    },
    '4te2j8bd': {
      'en': 'Your full name...',
      'ar': 'اسمك الكامل...',
      'ur': 'آپ کا پورا نام...',
    },
    'uxhakajg': {
      'en': 'Email Address',
      'ar': 'عنوان البريد الإلكتروني',
      'ur': 'ای میل ایڈریس',
    },
    'jmvi4v4i': {
      'en': 'Your Email',
      'ar': 'بريدك الإلكتروني',
      'ur': 'آپ کا ای میل',
    },
    'st8sdcza': {
      'en': 'Option 1',
      'ar': 'الخيار 1',
      'ur': 'آپشن 1',
    },
    '63nvvjq4': {
      'en': 'Phone Number',
      'ar': 'رقم التليفون',
      'ur': 'فون نمبر',
    },
    '8uafszwd': {
      'en': 'Your full name...',
      'ar': 'اسمك الكامل...',
      'ur': 'آپ کا پورا نام...',
    },
    'k6ntvmcc': {
      'en': 'Display Name is required',
      'ar': '',
      'ur': '',
    },
    'jskvccah': {
      'en': 'Display name needs to be longer than 6 characters.',
      'ar': '',
      'ur': '',
    },
    'v8tf3es4': {
      'en': 'Incorrect Format',
      'ar': '',
      'ur': '',
    },
    'pjx7zbco': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
      'ur': '',
    },
    '0xup3kd3': {
      'en': 'Email Address is required',
      'ar': '',
      'ur': '',
    },
    'wt7h6xcv': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
      'ur': '',
    },
    'm5t2vhes': {
      'en': 'Phone Number is required',
      'ar': '',
      'ur': '',
    },
    'ruhir9dh': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
      'ur': '',
    },
    'rrrrofpn': {
      'en': 'license_number is required',
      'ar': '',
      'ur': '',
    },
    'gtro8chn': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
      'ur': '',
    },
    'un309wzj': {
      'en': 'license_number is required',
      'ar': '',
      'ur': '',
    },
    'pvz8ipr2': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
      'ur': '',
    },
    '053izpcu': {
      'en': 'Save',
      'ar': '',
      'ur': '',
    },
    'r1zydvkm': {
      'en': 'Home',
      'ar': '',
      'ur': '',
    },
  },
  // ProfileCreate
  {
    'g6d7he18': {
      'en': 'Change Photo',
      'ar': 'تغيير الصورة',
      'ur': 'تصویر تبدیل کریں۔',
    },
    'ykvt7alv': {
      'en': 'Display Name',
      'ar': 'الاسم الكامل',
      'ur': 'پورا نام',
    },
    '3uwlevau': {
      'en': 'Your Display name...',
      'ar': 'اسمك الكامل...',
      'ur': 'آپ کا پورا نام...',
    },
    'w8dqua62': {
      'en': 'Email Address',
      'ar': 'عنوان البريد الإلكتروني',
      'ur': 'ای میل ایڈریس',
    },
    'iihirdx8': {
      'en': 'Your Email',
      'ar': 'بريدك الإلكتروني',
      'ur': 'آپ کا ای میل',
    },
    'o813cv0e': {
      'en': 'Option 1',
      'ar': 'الخيار 1',
      'ur': 'آپشن 1',
    },
    '7c0zwo7f': {
      'en': 'Phone Number',
      'ar': 'رقم التليفون',
      'ur': 'فون نمبر',
    },
    'c6qzknw7': {
      'en': 'Your full name...',
      'ar': 'اسمك الكامل...',
      'ur': 'آپ کا پورا نام...',
    },
    'aszebmi6': {
      'en': 'Preferred delivery mode',
      'ar': '',
      'ur': '',
    },
    '89ip6eob': {
      'en': 'Light Delivery',
      'ar': '',
      'ur': '',
    },
    'jmswrw54': {
      'en': 'Heavy Delivery',
      'ar': '',
      'ur': '',
    },
    'x751mcdl': {
      'en': 'Light Delivery',
      'ar': '',
      'ur': '',
    },
    'dypsdzst': {
      'en': 'Light Deliveries',
      'ar': '',
      'ur': '',
    },
    'ry74wc18': {
      'en': 'Packages up to 10 kgs, documents, food delivery',
      'ar': '',
      'ur': '',
    },
    'f6oliqgb': {
      'en': 'Heavy Deliveries',
      'ar': '',
      'ur': '',
    },
    '460w7ahc': {
      'en': 'Furniture, appliances, packages over 25 lbs',
      'ar': '',
      'ur': '',
    },
    'bnvtf6dr': {
      'en': 'Heavy Deliveries',
      'ar': '',
      'ur': '',
    },
    'nyucpjtc': {
      'en': 'Furniture, appliances, bulk items (over 10kg)',
      'ar': '',
      'ur': '',
    },
    'i911u7sx': {
      'en': 'Heavy Deliveries',
      'ar': '',
      'ur': '',
    },
    '5a5ytjxp': {
      'en': 'Furniture, appliances, packages over 25 lbs',
      'ar': '',
      'ur': '',
    },
    's85zuqd3': {
      'en': 'Full Name is required',
      'ar': '',
      'ur': '',
    },
    'jwny6rhv': {
      'en': 'Name needs to be longer than 6 characters.',
      'ar': '',
      'ur': '',
    },
    '5bl2x2kd': {
      'en': 'Incorrect Format',
      'ar': '',
      'ur': '',
    },
    'irkpdbo3': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
      'ur': '',
    },
    'uwlc7wpi': {
      'en': 'Display Name is required',
      'ar': '',
      'ur': '',
    },
    '4qcxw45p': {
      'en': 'Display name needs to be longer than 6 characters.',
      'ar': '',
      'ur': '',
    },
    'ed8famd4': {
      'en': 'Incorrect Format',
      'ar': '',
      'ur': '',
    },
    '8x99ald3': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
      'ur': '',
    },
    'ongdinlc': {
      'en': 'Email Address is required',
      'ar': '',
      'ur': '',
    },
    'aw0ejbk3': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
      'ur': '',
    },
    '1islv3fd': {
      'en': 'Phone Number is required',
      'ar': '',
      'ur': '',
    },
    'j9i0tuuj': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
      'ur': '',
    },
    'xem9muep': {
      'en': 'Document Validation',
      'ar': '',
      'ur': '',
    },
    '2rxj4e1o': {
      'en': 'Vehicle Validation',
      'ar': '',
      'ur': '',
    },
    'qq1lhp6g': {
      'en': 'Create Account',
      'ar': '',
      'ur': '',
    },
    'qaf7prss': {
      'en': 'Session expired. Please restart signup.',
      'ar': 'انتهت الجلسة. يرجى إعادة بدء التسجيل.',
      'ur': 'سیشن ختم ہو گیا۔ براہ کرم سائن اپ دوبارہ شروع کریں۔',
    },
    'qaf7prcm': {
      'en':
          'Complete document upload, vehicle details, display name, and delivery preference using the two buttons above, then try again.',
      'ar':
          'أكمل رفع المستندات وتفاصيل المركبة واسم العرض وتفضيل التوصيل باستخدام الزرين أعلاه، ثم أعد المحاولة.',
      'ur':
          'اوپر والے دو بٹن سے دستاویزات، گاڑی کی تفصیلات، ڈسپلے نام، اور ڈیلیوری کی ترجیح مکمل کریں، پھر دوبارہ کوشش کریں۔',
    },
    'qaf7prac': {
      'en': 'Could not create account. Check your email and try again.',
      'ar': 'تعذر إنشاء الحساب. تحقق من بريدك الإلكتروني وحاول مرة أخرى.',
      'ur': 'اکاؤنٹ نہیں بن سکا۔ اپنا ای میل چیک کریں اور دوبارہ کوشش کریں۔',
    },
    'qaf7prau': {
      'en': 'Authentication failed. Please try again.',
      'ar': 'فشلت المصادقة. يرجى المحاولة مرة أخرى.',
      'ur': 'تصدیق ناکام۔ براہ کرم دوبارہ کوشش کریں۔',
    },
    'qaf7prsv': {
      'en': 'Could not save your profile. Please try again.',
      'ar': 'تعذر حفظ ملفك الشخصي. يرجى المحاولة مرة أخرى.',
      'ur': 'پروفائل محفوظ نہیں ہو سکی۔ براہ کرم دوبارہ کوشش کریں۔',
    },
    'qaf7prgn': {
      'en': 'Something went wrong. Please try again.',
      'ar': 'حدث خطأ ما. يرجى المحاولة مرة أخرى.',
      'ur': 'کچھ غلط ہو گیا۔ براہ کرم دوبارہ کوشش کریں۔',
    },
    'w2ucx9ky': {
      'en': 'Home',
      'ar': '',
      'ur': '',
    },
  },
  // OrderReceipt
  {
    'zvpua7h8': {
      'en': 'Schedule time',
      'ar': 'جدولة الوقت',
      'ur': 'وقت طے کریں۔',
    },
    '6czux4cx': {
      'en': 'Cargo Type',
      'ar': 'نوع الشحنة',
      'ur': 'کارگو کی قسم',
    },
    'glk79mgw': {
      'en': 'Vehicle Type',
      'ar': 'نوع المركبة',
      'ur': 'گاڑی کی قسم',
    },
    'swtmu195': {
      'en': 'Assistance Required',
      'ar': 'حَشد',
      'ur': 'اسمبلی',
    },
    'w3te6cxp': {
      'en': 'Hot Tub Access',
      'ar': 'الوصول إلى حوض الاستحمام الساخن',
      'ur': 'ہاٹ ٹب تک رسائی',
    },
    't78stw1t': {
      'en': 'No Access',
      'ar': 'لا يوجد وصول',
      'ur': 'کوئی رسائی نہیں۔',
    },
    'pz36lktg': {
      'en': 'Route',
      'ar': '',
      'ur': '',
    },
    'ioybq1j7': {
      'en': 'Comments',
      'ar': 'التعليقات/الملاحظات',
      'ur': 'تبصرے/ریمارکس',
    },
    '588scw14': {
      'en': 'TextField',
      'ar': 'حقل النص',
      'ur': 'ٹیکسٹ فیلڈ',
    },
    '6404asys': {
      'en': 'Order Review',
      'ar': 'مراجعة الطلب',
      'ur': 'آرڈر کا جائزہ',
    },
    'o43k956v': {
      'en': 'Order Pictures',
      'ar': 'طلب الصور',
      'ur': 'تصاویر آرڈر کریں۔',
    },
    '7us0h567': {
      'en': 'Suggested Price',
      'ar': 'سعر الطلب',
      'ur': 'آرڈر کی قیمت',
    },
    'zgi0pi8l': {
      'en': 'Total',
      'ar': 'المجموع',
      'ur': 'کل',
    },
    '0utkkx5r': {
      'en': 'Home',
      'ar': '',
      'ur': '',
    },
  },
  // OrderHistory
  {
    '28hg0aia': {
      'en': 'Below are a summary of your invoices.',
      'ar': 'فيما يلي ملخص لفواتيرك.',
      'ur': 'ذیل میں آپ کی رسیدوں کا خلاصہ ہے۔',
    },
    'pvwnvg65': {
      'en': 'All',
      'ar': 'الجميع',
      'ur': 'تمام',
    },
    'ye1ypqvz': {
      'en': 'Order ID •  ',
      'ar': 'طلب #:',
      'ur': 'آرڈر نمبر:',
    },
    'rclidhgc': {
      'en': 'Accepted',
      'ar': 'مقبول',
      'ur': 'قبول کر لیا',
    },
    'pce3bfbg': {
      'en': 'Order ID • ',
      'ar': 'طلب #:',
      'ur': 'آرڈر نمبر:',
    },
    'o3lyeqr0': {
      'en': 'Done',
      'ar': 'منتهي',
      'ur': 'ہو گیا',
    },
    'ytx83ttl': {
      'en': 'Order ID • ',
      'ar': 'طلب #:',
      'ur': 'آرڈر نمبر:',
    },
    'fi0lechx': {
      'en': 'Order History',
      'ar': 'سجل الطلبات',
      'ur': 'آرڈر کی تاریخ',
    },
  },
  // MoreOrders
  {
    '9trhtool': {
      'en': 'Below list of more orders for you to view.',
      'ar': 'فيما يلي قائمة بمزيد من الطلبات التي يمكنك مشاهدتها.',
      'ur': 'آپ کو دیکھنے کے لیے مزید آرڈرز کی فہرست ذیل میں ہے۔',
    },
    '641fsdhn': {
      'en': 'Accept',
      'ar': '',
      'ur': '',
    },
    'z1fwz4uo': {
      'en': 'Order History',
      'ar': '',
      'ur': '',
    },
  },
  // AccountTypeScreen
  {
    'xn511fqb': {
      'en': 'Select Account Type',
      'ar': 'المزيد من الطلبات',
      'ur': 'مزید احکامات',
    },
    '0l5gvjdd': {
      'en':
          'Please specify if you are a part of a busines fleet or are you an independant driver',
      'ar': 'يرجى تحديد ما إذا كنت جزءًا من أسطول أعمال أو سائقًا مستقلاً',
      'ur':
          'براہ کرم واضح کریں کہ آیا آپ کسی بزنس فلیٹ کا حصہ ہیں یا آپ خود مختار ڈرائیور ہیں۔',
    },
    'ewb2nqe8': {
      'en': 'Account Type',
      'ar': 'نوع الحساب',
      'ur': 'اکاؤنٹ کی قسم',
    },
    'sn7siizk': {
      'en': 'Business Fleet',
      'ar': 'أسطول الأعمال',
      'ur': 'بزنس فلیٹ',
    },
    'z9lmkmhn': {
      'en':
          'Join as a Business Fleet Member to be part of a professional fleet. Enjoy benefits like centralized management, priority support, bulk discounts, advanced analytics, and customizable solutions.',
      'ar':
          'انضم كعضو في أسطول الأعمال لتكون جزءًا من أسطول محترف. استمتع بمزايا مثل الإدارة المركزية، والدعم ذي الأولوية، وخصومات على الكميات الكبيرة، والتحليلات المتقدمة، والحلول القابلة للتخصيص.',
      'ur':
          'پیشہ ورانہ بیڑے کا حصہ بننے کے لیے بطور بزنس فلیٹ ممبر شامل ہوں۔ سنٹرلائزڈ مینجمنٹ، ترجیحی معاونت، بلک ڈسکاؤنٹس، جدید تجزیات، اور حسب ضرورت حل جیسے فوائد سے لطف اندوز ہوں۔',
    },
    'oxrxg15c': {
      'en': 'Account Type',
      'ar': 'نوع الحساب',
      'ur': 'اکاؤنٹ کی قسم',
    },
    'vm2d8xp6': {
      'en': 'Inividual',
      'ar': 'فرد',
      'ur': 'انفرادی',
    },
    'rr2l3pu3': {
      'en':
          'Sign up as an Individual Driver to work independently with flexible scheduling. Benefit from personalized support, competitive rates, easy tracking, and access to a driver community.',
      'ar':
          'سجّل كسائق فردي للعمل بشكل مستقل مع جدول زمني مرن. استفد من دعم شخصي، وأسعار تنافسية، وسهولة التتبع، وإمكانية الانضمام إلى مجتمع السائقين.',
      'ur':
          'لچکدار شیڈولنگ کے ساتھ آزادانہ طور پر کام کرنے کے لیے ایک انفرادی ڈرائیور کے طور پر سائن اپ کریں۔ ذاتی مدد، مسابقتی شرح، آسان ٹریکنگ، اور ڈرائیور کمیونٹی تک رسائی سے فائدہ اٹھائیں۔',
    },
    '7k08qce2': {
      'en':
          'Note: You will be able to change this later and join a fleet once you recieve an invite.',
      'ar': '',
      'ur': '',
    },
    'm998da6e': {
      'en': 'Home',
      'ar': '',
      'ur': '',
    },
  },
  // ProfileScreen
  {
    'b8851clh': {
      'en': 'Active Vehicle',
      'ar': 'حالة الحساب',
      'ur': 'اکاؤنٹ کی حیثیت',
    },
    'ts7q7xi3': {
      'en': 'Account Type',
      'ar': 'رقم الرخصة',
      'ur': 'لائسنس نمبر',
    },
    'ifwnkmnd': {
      'en': 'Documents Manager',
      'ar': '',
      'ur': '',
    },
    'xj2cpav8': {
      'en': 'Vehicle Manager',
      'ar': '',
      'ur': '',
    },
    'nvv9on0k': {
      'en': 'Account',
      'ar': '',
      'ur': '',
    },
    'fnk91zf4': {
      'en': 'Full Name',
      'ar': '',
      'ur': '',
    },
    'lug5jbmo': {
      'en': 'Email Address',
      'ar': '',
      'ur': '',
    },
    '76rp41vd': {
      'en': 'Phone Number',
      'ar': '',
      'ur': '',
    },
    'qjgv8owh': {
      'en': 'Edit Profile',
      'ar': '',
      'ur': '',
    },
    'ct8lgdd5': {
      'en': 'Statistics',
      'ar': '',
      'ur': '',
    },
    '24cp03x0': {
      'en': 'Home',
      'ar': 'بيت',
      'ur': 'گھر',
    },
  },
  // SupportPage
  {
    'p2ic55da': {
      'en': 'Welcome to support',
      'ar': '',
      'ur': '',
    },
    '5mmblev4': {
      'en': 'How can we help you?',
      'ar': '',
      'ur': '',
    },
    '3w1zmfvh': {
      'en': 'Call Us',
      'ar': '',
      'ur': '',
    },
    'usng5g92': {
      'en': 'Email Us',
      'ar': '',
      'ur': '',
    },
    'vcgoxa79': {
      'en': 'Review FAQ\'s below',
      'ar': '',
      'ur': '',
    },
    '53tl5h3y': {
      'en': 'How do I download Code?',
      'ar': '',
      'ur': '',
    },
    '642zn6mm': {
      'en':
          'Showcase a couple of eye-catching screenshots or mockups of your UI Kit to capture attention and give users a glimpse of what they can expect.',
      'ar': '',
      'ur': '',
    },
    'xzat51hp': {
      'en': 'How do I download Code?',
      'ar': '',
      'ur': '',
    },
    'd8csxthy': {
      'en':
          'Showcase a couple of eye-catching screenshots or mockups of your UI Kit to capture attention and give users a glimpse of what they can expect.',
      'ar': '',
      'ur': '',
    },
    'yx5frdl0': {
      'en': 'How do I download Code?',
      'ar': '',
      'ur': '',
    },
    'hnnmnq4m': {
      'en':
          'Showcase a couple of eye-catching screenshots or mockups of your UI Kit to capture attention and give users a glimpse of what they can expect.',
      'ar': '',
      'ur': '',
    },
    'y9mjs4ft': {
      'en': 'Chat Now',
      'ar': '',
      'ur': '',
    },
    'cddgocd2': {
      'en': 'Home',
      'ar': 'بيت',
      'ur': 'گھر',
    },
  },
  // PaymentScreen
  {
    'qzxld3ob': {
      'en': 'Active ',
      'ar': '',
      'ur': '',
    },
    '0uunfbbv': {
      'en': 'Cards',
      'ar': '',
      'ur': '',
    },
    'o3tnqmoj': {
      'en': 'Visa',
      'ar': '',
      'ur': '',
    },
    '6d5ub85r': {
      'en': 'Add Payment Meethod',
      'ar': '',
      'ur': '',
    },
    'x5572b43': {
      'en': 'Home',
      'ar': '',
      'ur': '',
    },
  },
  // SignUpVerify
  {
    '0zl0qy72': {
      'en': 'Congrats!',
      'ar': '',
      'ur': '',
    },
    'h8o2wq82': {
      'en': 'You have completed your registration',
      'ar': '',
      'ur': '',
    },
    'u9hduw2h': {
      'en':
          'Your account is pending admin approval. Until you are verified, you cannot go online or accept orders. You can sign in after approval; approval usually takes a few business days.',
      'ar': '',
      'ur': '',
    },
    'k3g0j0k9': {
      'en': 'Continue to sign in',
      'ar': '',
      'ur': '',
    },
    'qaf_unvf_title': {
      'en': 'Account pending approval',
      'ar': '',
      'ur': '',
    },
    'qaf_unvf_desc': {
      'en':
          'You cannot view orders or go online until an administrator verifies your profile. Check back after you receive confirmation.',
      'ar': '',
      'ur': '',
    },
    'qaf_pool_nv_title': {
      'en': 'Complete your vehicle',
      'ar': '',
      'ur': '',
    },
    'qaf_pool_nv_desc': {
      'en':
          'Link an active vehicle and set its size so we can show matching delivery jobs.',
      'ar': '',
      'ur': '',
    },
    'qaf_sw_verify_sub': {
      'en':
          'Available after your account is approved by an administrator.',
      'ar': '',
      'ur': '',
    },
    'qaf_veh_settings_none': {
      'en':
          'No vehicle linked yet. Open your Profile to add a vehicle first.',
      'ar': '',
      'ur': '',
    },
    'qaf_nodrv_title': {
      'en': 'Driver profile not found',
      'ar': '',
      'ur': '',
    },
    'qaf_nodrv_desc': {
      'en':
          'We could not load your driver profile. Finish registration or contact support if this persists.',
      'ar': '',
      'ur': '',
    },
    'qaf_sw_no_profile_sub': {
      'en':
          'Complete driver registration before you can go online.',
      'ar': '',
      'ur': '',
    },
    'qaf_route_missing_title': {
      'en': 'Page not found',
      'ar': '',
      'ur': '',
    },
    'qaf_route_missing_desc': {
      'en':
          'This link is invalid or the page was removed.',
      'ar': '',
      'ur': '',
    },
    'qaf_route_missing_btn': {
      'en': 'Go to Home',
      'ar': '',
      'ur': '',
    },
    'qnacgnmt': {
      'en': 'Home',
      'ar': 'بيت',
      'ur': 'گھر',
    },
  },
  // AddBusinessScreen
  {
    '9nllig3k': {
      'en': 'Connect to Business',
      'ar': 'المزيد من الطلبات',
      'ur': 'مزید احکامات',
    },
    '5icspycc': {
      'en':
          'Enter a business ID or scan a QR code to connect to a business account.',
      'ar': '',
      'ur': '',
    },
    'ruiz5xmw': {
      'en': 'Business ID',
      'ar': '',
      'ur': '',
    },
    'o3efo8s7': {
      'en': 'Enter business ID',
      'ar': '',
      'ur': '',
    },
    'q6vq8m1m': {
      'en': 'Enter the unique business ID provided by the business owner.',
      'ar': '',
      'ur': '',
    },
    'yot8cvrn': {
      'en': 'OR',
      'ar': '',
      'ur': '',
    },
    '093bfyi4': {
      'en': 'Scan QR Code',
      'ar': '',
      'ur': '',
    },
    '2ofjwjsb': {
      'en': 'Tap to scan the QR code displayed by the business.',
      'ar': '',
      'ur': '',
    },
    'vyqydebh': {
      'en': 'Continue',
      'ar': '',
      'ur': '',
    },
  },
  // TermsScreen
  {
    'yzpqf11c': {
      'en': 'Home',
      'ar': 'بيت',
      'ur': 'گھر',
    },
  },
  // gatepass
  {
    'afz2dlfi': {
      'en': 'GATE PASS',
      'ar': '',
      'ur': '',
    },
    '8k27p7yr': {
      'en': 'VALID UNTIL: 17:30 TODAY',
      'ar': '',
      'ur': '',
    },
    'qcxg6ijl': {
      'en': 'DRIVER NAME',
      'ar': '',
      'ur': '',
    },
    'jw7g4p4n': {
      'en': 'DRIVER ID',
      'ar': '',
      'ur': '',
    },
    '45fwc3dl': {
      'en': 'VEHICLE',
      'ar': '',
      'ur': '',
    },
    'hmlprwo8': {
      'en': 'Semi-Truck #T-4582',
      'ar': '',
      'ur': '',
    },
    '2metx29y': {
      'en': 'COMPANY',
      'ar': '',
      'ur': '',
    },
    'ab751a9i': {
      'en': 'FastFreight Logistics',
      'ar': '',
      'ur': '',
    },
    '4gqcdju9': {
      'en': 'LICENSE PLATE',
      'ar': '',
      'ur': '',
    },
    'tbj34dm6': {
      'en': 'XYZ-4872',
      'ar': '',
      'ur': '',
    },
    'y9gu0k7f': {
      'en': 'DESTINATION',
      'ar': '',
      'ur': '',
    },
    '65f6jh64': {
      'en': 'Warehouse B - Loading Dock 7',
      'ar': '',
      'ur': '',
    },
    'vuav9i5a': {
      'en': 'CARGO DETAILS',
      'ar': '',
      'ur': '',
    },
    '5c0usn4x': {
      'en': 'Electronics - 24 Pallets',
      'ar': '',
      'ur': '',
    },
    'ajhhg3ni': {
      'en': 'SPECIAL INSTRUCTIONS',
      'ar': '',
      'ur': '',
    },
    's346rytg': {
      'en':
          'Fragile cargo. Requires forklift assistance. Driver has Level 2 security clearance.',
      'ar': '',
      'ur': '',
    },
    'wau86jcq': {
      'en': 'Security Checkpoint Status',
      'ar': '',
      'ur': '',
    },
    '7z8pt99b': {
      'en': 'ID Verification Complete',
      'ar': '',
      'ur': '',
    },
    'j73fvhfx': {
      'en': 'Vehicle Inspection Complete',
      'ar': '',
      'ur': '',
    },
    'rhn1c1xp': {
      'en': 'Cargo Manifest Verified',
      'ar': '',
      'ur': '',
    },
    'q6u1949k': {
      'en': 'Safety Briefing Required at Gate',
      'ar': '',
      'ur': '',
    },
  },
  // GatePassRequest
  {
    '4axgwksn': {
      'en': 'Gate Passes',
      'ar': '',
      'ur': '',
    },
    'zmixxmqw': {
      'en': 'Manage your access requests',
      'ar': '',
      'ur': '',
    },
    'a32a5ctd': {
      'en': 'Request',
      'ar': '',
      'ur': '',
    },
    '1a0rwloi': {
      'en': 'APPROVED',
      'ar': '',
      'ur': '',
    },
    'qr6wgx46': {
      'en': 'Main Warehouse Entry',
      'ar': '',
      'ur': '',
    },
    'xaal78wa': {
      'en': 'Valid until: Dec 25, 2024',
      'ar': '',
      'ur': '',
    },
    '2d61p4yp': {
      'en': 'Pass ID: GP-2024-001',
      'ar': '',
      'ur': '',
    },
    'aipmjpxe': {
      'en': 'Warehouse District, Gate A',
      'ar': '',
      'ur': '',
    },
    'tckbmwuk': {
      'en': 'PENDING',
      'ar': '',
      'ur': '',
    },
    'jqonfoas': {
      'en': 'Loading Dock Access',
      'ar': '',
      'ur': '',
    },
    'xcpawynk': {
      'en': 'Requested: Dec 20, 2024',
      'ar': '',
      'ur': '',
    },
    't4twli6r': {
      'en': 'Pass ID: GP-2024-002',
      'ar': '',
      'ur': '',
    },
    'xanwjrcl': {
      'en': 'Industrial Zone, Dock 3',
      'ar': '',
      'ur': '',
    },
    '8bskij38': {
      'en': 'APPROVED',
      'ar': '',
      'ur': '',
    },
    '4adaefyi': {
      'en': 'Security Checkpoint',
      'ar': '',
      'ur': '',
    },
    'o8vwtqc3': {
      'en': 'Valid until: Dec 22, 2024',
      'ar': '',
      'ur': '',
    },
    'v0oxaz5m': {
      'en': 'Pass ID: GP-2024-003',
      'ar': '',
      'ur': '',
    },
    'kco3eolk': {
      'en': 'Main Entrance, Checkpoint 1',
      'ar': '',
      'ur': '',
    },
    'hif8jq0l': {
      'en': 'EXPIRED',
      'ar': '',
      'ur': '',
    },
    'ubnwpggx': {
      'en': 'Maintenance Area',
      'ar': '',
      'ur': '',
    },
    'nntr0kt0': {
      'en': 'Expired: Dec 18, 2024',
      'ar': '',
      'ur': '',
    },
    'ln6fhhj0': {
      'en': 'Pass ID: GP-2024-004',
      'ar': '',
      'ur': '',
    },
    'gky989go': {
      'en': 'Service Building, Level 2',
      'ar': '',
      'ur': '',
    },
    'a08iqgrd': {
      'en': 'REJECTED',
      'ar': '',
      'ur': '',
    },
    'sw6xxc6o': {
      'en': 'Restricted Zone Access',
      'ar': '',
      'ur': '',
    },
    '3ot4k6bm': {
      'en': 'Rejected: Dec 19, 2024',
      'ar': '',
      'ur': '',
    },
    'yz62emb8': {
      'en': 'Pass ID: GP-2024-005',
      'ar': '',
      'ur': '',
    },
    'txhjhwca': {
      'en': 'High Security Zone',
      'ar': '',
      'ur': '',
    },
  },
  // VehicleAdd
  {
    '0klly1v5': {
      'en': 'Vehicle Photo',
      'ar': '',
      'ur': '',
    },
    'ian4ka80': {
      'en': 'Upload Vehicle Photo',
      'ar': '',
      'ur': '',
    },
    'jfdxcjoh': {
      'en': 'JPG, PNG up to 10MB',
      'ar': '',
      'ur': '',
    },
    'el623u6z': {
      'en': 'Vehicle Details',
      'ar': '',
      'ur': '',
    },
    'b5z11az6': {
      'en': 'Plate Number',
      'ar': '',
      'ur': '',
    },
    'mhxmv5x0': {
      'en': 'License Plate Number',
      'ar': '',
      'ur': '',
    },
    '8b3zuas5': {
      'en': 'Vehicle Size Category',
      'ar': '',
      'ur': '',
    },
    '36og1dsp': {
      'en': 'Select vehicle size',
      'ar': '',
      'ur': '',
    },
    'mkhdz338': {
      'en': 'Light',
      'ar': '',
      'ur': '',
    },
    'y8390rzi': {
      'en': 'Heavy',
      'ar': '',
      'ur': '',
    },
    'm3h0rrof': {
      'en': 'Vehicle Type',
      'ar': '',
      'ur': '',
    },
    'r73k2w67': {
      'en': 'Select specific vehicle type',
      'ar': '',
      'ur': '',
    },
    'nm9rfl0q': {
      'en': 'Sedan',
      'ar': '',
      'ur': '',
    },
    '0zktyqvj': {
      'en': 'Hatchback',
      'ar': '',
      'ur': '',
    },
    'bgwujgim': {
      'en': 'SUV',
      'ar': '',
      'ur': '',
    },
    'dds6c9t3': {
      'en': 'Van',
      'ar': '',
      'ur': '',
    },
    'tn2yv3pi': {
      'en': 'Truck',
      'ar': '',
      'ur': '',
    },
    '6o74k4k2': {
      'en': 'Motorcycle',
      'ar': '',
      'ur': '',
    },
    'hr58w43j': {
      'en': 'Vehicle Make & Model',
      'ar': '',
      'ur': '',
    },
    'yo0fjvk1': {
      'en': 'Toyota Camry',
      'ar': '',
      'ur': '',
    },
    'u7u1k4mg': {
      'en': 'Year',
      'ar': '',
      'ur': '',
    },
    '2zmumw75': {
      'en': '2020',
      'ar': '',
      'ur': '',
    },
    't9w4hs8u': {
      'en': 'Insurance Information',
      'ar': '',
      'ur': '',
    },
    'cchzupnm': {
      'en': 'Insurance Provider',
      'ar': '',
      'ur': '',
    },
    'yl2yw169': {
      'en': 'State Farm Insurance',
      'ar': '',
      'ur': '',
    },
    '0qtreyar': {
      'en': 'Policy Number',
      'ar': '',
      'ur': '',
    },
    'g2qy7qp5': {
      'en': 'POL123456789',
      'ar': '',
      'ur': '',
    },
    '4wk8zz73': {
      'en': 'Expiration Date',
      'ar': '',
      'ur': '',
    },
    '0345kkgw': {
      'en': 'MM/DD/YYYY',
      'ar': '',
      'ur': '',
    },
    'nkqiic71': {
      'en': 'Vehicle Photo',
      'ar': '',
      'ur': '',
    },
    'lvs2xiu8': {
      'en': 'Upload Vehicle Photo',
      'ar': '',
      'ur': '',
    },
    '72xc9bb6': {
      'en': 'JPG, PNG up to 10MB',
      'ar': '',
      'ur': '',
    },
    'cb4kvhlm': {
      'en': 'Vehicle Details',
      'ar': '',
      'ur': '',
    },
    'it0nrok6': {
      'en': 'Plate Number',
      'ar': '',
      'ur': '',
    },
    'b78be5oy': {
      'en': 'License Plate Number',
      'ar': '',
      'ur': '',
    },
    'zdjjugsu': {
      'en': 'Vehicle Size Category',
      'ar': '',
      'ur': '',
    },
    'zh7bweos': {
      'en': 'Select vehicle size',
      'ar': '',
      'ur': '',
    },
    '2fouh6e9': {
      'en': 'Light',
      'ar': '',
      'ur': '',
    },
    '90m6lsxc': {
      'en': 'Heavy',
      'ar': '',
      'ur': '',
    },
    '4wk7yqdd': {
      'en': 'Vehicle Type',
      'ar': '',
      'ur': '',
    },
    'fd5z1ok4': {
      'en': 'Select specific vehicle type',
      'ar': '',
      'ur': '',
    },
    'yy1r803u': {
      'en': 'Sedan',
      'ar': '',
      'ur': '',
    },
    '5v67fgi0': {
      'en': 'Hatchback',
      'ar': '',
      'ur': '',
    },
    'wahxntpg': {
      'en': 'SUV',
      'ar': '',
      'ur': '',
    },
    'l2ii64y7': {
      'en': 'Van',
      'ar': '',
      'ur': '',
    },
    'q8jkel57': {
      'en': 'Truck',
      'ar': '',
      'ur': '',
    },
    'n2g32rbm': {
      'en': 'Motorcycle',
      'ar': '',
      'ur': '',
    },
    'weytc0kw': {
      'en': 'Vehicle Make & Model',
      'ar': '',
      'ur': '',
    },
    '1ja9qoal': {
      'en': 'Toyota Camry',
      'ar': '',
      'ur': '',
    },
    '8kc3sxml': {
      'en': 'Year',
      'ar': '',
      'ur': '',
    },
    '1yjh92aj': {
      'en': '2020',
      'ar': '',
      'ur': '',
    },
    'buv7e2pb': {
      'en': 'Insurance Information',
      'ar': '',
      'ur': '',
    },
    'p6a53xmd': {
      'en': 'Insurance Provider',
      'ar': '',
      'ur': '',
    },
    'h9v3890b': {
      'en': 'State Farm Insurance',
      'ar': '',
      'ur': '',
    },
    '47cau8jz': {
      'en': 'Policy Number',
      'ar': '',
      'ur': '',
    },
    '17jrlm0t': {
      'en': 'POL123456789',
      'ar': '',
      'ur': '',
    },
    'k5csgvid': {
      'en': 'Expiration Date',
      'ar': '',
      'ur': '',
    },
    'z8fzpftn': {
      'en': 'MM/DD/YYYY',
      'ar': '',
      'ur': '',
    },
  },
  // DocUpload
  {
    'suisnadw': {
      'en':
          'Upload your identification documents for verification. All documents are securely encrypted and stored.',
      'ar': '',
      'ur': '',
    },
    '19pi2uod': {
      'en': 'ID Card',
      'ar': '',
      'ur': '',
    },
    'nzje1qxr': {
      'en': 'Government issued ID',
      'ar': '',
      'ur': '',
    },
    '40zmin8s': {
      'en': 'Upload a Document',
      'ar': '',
      'ur': '',
    },
    'qwtqy3ll': {
      'en': 'Driver\'s License',
      'ar': '',
      'ur': '',
    },
    '3kt4ggfn': {
      'en': 'Valid driving license',
      'ar': '',
      'ur': '',
    },
    'n63qlfsn': {
      'en': 'Upload a Document',
      'ar': '',
      'ur': '',
    },
    'xh141acq': {
      'en': 'Vehicle Registration',
      'ar': '',
      'ur': '',
    },
    'fsn93g67': {
      'en': 'Car registration document',
      'ar': '',
      'ur': '',
    },
    '34136hyf': {
      'en': 'Upload a Document',
      'ar': '',
      'ur': '',
    },
    '3sbwn73z': {
      'en': 'Insurance Card',
      'ar': '',
      'ur': '',
    },
    'rnu0zgov': {
      'en': 'Vehicle insurance document',
      'ar': '',
      'ur': '',
    },
    'fim7byhl': {
      'en': 'Upload a Document',
      'ar': '',
      'ur': '',
    },
    'kfxkduds': {
      'en': 'Document Guidelines',
      'ar': '',
      'ur': '',
    },
    'a62m03w3': {
      'en':
          '• Ensure documents are clear and readable\n• All four corners should be visible\n• No glare or shadows on the document\n• File size should be under 5MB',
      'ar': '',
      'ur': '',
    },
    'thvp41er': {
      'en': 'ID Card',
      'ar': '',
      'ur': '',
    },
    'wj8nva2k': {
      'en': 'Government issued ID',
      'ar': '',
      'ur': '',
    },
    'cso7neca': {
      'en': 'Upload a Document',
      'ar': '',
      'ur': '',
    },
    'uianjxeg': {
      'en': 'Driver\'s License',
      'ar': '',
      'ur': '',
    },
    'xne0tbhl': {
      'en': 'Valid driving license',
      'ar': '',
      'ur': '',
    },
    'v773fhc3': {
      'en': 'Upload a Document',
      'ar': '',
      'ur': '',
    },
    'gxj3mxbh': {
      'en': 'Vehicle Registration',
      'ar': '',
      'ur': '',
    },
    'rz3vnq8s': {
      'en': 'Car registration document',
      'ar': '',
      'ur': '',
    },
    '9gfz55rq': {
      'en': 'Upload a Document',
      'ar': '',
      'ur': '',
    },
    '8kc853gf': {
      'en': 'Insurance Card',
      'ar': '',
      'ur': '',
    },
    'fy6pwytt': {
      'en': 'Vehicle insurance document',
      'ar': '',
      'ur': '',
    },
    'v41dki5h': {
      'en': 'Upload a Document',
      'ar': '',
      'ur': '',
    },
    'ng9rdkel': {
      'en': 'Document Guidelines',
      'ar': '',
      'ur': '',
    },
    '1x20rrto': {
      'en':
          '• Ensure documents are clear and readable\n• All four corners should be visible\n• No glare or shadows on the document\n• File size should be under 5MB',
      'ar': '',
      'ur': '',
    },
    'y2wjq6b4': {
      'en': 'Save Documents',
      'ar': '',
      'ur': '',
    },
    'qaf7dcwt': {
      'en': 'Please wait for all document uploads to finish.',
      'ar': 'يرجى الانتظار حتى انتهاء رفع جميع المستندات.',
      'ur': 'براہ کرم تمام دستاویزات کی اپ لوڈ مکمل ہونے تک انتظار کریں۔',
    },
    'qaf7dc4u': {
      'en':
          'Please upload your ID, license, insurance card, and vehicle registration before continuing.',
      'ar':
          'يرجى رفع بطاقة الهوية والرخصة وبطاقة التأمين واستمارة تسجيل المركبة قبل المتابعة.',
      'ur':
          'براہ کرم جاری رکھنے سے پہلے شناختی کارڈ، ڈرائیونگ لائسنس، انشورنس کارڈ، اور گاڑی کی رجسٹریشن اپ لوڈ کریں۔',
    },
    'qaf7vhwt': {
      'en': 'Please wait for the vehicle photo upload to finish.',
      'ar': 'يرجى الانتظار حتى انتهاء رفع صورة المركبة.',
      'ur': 'براہ کرم گاڑی کی تصویر کی اپ لوڈ مکمل ہونے تک انتظار کریں۔',
    },
    'qaf7vhph': {
      'en': 'Please upload a photo of your vehicle before continuing.',
      'ar': 'يرجى رفع صورة لمركبتك قبل المتابعة.',
      'ur': 'براہ کرم آگے بڑھنے سے پہلے اپنی گاڑی کی تصویر اپ لوڈ کریں۔',
    },
    'qaf7vhin': {
      'en': 'Insurance provider is required.',
      'ar': 'شركة التأمين مطلوبة.',
      'ur': 'انشورنس فراہم کنندہ درکار ہے۔',
    },
    'qaf7vhpn': {
      'en': 'Policy number is required.',
      'ar': 'رقم الوثيقة مطلوب.',
      'ur': 'پالی نمبر درکار ہے۔',
    },
    'qaf7vhex': {
      'en': 'Insurance expiration date is required.',
      'ar': 'تاريخ انتهاء التأمين مطلوب.',
      'ur': 'انشورنس کی میعاد ختم ہونے کی تاریخ درکار ہے۔',
    },
    'qaf7vhpl': {
      'en': 'Plate number is required.',
      'ar': 'رقم اللوحة مطلوب.',
      'ur': 'نمبر پلیٹ درکار ہے۔',
    },
    'qaf7vhty': {
      'en': 'Vehicle type is required.',
      'ar': 'نوع المركبة مطلوب.',
      'ur': 'گاڑی کی قسم درکار ہے۔',
    },
    'qaf7vhsz': {
      'en': 'Vehicle size is required.',
      'ar': 'حجم المركبة مطلوب.',
      'ur': 'گاڑی کا سائز درکار ہے۔',
    },
    'qaf7vhrf': {
      'en': 'Vehicle reference missing.',
      'ar': 'مرجع المركبة مفقود.',
      'ur': 'گاڑی کا حوالہ موجود نہیں۔',
    },
    'qaf7vhok': {
      'en': 'Vehicle updated successfully.',
      'ar': 'تم تحديث المركبة بنجاح.',
      'ur': 'گاڑی کامیابی سے اپ ڈیٹ ہو گئی۔',
    },
  },
  // OrderOptions
  {
    'adum2xaj': {
      'en': 'Options',
      'ar': '',
      'ur': '',
    },
    'rjjou68i': {
      'en': 'Cancel Order',
      'ar': '',
      'ur': '',
    },
    'ij68c8ld': {
      'en': 'Transfer Order',
      'ar': '',
      'ur': '',
    },
    'h92w4cqu': {
      'en': 'Request Support',
      'ar': '',
      'ur': '',
    },
    '9if90exw': {
      'en': 'Roadside Support',
      'ar': '',
      'ur': '',
    },
  },
  // ReportIssueMenu
  {
    '1ulvo3hj': {
      'en': 'Report An Issue',
      'ar': '',
      'ur': '',
    },
    'hyf3i0bx': {
      'en': '1. Delivery Issue',
      'ar': '',
      'ur': '',
    },
    'syl2uc2y': {
      'en': '2. App or User Experience Issue',
      'ar': '',
      'ur': '',
    },
    'olwompro': {
      'en': '3. Driver/Delivery Person Issues',
      'ar': '',
      'ur': '',
    },
    'm6v4md6a': {
      'en': '4. Order/Delivery Tracking Issues',
      'ar': '',
      'ur': '',
    },
    'v8qyrpsj': {
      'en': '5. Refund or Compensation Requests',
      'ar': '',
      'ur': '',
    },
    'nxmyfk7j': {
      'en': '6. Other',
      'ar': '',
      'ur': '',
    },
  },
  // TrackingIssueMenu
  {
    'jqkdxwrg': {
      'en': 'Order/Delivery Tracking Issue',
      'ar': '',
      'ur': '',
    },
    'y9xomvzz': {
      'en': '1. Unable to Track Delivery',
      'ar': '',
      'ur': '',
    },
    '4n57ub4k': {
      'en': '2. No Contact Info',
      'ar': '',
      'ur': '',
    },
  },
  // RefundIssueMenu
  {
    'qc5d9jgo': {
      'en': 'Refund or Compensation Request',
      'ar': '',
      'ur': '',
    },
    'ptxtd4ku': {
      'en': '1. Request Refund',
      'ar': '',
      'ur': '',
    },
    'weceiwxp': {
      'en': '2. Request Compensation',
      'ar': '',
      'ur': '',
    },
  },
  // OtherIssueMenu
  {
    '5450ndbe': {
      'en': 'TextField',
      'ar': '',
      'ur': '',
    },
    'kl1gzm04': {
      'en': 'Submit Ticket',
      'ar': '',
      'ur': '',
    },
  },
  // IssueWithOrderSelect
  {
    '3vmjcw7a': {
      'en': 'Please select the order ID of this incident.',
      'ar': '',
      'ur': '',
    },
    'x59tyuwa': {
      'en': 'Select...',
      'ar': '',
      'ur': '',
    },
    'fk18p0iv': {
      'en': 'Search...',
      'ar': '',
      'ur': '',
    },
    '7959os21': {
      'en': 'Option 1',
      'ar': '',
      'ur': '',
    },
    '02cn3zgb': {
      'en': 'Option 2',
      'ar': '',
      'ur': '',
    },
    'r38qakzw': {
      'en': 'Option 3',
      'ar': '',
      'ur': '',
    },
    '4kxcprv2': {
      'en': 'Please write a description you have of the incident.',
      'ar': '',
      'ur': '',
    },
    'igpr2gze': {
      'en': 'Submit Ticket',
      'ar': '',
      'ur': '',
    },
  },
  // DriverIssueMenu
  {
    'ipovvjpb': {
      'en': 'Driver/Delivery Person Issue',
      'ar': '',
      'ur': '',
    },
    'zvqwijtj': {
      'en': '1. Rude or Unprofessional Behavior',
      'ar': '',
      'ur': '',
    },
    '759l908r': {
      'en': '2. Safety Concerns',
      'ar': '',
      'ur': '',
    },
    '29zkkpa9': {
      'en': '3. Unresponsive Driver',
      'ar': '',
      'ur': '',
    },
  },
  // DeliveryIssueMenu
  {
    'fm2npqin': {
      'en': 'Delivery Issue',
      'ar': '',
      'ur': '',
    },
    'u8jqzlyb': {
      'en': '1. Late Delivery',
      'ar': '',
      'ur': '',
    },
    'z55dsor8': {
      'en': '2. Damaged Items',
      'ar': '',
      'ur': '',
    },
    'gwlt69uj': {
      'en': '3. Wrong Items',
      'ar': '',
      'ur': '',
    },
    'oaqpvqm7': {
      'en': '4. Failed Delivery',
      'ar': '',
      'ur': '',
    },
    'beb9fzg8': {
      'en': '5. Partial Delivery',
      'ar': '',
      'ur': '',
    },
  },
  // AppIssueMenu
  {
    '5nqestpy': {
      'en': 'App or User Experience Issue',
      'ar': '',
      'ur': '',
    },
    '38xdw10c': {
      'en': '1. App Crashes/Freezes',
      'ar': '',
      'ur': '',
    },
    'r4wsvop8': {
      'en': '2. Payment Issues',
      'ar': '',
      'ur': '',
    },
    'ms4o6t2a': {
      'en': '3. Account/Login Issues',
      'ar': '',
      'ur': '',
    },
    '63wciii7': {
      'en': '4. Location Issues',
      'ar': '',
      'ur': '',
    },
    '00uaz65p': {
      'en': '5. UI/Usability Issues',
      'ar': '',
      'ur': '',
    },
  },
  // OrderCard
  {
    'w5a99obe': {
      'en': 'Current Order',
      'ar': '',
      'ur': '',
    },
    'cri6ixx3': {
      'en': 'Estimated Pickup TIme',
      'ar': '',
      'ur': '',
    },
    'bxp7zo6j': {
      'en': '4:00pm',
      'ar': '',
      'ur': '',
    },
    'eu117x5n': {
      'en': 'Order Summary',
      'ar': '',
      'ur': '',
    },
    'z9br6kfv': {
      'en': '\$25.40',
      'ar': '',
      'ur': '',
    },
    'zi0o888f': {
      'en': '(4 items)',
      'ar': '',
      'ur': '',
    },
  },
  // Card25Dashboard
  {
    '8fvaba2h': {
      'en': 'Current Update',
      'ar': '',
      'ur': '',
    },
    'pvw627te': {
      'en': 'An overview of your route.',
      'ar': '',
      'ur': '',
    },
    'cfutqwfj': {
      'en': '12/62',
      'ar': '',
      'ur': '',
    },
    'w5z7ep2n': {
      'en': 'Route progress',
      'ar': '',
      'ur': '',
    },
    't872w1kb': {
      'en': '18',
      'ar': '',
      'ur': '',
    },
    'fwsiqn16': {
      'en': 'Tasks to be completed',
      'ar': '',
      'ur': '',
    },
  },
  // BusinessCard
  {
    '7hfybrou': {
      'en': 'Click to Contact',
      'ar': '',
      'ur': '',
    },
  },
  // pay
  {
    '0wwl0nh6': {
      'en': 'Payment Method',
      'ar': '',
      'ur': '',
    },
    '1es6gsdy': {
      'en': 'Fill in the information below to save your card.',
      'ar': '',
      'ur': '',
    },
    'siilqgs3': {
      'en': 'Card Number',
      'ar': '',
      'ur': '',
    },
    't6atakt6': {
      'en': 'xxxx-xxxx-xxxx-xxxx',
      'ar': '',
      'ur': '',
    },
    'yyk2lakt': {
      'en': 'Expiry Date',
      'ar': '',
      'ur': '',
    },
    '5kndlb0o': {
      'en': 'dd/yy',
      'ar': '',
      'ur': '',
    },
    '0ges020v': {
      'en': 'Pin',
      'ar': '',
      'ur': '',
    },
    'vmptn9v0': {
      'en': 'CVV',
      'ar': '',
      'ur': '',
    },
    '5loil5kd': {
      'en': 'Save your card',
      'ar': '',
      'ur': '',
    },
  },
  // TermsSection
  {
    '86iy1889': {
      'en': 'Last Updated: June 15, 2023',
      'ar': '',
      'ur': '',
    },
    'vo1e8m50': {
      'en': '1. Acceptance of Terms',
      'ar': '',
      'ur': '',
    },
    'zqbz0edz': {
      'en':
          'By accessing or using our application, you agree to be bound by these Terms and Conditions and all applicable laws and regulations. If you do not agree with any of these terms, you are prohibited from using or accessing this application.',
      'ar': '',
      'ur': '',
    },
    'jtns4nr1': {
      'en': '2. Use License',
      'ar': '',
      'ur': '',
    },
    'mgacvmcs': {
      'en':
          'Permission is granted to temporarily download one copy of the materials on our application for personal, non-commercial transitory viewing only. This is the grant of a license, not a transfer of title, and under this license you may not: modify or copy the materials; use the materials for any commercial purpose; attempt to decompile or reverse engineer any software contained in the application; remove any copyright or other proprietary notations from the materials; or transfer the materials to another person or \'mirror\' the materials on any other server.',
      'ar': '',
      'ur': '',
    },
    '4fzy4rob': {
      'en': '3. Disclaimer',
      'ar': '',
      'ur': '',
    },
    'g7lpkzdk': {
      'en':
          'The materials on our application are provided on an \'as is\' basis. We make no warranties, expressed or implied, and hereby disclaim and negate all other warranties including, without limitation, implied warranties or conditions of merchantability, fitness for a particular purpose, or non-infringement of intellectual property or other violation of rights.',
      'ar': '',
      'ur': '',
    },
    'qyd6aggi': {
      'en': '4. Limitations',
      'ar': '',
      'ur': '',
    },
    'alu160m1': {
      'en':
          'In no event shall our company or its suppliers be liable for any damages (including, without limitation, damages for loss of data or profit, or due to business interruption) arising out of the use or inability to use the materials on our application, even if we or an authorized representative has been notified orally or in writing of the possibility of such damage.',
      'ar': '',
      'ur': '',
    },
    'p4vbjipa': {
      'en': '5. Revisions and Errata',
      'ar': '',
      'ur': '',
    },
    'frv83yvu': {
      'en':
          'The materials appearing on our application could include technical, typographical, or photographic errors. We do not warrant that any of the materials on our application are accurate, complete or current. We may make changes to the materials contained on our application at any time without notice.',
      'ar': '',
      'ur': '',
    },
    'dsxgsfc0': {
      'en': '6. Links',
      'ar': '',
      'ur': '',
    },
    '7r09uw4r': {
      'en':
          'We have not reviewed all of the sites linked to our application and are not responsible for the contents of any such linked site. The inclusion of any link does not imply endorsement by us of the site. Use of any such linked website is at the user\'s own risk.',
      'ar': '',
      'ur': '',
    },
    'lmnn6iba': {
      'en': '7. Modifications to Terms of Use',
      'ar': '',
      'ur': '',
    },
    '0gmubj8e': {
      'en':
          'We may revise these terms of use for our application at any time without notice. By using this application you are agreeing to be bound by the then current version of these Terms and Conditions of Use.',
      'ar': '',
      'ur': '',
    },
    'f7xge40y': {
      'en': '8. Governing Law',
      'ar': '',
      'ur': '',
    },
    'stxy3mdz': {
      'en':
          'These terms and conditions are governed by and construed in accordance with the laws and you irrevocably submit to the exclusive jurisdiction of the courts in that location.',
      'ar': '',
      'ur': '',
    },
    'yl5nlnx3': {
      'en': '9. Privacy Policy',
      'ar': '',
      'ur': '',
    },
    'ssi2jpxu': {
      'en':
          'Your use of our application is also subject to our Privacy Policy. Please review our Privacy Policy, which also governs the application and informs users of our data collection practices.',
      'ar': '',
      'ur': '',
    },
  },
  // SideMenu
  {
    'd8zi8xcx': {
      'en': 'Qafila',
      'ar': '',
      'ur': '',
    },
    'yyjsmdsy': {
      'en': 'Tech.',
      'ar': '',
      'ur': '',
    },
    '0hv8rwdx': {
      'en': 'Platform Navigation',
      'ar': '',
      'ur': '',
    },
    'ai3xifqw': {
      'en': 'Support Center',
      'ar': '',
      'ur': '',
    },
    'ebb4tn2d': {
      'en': 'Payment methods',
      'ar': '',
      'ur': '',
    },
    '0lfm1nly': {
      'en': 'Gatepass',
      'ar': '',
      'ur': '',
    },
    'bjv75d5a': {
      'en': 'Light Mode',
      'ar': '',
      'ur': '',
    },
    'duvx2tx7': {
      'en': 'Dark Mode',
      'ar': '',
      'ur': '',
    },
  },
  // MoreOptions
  {
    'lmqwv42p': {
      'en': 'Options',
      'ar': '',
      'ur': '',
    },
    'vpbjbf59': {
      'en': 'Abandon Order',
      'ar': '',
      'ur': '',
    },
    '0it9tdu9': {
      'en': 'Transfer Order',
      'ar': '',
      'ur': '',
    },
    'pygzs9or': {
      'en': 'Request Support',
      'ar': '',
      'ur': '',
    },
    'b76hoku0': {
      'en': 'Roadside Support',
      'ar': '',
      'ur': '',
    },
  },
  // PickUpConfirm
  {
    '5mftpvz8': {
      'en': 'Confirm Cargo Pickup',
      'ar': '',
      'ur': '',
    },
    'y27q5z5o': {
      'en':
          'Please take a photo of the cargo to confirm pickup and document the condition of the items.',
      'ar': '',
      'ur': '',
    },
    '0qccxqlw': {
      'en': 'Tap to take photo',
      'ar': '',
      'ur': '',
    },
    'd35pe50b': {
      'en': 'Confirm',
      'ar': '',
      'ur': '',
    },
  },
  // Miscellaneous
  {
    'unzz5tz2': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'frnqdsfm': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    '9qv3fivr': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'qlvz8aye': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'ksylrszi': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'xriewaze': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    '7qx2nwv6': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'yi4y3kzo': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'nutibty3': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'wl6q4ngi': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    '03jqlfqh': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    '3c796ogj': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'vjw2ekio': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'r8biatb8': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'eixb20mq': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    '78i1p6ak': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'o9jmfibx': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'k2dgddno': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'z89k6g1z': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'dmy6dz4u': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    '6sznqsqd': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'n5nsob1l': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    '6qqtv1rp': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'kavtf0xg': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'dxx17xod': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    '8j4yyabz': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    'bnn4hkjy': {
      'en': '',
      'ar': '',
      'ur': '',
    },
    '3ldmfysi': {
      'en': '',
      'ar': '',
      'ur': '',
    },
  },
].reduce((a, b) => a..addAll(b));
