import 'package:cached_image/cached_image.dart';

/// In-memory [CacheMetadataStore] whose [dispose] keeps its data.
///
/// Models a persistent host store (e.g. MMKV) so tests can exercise behavior
/// across [DefaultCacheManager] lifecycles.
final class PersistentMemoryMetadataStore implements CacheMetadataStore {
  final Map<String, String> _data = <String, String>{};

  /// Number of times [dispose] has been called.
  int disposeCount = 0;

  @override
  Future<void> initialize() async {}

  @override
  String? getString(String key) => _data[key];

  @override
  void putString(String key, String value) {
    _data[key] = value;
  }

  @override
  void remove(String key) {
    _data.remove(key);
  }

  @override
  bool containsKey(String key) => _data.containsKey(key);

  @override
  List<String> get keys => _data.keys.toList(growable: false);

  @override
  int get length => _data.length;

  @override
  void clear() => _data.clear();

  @override
  Future<void> dispose() async {
    disposeCount++;
  }
}
