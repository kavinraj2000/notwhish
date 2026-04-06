import 'package:flutter/foundation.dart';
import 'package:sembast/sembast_io.dart';
import 'package:sembast_web/sembast_web.dart';

class Sembast {
  Sembast();

  static final Sembast instance = Sembast();

  Database? _db;

  DatabaseFactory get _factory {
    return kIsWeb ? databaseFactoryWeb : databaseFactoryIo;
  }

  Future<Database> get database async {
    if (_db != null) return _db!;

    _db = await _factory.openDatabase('notewish.db');
    return _db!;
  }
}
