import 'package:logger/logger.dart';
import 'package:sembast/sembast.dart';
import 'package:notewish/src/domain/database/sembast.dart';

class StoreHelper {
  final Sembast db;
  final log = Logger();

  StoreHelper(this.db);

  Future<int> addData(
    String tableName,
    Map<String, dynamic> data,
  ) async {
    try {
      final database = await db.database;
      final store = intMapStoreFactory.store(tableName);

      final id = await store.add(database, data);

      log.i("ADD [$tableName] id=$id data=$data");
      return id;
    } catch (e, s) {
      log.e("ADD ERROR [$tableName]: $e", stackTrace: s);
      rethrow;
    }
  }

  Future<List<RecordSnapshot<int, Map<String, dynamic>>>> getData(
    String tableName,
  ) async {
    try {
      final database = await db.database;
      final store = intMapStoreFactory.store(tableName);

      final records = await store.find(database);

      log.i("GET [$tableName] count=${records.length}");
      return records;
    } catch (e, s) {
      log.e("GET ERROR [$tableName]: $e", stackTrace: s);
      rethrow;
    }
  }

  Stream<List<RecordSnapshot<int, Map<String, dynamic>>>> watchData(
    String tableName,
  ) async* {
    final database = await db.database;
    final store = intMapStoreFactory.store(tableName);

    yield* store.query().onSnapshots(database);
  }

  Future<void> updateData(
    String tableName,
    int id,
    Map<String, dynamic> data,
  ) async {
    try {
      final database = await db.database;
      final store = intMapStoreFactory.store(tableName);

      await store.record(id).update(database, data);

      log.i("UPDATE [$tableName] id=$id data=$data");
    } catch (e, s) {
      log.e("UPDATE ERROR [$tableName]: $e", stackTrace: s);
      rethrow;
    }
  }

  Future<void> deleteData(
    String tableName,
    int id,
  ) async {
    try {
      final database = await db.database;
      final store = intMapStoreFactory.store(tableName);

      await store.record(id).delete(database);

      log.i("DELETE [$tableName] id=$id");
    } catch (e, s) {
      log.e("DELETE ERROR [$tableName]: $e", stackTrace: s);
      rethrow;
    }
  }

  Filter getDataFilter(Map<String, dynamic> filterData) {
    try {
      for (String key in filterData.keys) {
        switch (key) {
          case 'and':
            final list = List<Map<String, dynamic>>.from(filterData[key]);
            return Filter.and(list.map(getDataFilter).toList());

          case 'or':
            final list = List<Map<String, dynamic>>.from(filterData[key]);
            return Filter.or(list.map(getDataFilter).toList());

          case 'not':
            return Filter.not(getDataFilter(filterData[key]));

          case 'equals':
            final map = filterData[key];
            final k = map.keys.first;
            return Filter.equals(k, map[k]);

          case 'notEquals':
            final map = filterData[key];
            final k = map.keys.first;
            return Filter.notEquals(k, map[k]);

          case 'greaterThan':
            final map = filterData[key];
            final k = map.keys.first;
            return Filter.greaterThan(k, map[k]);

          case 'lessThan':
            final map = filterData[key];
            final k = map.keys.first;
            return Filter.lessThan(k, map[k]);

          case 'inList':
            final map = filterData[key];
            final k = map.keys.first;
            return Filter.inList(k, map[k]);

          default:
            final map = filterData[key];
            return Filter.byKey(map['key']);
        }
      }
    } catch (e) {
      log.e("FILTER ERROR: $e");
    }

    throw Exception("Invalid Filter");
  }
}
