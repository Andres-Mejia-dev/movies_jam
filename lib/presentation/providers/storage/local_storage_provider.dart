import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movies_jam/infraestructure/datasources/drift_datasources.dart';

import 'package:movies_jam/infraestructure/repositories/local_storage_repository.dart';

final localStorageRepositoryProvider = Provider((ref) {
  return LocalStorageRepositoryImpl(DriftDataSources());
});
