import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:pework/core/database/database_helper.dart';

part 'database_providers.g.dart';

@riverpod
DatabaseHelper databaseHelper(DatabaseHelperRef ref) {
  return DatabaseHelper.instance;
}
