import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../application/insert_entry.dart';

final insertEntryProvider = Provider<InsertEntry>(
  (ref) => InsertEntry(ref.watch(entryRepositoryProvider)),
);
