// ignore_for_file: non_constant_identifier_names

import 'package:notewish/src/core/constants/color_constants.dart';
import 'package:notewish/src/core/constants/firebase_constants.dart';
import 'package:notewish/src/core/constants/localdb_constants.dart';

class Constants {
  static final STORAGE = FirebaseConstants();
  static final LOCALDB = LocalDBconstants();
  static final COLOR = ColorConstants();
}
