import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:logger/logger.dart';
import 'package:notewish/src/core/constants/constants.dart';
import 'package:notewish/src/domain/datasource/localdb_data.dart';
import 'package:notewish/src/domain/model/notes_model.dart';

class NotepadRepo {
  final Logger log = Logger();
  // final LocaldbData localdb;
  final FirebaseFirestore firestore;

  NotepadRepo(this.firestore);
  Stream<List<NotesModel>> getAllData() {
    return firestore
        .collection(Constants.STORAGE.NOTES_COLLECTION)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            final Map<String, dynamic> data = doc.data();
            return NotesModel.fromJson({...data, "id": doc.id});
          }).toList();
        });
  }

  Future<void> addNotes(NotesModel note) async {
    try {
      await firestore
          .collection(Constants.STORAGE.NOTES_COLLECTION)
          .add(note.toJson());

      log.i("ADD SUCCESS");
    } catch (e) {
      log.e("ADD ERROR: $e");
      rethrow;
    }
  }

  Future<void> updateNotes(NotesModel note) async {
    try {
      await firestore
          .collection(Constants.STORAGE.NOTES_COLLECTION)
          .doc(note.id)
          .update(note.toJson());

      // await localdb.updateData(note);

      log.i("UPDATE SUCCESS id=${note.id}");
    } catch (e) {
      log.e("UPDATE ERROR: $e");
      rethrow;
    }
  }

  Future<void> deleteNotes(String id) async {
    try {
      log.d("DELETE REQUEST ID = $id");

      final docRef = firestore
          .collection(Constants.STORAGE.NOTES_COLLECTION)
          .doc(id);

      await docRef.delete();
      log.i("REMOTE DELETE SUCCESS id=$id");

      // await localdb.deleteData(id);
      log.i("LOCAL DELETE SUCCESS id=$id");
    } catch (e) {
      log.e("DELETE ERROR: $e");
      rethrow;
    }
  }
}
