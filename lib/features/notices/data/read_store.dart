import '../../../core/network/constants/storage_constants.dart';
import '../../../core/network/service/hive_storage_service.dart';

/// Saves the ids of read notices, so read state survives an app restart.
class ReadStore {
  ReadStore(this._storage);

  final HiveStorageService _storage;

  Set<String> readIds() {
    final ids = _storage.read<List>(
      StorageConstants.appBox,
      StorageConstants.readNoticeIds,
    );
    return {...?ids?.cast<String>()};
  }

  Future<void> add(List<String> ids) => _save({...readIds(), ...ids});

  Future<void> remove(String id) => _save(readIds()..remove(id));

  Future<void> _save(Set<String> ids) => _storage.write(
    StorageConstants.appBox,
    StorageConstants.readNoticeIds,
    ids.toList(),
  );
}
