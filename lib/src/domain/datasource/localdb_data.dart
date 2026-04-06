import 'package:logger/logger.dart';
import 'package:notewish/src/core/constants/constants.dart';
import 'package:notewish/src/core/helper/store_helper.dart';
import 'package:notewish/src/domain/model/notes_model.dart';

class LocaldbData {
  final StoreHelper localdbhelper;
  final log = Logger();

  LocaldbData(this.localdbhelper);

  Future<List<NotesModel>> getData() async {
    try {
      final records = await localdbhelper.getData(Constants.LOCALDB.STORENAME);

      final notes = records.map((record) {
        return NotesModel.fromJson(record.value, );
      }).toList();

      log.i("LOCAL GET: ${notes.length} notes");
      return notes;
    } catch (e) {
      log.e("LOCAL GET ERROR: $e");
      rethrow;
    }
  }

  Stream<List<NotesModel>> watchData() {
    return localdbhelper.watchData(Constants.LOCALDB.STORENAME).map((records) {
      return records.map((record) {
        return NotesModel.fromJson(record.value, );
      }).toList();
    });
  }

  Future<int> addData(NotesModel note) async {
    try {
      final id = await localdbhelper.addData(
        Constants.LOCALDB.STORENAME,
        note.toJson(),
      );

      log.i("LOCAL ADD: id=$id");
      return id;
    } catch (e) {
      log.e("LOCAL ADD ERROR: $e");
      rethrow;
    }
  }

  Future<void> updateData(NotesModel note) async {
    try {
      await localdbhelper.updateData(
        Constants.LOCALDB.STORENAME,
        int.parse(note.id),
        note.toJson(),
      );

      log.i("LOCAL UPDATE: id=${note.id}");
    } catch (e) {
      log.e("LOCAL UPDATE ERROR: $e");
      rethrow;
    }
  }

  Future<void> deleteData(String id) async {
    try {
      await localdbhelper.deleteData(
        Constants.LOCALDB.STORENAME,
        int.parse(id),
      );

      log.i("LOCAL DELETE: id=$id");
    } catch (e) {
      log.e("LOCAL DELETE ERROR: $e");
      rethrow;
    }
  }
}
