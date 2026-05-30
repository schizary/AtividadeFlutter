//tive que colocar isso aqui pq não consegui rodar o android studio, entao tentei no chrome

export 'sqflite_setup_stub.dart'
    if (dart.library.io) 'sqflite_setup_io.dart'
    if (dart.library.html) 'sqflite_setup_web.dart';
