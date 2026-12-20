import 'package:flutter/foundation.dart';

import 'models/scan_record.dart';

/// Global, lightweight app state (single-user, local-only).
final ValueNotifier<bool> gArabic = ValueNotifier<bool>(true);
final ValueNotifier<List<ScanRecord>> gScans = ValueNotifier<List<ScanRecord>>([]);
