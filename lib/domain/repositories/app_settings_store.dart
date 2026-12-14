import 'package:shared_database/shared_database.dart';

/// App preferences persisted as a single JSON document in the shared
/// database (`hmis_config` collection, `settings` record).
class AppSettingsStore {
  AppSettingsStore();

  static const collectionName = 'hmis_config';
  static const recordId = 'settings';

  Future<bool> readDark() async {
    await SharedDatabase.ensureCollection(collectionName);
    final record = await SharedDatabase.getById(collectionName, recordId);
    return record?.data['dark'] == true;
  }

  Future<void> writeDark(bool value) async {
    await SharedDatabase.ensureCollection(collectionName);
    await SharedDatabase.put(
      collectionName,
      {'dark': value},
      id: recordId,
    );
  }
}