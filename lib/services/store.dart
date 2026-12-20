import 'package:shared_preferences/shared_preferences.dart';

import '../models/scan_record.dart';

/// Local persistence for saved scans and the language choice.
class Store {
  static const String _scansKey = 'bonescan_scans_v1';
  static const String _langKey = 'bonescan_lang_ar_v1';

  static Future<List<ScanRecord>> loadScans() async {
    final prefs = await SharedPreferences.getInstance();
    return ScanRecord.decodeList(prefs.getString(_scansKey));
  }

  static Future<void> saveScans(List<ScanRecord> records) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_scansKey, ScanRecord.encodeList(records));
  }

  static Future<bool> loadArabic() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_langKey) ?? true;
  }

  static Future<void> saveArabic(bool ar) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_langKey, ar);
  }
}
