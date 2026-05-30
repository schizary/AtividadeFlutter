import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/contato.dart';
import '../models/transferencia.dart';

Future<Database> getDatabase() async {
  final String path = join(await getDatabasesPath(), 'bank.db');

  return openDatabase(
    path,
    version: 2,
    onCreate: (db, version) async {
      await db.execute('''
        create table transferencias(
          id integer primary key autoincrement,
          valor real,
          numero_conta integer
        )
      ''');

      await db.execute('''
        create table contatos(
          id integer primary key autoincrement,
          nome text,
          numero_conta integer
        )
      ''');
    },
  );
}

Future<int> salvarTransferencia(Transferencia transferencia) async {
  final Database db = await getDatabase();

  final Map<String, dynamic> transferenciaMap = {
    'valor': transferencia.valor,
    'numero_conta': transferencia.numeroConta,
  };

  return db.insert('transferencias', transferenciaMap);
}

Future<List<Transferencia>> buscarTransferencias() async {
  final Database db = await getDatabase();

  final List<Map<String, dynamic>> result = await db.query('transferencias');

  return List.generate(result.length, (i) {
    return Transferencia(
      result[i]['valor'],
      result[i]['numero_conta'],
    );
  });
}

Future<int> salvarContato(Contato contato) async {
  final Database db = await getDatabase();

  return db.insert('contatos', contato.toMap());
}

Future<List<Contato>> buscarContatos() async {
  final Database db = await getDatabase();

  final List<Map<String, dynamic>> resultado = await db.query('contatos');

  return List.generate(resultado.length, (i) {
    return Contato(
      id: resultado[i]['id'],
      nome: resultado[i]['nome'],
      numeroConta: resultado[i]['numero_conta'],
    );
  });
}

Future<void> testarBanco() async {
  final String path = join(await getDatabasesPath(), 'bank.db');

  // await deleteDatabase(path); // ativar quando for necessário apagar todo o banco

  try {
    final Database db = await openDatabase(path);
    print('****Banco de dados encontrado: $path');

    final List<Map<String, dynamic>> tabelas =
        await db.rawQuery("SELECT name FROM sqlite_master WHERE type='table';");

    if (tabelas.isNotEmpty) {
      print('****Tabelas encontradas:');
      for (var tabela in tabelas) {
        print('- ${tabela['name']}');
      }
    } else {
      print('****Nenhuma tabela encontrada no banco.');
    }

    await db.close();
  } catch (e) {
    print('XXXX - Erro ao acessar o banco em: $path — $e');
  }
}
