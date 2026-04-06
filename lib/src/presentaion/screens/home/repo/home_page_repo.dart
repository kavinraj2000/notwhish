import 'package:logger/logger.dart';
import 'package:notewish/src/domain/datasource/localdb_data.dart';

class HomePageRepo {
  final LocaldbData localdb;
  final log = Logger();

  HomePageRepo(this.localdb);
}
