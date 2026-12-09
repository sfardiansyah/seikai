import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../note/domain/repositories.dart';

final entriesProvider = FutureProvider<List<EntryWithCards>>(
  (ref) => ref.watch(entryRepositoryProvider).all(),
);
