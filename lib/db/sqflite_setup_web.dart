// Necessário para rodar no Chrome (sem Android Studio).
// Requer: dart run sqflite_common_ffi_web:setup

import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

Future<void> setupSqflite() async {
  // Modo sem SharedWorker — mais estável no Chrome local
  databaseFactory = databaseFactoryFfiWebNoWebWorker;
}
