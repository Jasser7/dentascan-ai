/// Minimal bilingual dictionary, Arabic first.
class S {
  final bool ar;
  const S(this.ar);

  String get appName => ar ? 'دنتاسكان' : 'DentaScan';
  String get appLatin => 'DentaScan AI';
  String get tagline => ar ? 'كشف أمراض الفم من صورة' : 'Oral disease detection from a photo';

  String get home => ar ? 'الرئيسية' : 'Home';
  String get history => ar ? 'السجل' : 'History';
  String get about => ar ? 'عن التطبيق' : 'About';

  String get heroTitle => ar ? 'افحص صورة الفم' : 'Check a mouth photo';
  String get heroBody => ar
      ? 'ارفع صورة واضحة للفم أو الأسنان، والتطبيق يحدد الحالة المحتملة ونسبة الثقة والخطوة التالية.'
      : 'Upload a clear photo of the mouth or teeth and get the likely condition, confidence and next step.';
  String get startScan => ar ? 'ابدأ الفحص' : 'Start scan';
  String get pickImage => ar ? 'اختر صورة الفم' : 'Choose a photo';
  String get changeImage => ar ? 'تغيير الصورة' : 'Change photo';
  String get analyze => ar ? 'تحليل الصورة' : 'Analyze photo';
  String get analyzing => ar ? 'جارٍ التحليل…' : 'Analyzing…';
  String get noImage => ar ? 'مفيش صورة لسه' : 'No photo yet';
  String get result => ar ? 'النتيجة' : 'Result';
  String get confidence => ar ? 'نسبة الثقة' : 'Confidence';
  String get topClasses => ar ? 'احتمالات أخرى' : 'Other probabilities';
  String get treatment => ar ? 'العلاج' : 'Treatment';
  String get surgery => ar ? 'الدواء' : 'Medication';
  String get recovery => ar ? 'نصيحة' : 'Advice';
  String get saveResult => ar ? 'حفظ في السجل' : 'Save to history';
  String get saved => ar ? 'اتحفظ في السجل' : 'Saved to history';
  String get disclaimer => ar
      ? 'النتيجة دي مساعدة أولية بالذكاء الاصطناعي، ومش بديل عن كشف طبيب أسنان.'
      : 'This is an AI-assisted preliminary result, not a substitute for a dentist.';
  String get emptyHistory => ar ? 'لسه مفيش فحوصات محفوظة' : 'No saved scans yet';
  String get emptyHistoryBody => ar
      ? 'أول ما تعمل فحص وتحفظه هيظهر هنا.'
      : 'Your saved scans will appear here.';
  String get deleteAll => ar ? 'مسح الكل' : 'Clear all';
  String get scans => ar ? 'فحص' : 'scans';
  String get recent => ar ? 'آخر الفحوصات' : 'Recent scans';
  String get aboutBody => ar
      ? 'دنتاسكان تطبيق بيستخدم موديل ذكاء اصطناعي (EfficientNet-B0) مدرَّب على صور الفم لتصنيف ٥ حالات شائعة.'
      : 'DentaScan uses an EfficientNet-B0 model trained on oral photos to classify five common conditions.';
  String get techStack => ar ? 'البناء والتقنية' : 'Built with';
  String get privacy => ar
      ? 'الصور بتتحلل جوّه جهازك، ومفيش صور بتترفع لأي سيرفر.'
      : 'Photos are analyzed on your device. No image leaves your machine.';
  String get modelInfo => ar ? 'الموديل' : 'Model';
  String get language => ar ? 'English' : 'العربية';
  String get error => ar ? 'حصل خطأ' : 'Something went wrong';
  String get retry => ar ? 'جرّب تاني' : 'Try again';
  String get offlineNote => ar
      ? 'التحليل بيشتغل في المتصفح مباشرة — من غير سيرفر.'
      : 'Analysis runs directly in the browser, with no server.';
  String get viewResult => ar ? 'عرض النتيجة' : 'View result';
  String get delete => ar ? 'حذف' : 'Delete';
}
