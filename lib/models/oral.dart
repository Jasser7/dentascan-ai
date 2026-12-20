/// Oral condition classes the model predicts, with bilingual labels and advice.
class OralClass {
  final String en;
  final String ar;
  final String descriptionAr;
  final String descriptionEn;
  final String treatmentAr;
  final String treatmentEn;
  final String medicationAr;
  final String medicationEn;
  final String adviceAr;
  final String adviceEn;

  const OralClass({
    required this.en,
    required this.ar,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.treatmentAr,
    required this.treatmentEn,
    required this.medicationAr,
    required this.medicationEn,
    required this.adviceAr,
    required this.adviceEn,
  });

  String label(bool ar) => ar ? this.ar : en;
  String description(bool ar) => ar ? descriptionAr : descriptionEn;
  String treatment(bool ar) => ar ? treatmentAr : treatmentEn;
  String medication(bool ar) => ar ? medicationAr : medicationEn;
  String advice(bool ar) => ar ? adviceAr : adviceEn;
}

/// Order matches the model's output index.
const List<OralClass> kOral = [
  OralClass(
    en: 'Calculus',
    ar: 'جير الأسنان',
    descriptionAr: 'ترسّب معادن على الأسنان (جير) نتيجة البلاك المتراكم.',
    descriptionEn: 'Hardened plaque (tartar) formed by mineral deposits on teeth.',
    treatmentAr: 'تنظيف احترافي (تقليح) عند طبيب أسنان.',
    treatmentEn: 'Professional dental cleaning (scaling).',
    medicationAr: 'غسول فم مطهّر لتقليل البكتيريا.',
    medicationEn: 'Antiseptic mouthwash.',
    adviceAr: 'فرشاة مرتين يوميًا، خيط أسنان، ومتابعة دورية.',
    adviceEn: 'Brush twice daily, floss, and keep regular checkups.',
  ),
  OralClass(
    en: 'Caries',
    ar: 'تسوس الأسنان',
    descriptionAr: 'تسوّس ناتج عن نشاط بكتيري بيكسر مينا السن.',
    descriptionEn: 'Tooth decay caused by bacterial activity breaking down enamel.',
    treatmentAr: 'حشو أو تاج أو علاج عصب حسب الحالة.',
    treatmentEn: 'Filling, crown, or root canal depending on severity.',
    medicationAr: 'فلورايد أو جلّات لتخفيف الحساسية.',
    medicationEn: 'Fluoride varnish or desensitising agents.',
    adviceAr: 'تقليل السكر واستخدام معجون بالفلورايد.',
    adviceEn: 'Reduce sugar intake and use fluoride toothpaste.',
  ),
  OralClass(
    en: 'Gingivitis',
    ar: 'التهاب اللثة',
    descriptionAr: 'التهاب بسيط في اللثة مع احمرار وتورّم.',
    descriptionEn: 'Mild gum disease causing redness and swelling.',
    treatmentAr: 'تنظيف احترافي وتحسين نظافة الفم.',
    treatmentEn: 'Professional cleaning and better oral hygiene.',
    medicationAr: 'غسول مطهّر (كلورهيكسيدين) حسب وصف الطبيب.',
    medicationEn: 'Antibacterial rinse (chlorhexidine) as prescribed.',
    adviceAr: 'فرشاة ناعمة وتنظيف بين الأسنان يوميًا.',
    adviceEn: 'Soft brush and daily cleaning between teeth.',
  ),
  OralClass(
    en: 'Hypodontia',
    ar: 'نقص الأسنان',
    descriptionAr: 'غياب تكوّني لسن أو أكثر من الأسنان.',
    descriptionEn: 'Congenital absence of one or more teeth.',
    treatmentAr: 'تقييم تقويم، وزراعة أو جسر.',
    treatmentEn: 'Orthodontic assessment, implant or bridge.',
    medicationAr: 'مش محتاج دواء — التدخل تركيبي.',
    medicationEn: 'Not applicable - structural intervention.',
    adviceAr: 'استشارة طبيب أسنان أو تقويم مبكرًا.',
    adviceEn: 'See a dentist or orthodontist early.',
  ),
  OralClass(
    en: 'Ulcers',
    ar: 'تقرحات الفم',
    descriptionAr: 'تقرحات صغيرة مؤلمة في الفم أو عند اللثة.',
    descriptionEn: 'Small painful lesions in the mouth or at the gum line.',
    treatmentAr: 'غالبًا بتشفى لوحدها، والعلاج الموضعي بيسرّع الشفاء.',
    treatmentEn: 'Usually heal on their own; topical treatment speeds it up.',
    medicationAr: 'جل مسكّن موضعي أو غسول مضاد للالتهاب.',
    medicationEn: 'Topical analgesic gel or anti-inflammatory rinse.',
    adviceAr: 'تجنّب الأكل الحار والحمضي وقت الشفاء.',
    adviceEn: 'Avoid spicy or acidic food while healing.',
  ),
];
