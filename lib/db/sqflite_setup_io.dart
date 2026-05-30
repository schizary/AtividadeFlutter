//tive que colocar isso aqui pq não consegui rodar o android studio, entao tentei no chrome

import 'dart:io';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';

Future<void> setupSqflite() async {
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
}
