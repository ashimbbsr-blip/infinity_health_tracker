class AppStrings {
  final String language;
  AppStrings(this.language);

  bool get isBengali => language == 'bn';

  String get appName => _t('appName');
  String get tagline => _t('tagline');
  String get dashboard => _t('dashboard');
  String get foodSearch => _t('foodSearch');
  String get meals => _t('meals');
  String get settings => _t('settings');
  String get micronutrients => _t('micronutrients');
  String get calories => _t('calories');
  String get protein => _t('protein');
  String get carbs => _t('carbs');
  String get fat => _t('fat');
  String get fiber => _t('fiber');
  String get water => _t('water');
  String get breakfast => _t('breakfast');
  String get lunch => _t('lunch');
  String get dinner => _t('dinner');
  String get snack => _t('snack');
  String get addFood => _t('addFood');
  String get searchFood => _t('searchFood');
  String get scanFood => _t('scanFood');
  String get today => _t('today');
  String get goal => _t('goal');
  String get remaining => _t('remaining');
  String get consumed => _t('consumed');
  String get grams => _t('grams');
  String get mg => _t('mg');
  String get mcg => _t('mcg');
  String get ml => _t('ml');
  String get kcal => _t('kcal');
  String get age => _t('age');
  String get gender => _t('gender');
  String get height => _t('height');
  String get weight => _t('weight');
  String get activityLevel => _t('activityLevel');
  String get fitnessGoal => _t('fitnessGoal');
  String get male => _t('male');
  String get female => _t('female');
  String get sedentary => _t('sedentary');
  String get lightlyActive => _t('lightlyActive');
  String get moderatelyActive => _t('moderatelyActive');
  String get veryActive => _t('veryActive');
  String get extraActive => _t('extraActive');
  String get loseWeight => _t('loseWeight');
  String get maintain => _t('maintain');
  String get gainMuscle => _t('gainMuscle');
  String get healthyFatLoss => _t('healthyFatLoss');
  String get next => _t('next');
  String get back => _t('back');
  String get save => _t('save');
  String get cancel => _t('cancel');
  String get delete => _t('delete');
  String get edit => _t('edit');
  String get done => _t('done');
  String get search => _t('search');
  String get noResults => _t('noResults');
  String get offline => _t('offline');
  String get loading => _t('loading');
  String get error => _t('error');
  String get retry => _t('retry');
  String get theme => _t('theme');
  String get languageLabel => _t('language');
  String get lightMode => _t('lightMode');
  String get darkMode => _t('darkMode');
  String get systemDefault => _t('systemDefault');
  String get english => _t('english');
  String get bengali => _t('bengali');
  String get clearCache => _t('clearCache');
  String get resetData => _t('resetData');
  String get about => _t('about');
  String get version => _t('version');
  String get servingSize => _t('servingSize');
  String get quantity => _t('quantity');
  String get addToMeal => _t('addToMeal');
  String get selectMeal => _t('selectMeal');
  String get nutritionFacts => _t('nutritionFacts');
  String get vitamins => _t('vitamins');
  String get minerals => _t('minerals');
  String get welcomeTitle => _t('welcomeTitle');
  String get welcomeSubtitle => _t('welcomeSubtitle');
  String get getStarted => _t('getStarted');
  String get profile => _t('profile');
  String get bmr => _t('bmr');
  String get tdee => _t('tdee');
  String get bmi => _t('bmi');
  String get dailyGoals => _t('dailyGoals');
  String get weeklyProgress => _t('weeklyProgress');
  String get noFoodLogged => _t('noFoodLogged');
  String get tapToAdd => _t('tapToAdd');
  String get permissionDenied => _t('permissionDenied');
  String get cameraPermission => _t('cameraPermission');
  String get openSettings => _t('openSettings');
  String get detectingFood => _t('detectingFood');
  String get foodDetected => _t('foodDetected');
  String get confirmFood => _t('confirmFood');
  String get confidence => _t('confidence');
  String get lowConfidence => _t('lowConfidence');
  String get tryAgain => _t('tryAgain');
  String get customFood => _t('customFood');
  String get recent => _t('recent');
  String get vitaminA => _t('vitaminA');
  String get vitaminB => _t('vitaminB');
  String get vitaminC => _t('vitaminC');
  String get vitaminD => _t('vitaminD');
  String get vitaminE => _t('vitaminE');
  String get calcium => _t('calcium');
  String get iron => _t('iron');
  String get magnesium => _t('magnesium');
  String get potassium => _t('potassium');
  String get zinc => _t('zinc');
  String get updateProfile => _t('updateProfile');
  String get calorieGoal => _t('calorieGoal');
  String get proteinGoal => _t('proteinGoal');
  String get carbsGoal => _t('carbsGoal');
  String get fatGoal => _t('fatGoal');
  String get step => _t('step');
  String get ofWord => _t('of');
  String get years => _t('years');
  String get cm => _t('cm');
  String get kg => _t('kg');
  String get dailySummary => _t('dailySummary');
  String get statusOver => _t('statusOver');
  String get statusGood => _t('statusGood');
  String get statusLow => _t('statusLow');
  String get statusVeryLow => _t('statusVeryLow');
  String get update => _t('update');

  String _t(String key) => _translations[language]?[key] ?? _translations['en']![key] ?? key;

  static const Map<String, Map<String, String>> _translations = {
    'en': {
      'appName': 'Infinity Health Tracker',
      'tagline': 'Better Health Every Day',
      'dashboard': 'Dashboard',
      'foodSearch': 'Food Search',
      'meals': 'Meals',
      'settings': 'Settings',
      'micronutrients': 'Micronutrients',
      'calories': 'Calories',
      'protein': 'Protein',
      'carbs': 'Carbs',
      'fat': 'Fat',
      'fiber': 'Fiber',
      'water': 'Water',
      'breakfast': 'Breakfast',
      'lunch': 'Lunch',
      'dinner': 'Dinner',
      'snack': 'Snack',
      'addFood': 'Add Food',
      'searchFood': 'Search Food',
      'scanFood': 'Scan Food',
      'today': 'Today',
      'goal': 'Goal',
      'remaining': 'Remaining',
      'consumed': 'Consumed',
      'grams': 'g',
      'mg': 'mg',
      'mcg': 'mcg',
      'ml': 'ml',
      'kcal': 'kcal',
      'age': 'Age',
      'gender': 'Gender',
      'height': 'Height',
      'weight': 'Weight',
      'activityLevel': 'Activity Level',
      'fitnessGoal': 'Fitness Goal',
      'male': 'Male',
      'female': 'Female',
      'sedentary': 'Sedentary',
      'lightlyActive': 'Lightly Active',
      'moderatelyActive': 'Moderately Active',
      'veryActive': 'Very Active',
      'extraActive': 'Extra Active',
      'loseWeight': 'Lose Weight',
      'maintain': 'Maintain Weight',
      'gainMuscle': 'Gain Muscle',
      'healthyFatLoss': 'Healthy Fat Loss',
      'next': 'Next',
      'back': 'Back',
      'save': 'Save',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'edit': 'Edit',
      'done': 'Done',
      'search': 'Search',
      'noResults': 'No results found',
      'offline': 'You\'re offline',
      'loading': 'Loading...',
      'error': 'Something went wrong',
      'retry': 'Retry',
      'theme': 'Theme',
      'language': 'Language',
      'lightMode': 'Light Mode',
      'darkMode': 'Dark Mode',
      'systemDefault': 'System Default',
      'english': 'English',
      'bengali': 'বাংলা',
      'clearCache': 'Clear Cache',
      'resetData': 'Reset All Data',
      'about': 'About',
      'version': 'Version',
      'servingSize': 'Serving Size',
      'quantity': 'Quantity',
      'addToMeal': 'Add to Meal',
      'selectMeal': 'Select Meal',
      'nutritionFacts': 'Nutrition Facts',
      'vitamins': 'Vitamins',
      'minerals': 'Minerals',
      'welcomeTitle': 'Welcome to\nInfinity Health Tracker',
      'welcomeSubtitle': 'Your personal nutrition companion.\nTrack calories, macros & vitamins.',
      'getStarted': 'Get Started',
      'profile': 'Profile',
      'bmr': 'BMR',
      'tdee': 'TDEE',
      'bmi': 'BMI',
      'dailyGoals': 'Daily Goals',
      'weeklyProgress': 'Weekly Progress',
      'noFoodLogged': 'No food logged yet',
      'tapToAdd': 'Tap + to add food',
      'permissionDenied': 'Permission Denied',
      'cameraPermission': 'Camera permission is required to scan food.',
      'openSettings': 'Open Settings',
      'detectingFood': 'Detecting food...',
      'foodDetected': 'Food Detected',
      'confirmFood': 'Confirm Food',
      'confidence': 'Confidence',
      'lowConfidence': 'Low confidence. Try retaking.',
      'tryAgain': 'Try Again',
      'customFood': 'Custom Food',
      'recent': 'Recent',
      'vitaminA': 'Vitamin A',
      'vitaminB': 'Vitamin B12',
      'vitaminC': 'Vitamin C',
      'vitaminD': 'Vitamin D',
      'vitaminE': 'Vitamin E',
      'calcium': 'Calcium',
      'iron': 'Iron',
      'magnesium': 'Magnesium',
      'potassium': 'Potassium',
      'zinc': 'Zinc',
      'updateProfile': 'Update Profile',
      'calorieGoal': 'Calorie Goal',
      'proteinGoal': 'Protein Goal',
      'carbsGoal': 'Carbs Goal',
      'fatGoal': 'Fat Goal',
      'step': 'Step',
      'of': 'of',
      'years': 'years',
      'cm': 'cm',
      'kg': 'kg',
      'dailySummary': 'Daily Summary',
      'statusOver': 'Over',
      'statusGood': 'Good',
      'statusLow': 'Low',
      'statusVeryLow': 'Very Low',
      'update': 'Update',
    },
    'bn': {
      'appName': 'ইনফিনিটি হেলথ ট্র্যাকার',
      'tagline': 'প্রতিদিন সুস্বাস্থ্য',
      'dashboard': 'ড্যাশবোর্ড',
      'foodSearch': 'খাবার খুঁজুন',
      'meals': 'খাবার তালিকা',
      'settings': 'সেটিংস',
      'micronutrients': 'মাইক্রোনিউট্রিয়েন্ট',
      'calories': 'ক্যালোরি',
      'protein': 'প্রোটিন',
      'carbs': 'কার্বস',
      'fat': 'ফ্যাট',
      'fiber': 'ফাইবার',
      'water': 'পানি',
      'breakfast': 'সকালের নাস্তা',
      'lunch': 'দুপুরের খাবার',
      'dinner': 'রাতের খাবার',
      'snack': 'স্ন্যাকস',
      'addFood': 'খাবার যোগ করুন',
      'searchFood': 'খাবার অনুসন্ধান',
      'scanFood': 'খাবার স্ক্যান',
      'today': 'আজকে',
      'goal': 'লক্ষ্য',
      'remaining': 'বাকি',
      'consumed': 'গ্রহণ করা',
      'grams': 'গ্রাম',
      'mg': 'মিগ্রা',
      'mcg': 'মাইক্রোগ্রাম',
      'ml': 'মিলি',
      'kcal': 'কিলোক্যালোরি',
      'age': 'বয়স',
      'gender': 'লিঙ্গ',
      'height': 'উচ্চতা',
      'weight': 'ওজন',
      'activityLevel': 'কার্যকলাপের স্তর',
      'fitnessGoal': 'ফিটনেস লক্ষ্য',
      'male': 'পুরুষ',
      'female': 'মহিলা',
      'sedentary': 'নিষ্ক্রিয়',
      'lightlyActive': 'সামান্য সক্রিয়',
      'moderatelyActive': 'মাঝারিভাবে সক্রিয়',
      'veryActive': 'খুব সক্রিয়',
      'extraActive': 'অতিরিক্ত সক্রিয়',
      'loseWeight': 'ওজন কমানো',
      'maintain': 'ওজন বজায় রাখা',
      'gainMuscle': 'পেশী বাড়ানো',
      'healthyFatLoss': 'স্বাস্থ্যকর চর্বি কমানো',
      'next': 'পরবর্তী',
      'back': 'পিছনে',
      'save': 'সংরক্ষণ',
      'cancel': 'বাতিল',
      'delete': 'মুছুন',
      'edit': 'সম্পাদনা',
      'done': 'সম্পন্ন',
      'search': 'অনুসন্ধান',
      'noResults': 'কোনো ফলাফল পাওয়া যায়নি',
      'offline': 'ইন্টারনেট সংযোগ নেই',
      'loading': 'লোড হচ্ছে...',
      'error': 'কিছু ভুল হয়েছে',
      'retry': 'আবার চেষ্টা করুন',
      'theme': 'থিম',
      'language': 'ভাষা',
      'lightMode': 'লাইট মোড',
      'darkMode': 'ডার্ক মোড',
      'systemDefault': 'সিস্টেম ডিফল্ট',
      'english': 'English',
      'bengali': 'বাংলা',
      'clearCache': 'ক্যাশ পরিষ্কার করুন',
      'resetData': 'সব ডেটা রিসেট করুন',
      'about': 'সম্পর্কে',
      'version': 'সংস্করণ',
      'servingSize': 'পরিবেশন আকার',
      'quantity': 'পরিমাণ',
      'addToMeal': 'খাবারে যোগ করুন',
      'selectMeal': 'খাবার নির্বাচন করুন',
      'nutritionFacts': 'পুষ্টির তথ্য',
      'vitamins': 'ভিটামিন',
      'minerals': 'খনিজ',
      'welcomeTitle': 'ইনফিনিটি হেলথ\nট্র্যাকারে স্বাগতম',
      'welcomeSubtitle': 'আপনার ব্যক্তিগত পুষ্টি সহায়ক।\nক্যালোরি, ম্যাক্রো এবং ভিটামিন ট্র্যাক করুন।',
      'getStarted': 'শুরু করুন',
      'profile': 'প্রোফাইল',
      'bmr': 'বিএমআর',
      'tdee': 'টিডিইই',
      'bmi': 'বিএমআই',
      'dailyGoals': 'দৈনিক লক্ষ্যমাত্রা',
      'weeklyProgress': 'সাপ্তাহিক অগ্রগতি',
      'noFoodLogged': 'এখনো কোনো খাবার লগ করা হয়নি',
      'tapToAdd': 'খাবার যোগ করতে + চাপুন',
      'permissionDenied': 'অনুমতি অস্বীকৃত',
      'cameraPermission': 'খাবার স্ক্যান করতে ক্যামেরার অনুমতি প্রয়োজন।',
      'openSettings': 'সেটিংস খুলুন',
      'detectingFood': 'খাবার শনাক্ত করা হচ্ছে...',
      'foodDetected': 'খাবার শনাক্ত হয়েছে',
      'confirmFood': 'খাবার নিশ্চিত করুন',
      'confidence': 'নিশ্চিততা',
      'lowConfidence': 'কম নিশ্চিততা। আবার তুলুন।',
      'tryAgain': 'আবার চেষ্টা করুন',
      'customFood': 'কাস্টম খাবার',
      'recent': 'সাম্প্রতিক',
      'vitaminA': 'ভিটামিন এ',
      'vitaminB': 'ভিটামিন বি১২',
      'vitaminC': 'ভিটামিন সি',
      'vitaminD': 'ভিটামিন ডি',
      'vitaminE': 'ভিটামিন ই',
      'calcium': 'ক্যালসিয়াম',
      'iron': 'আয়রন',
      'magnesium': 'ম্যাগনেসিয়াম',
      'potassium': 'পটাশিয়াম',
      'zinc': 'জিঙ্ক',
      'updateProfile': 'প্রোফাইল আপডেট',
      'calorieGoal': 'ক্যালোরি লক্ষ্য',
      'proteinGoal': 'প্রোটিন লক্ষ্য',
      'carbsGoal': 'কার্বস লক্ষ্য',
      'fatGoal': 'ফ্যাট লক্ষ্য',
      'step': 'ধাপ',
      'of': 'এর',
      'years': 'বছর',
      'cm': 'সেমি',
      'kg': 'কেজি',
      'dailySummary': 'দৈনিক সারসংক্ষেপ',
      'statusOver': 'বেশি',
      'statusGood': 'ভালো',
      'statusLow': 'কম',
      'statusVeryLow': 'অনেক কম',
      'update': 'আপডেট',
    },
  };
}

