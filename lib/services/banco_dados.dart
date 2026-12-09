import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/usuario.dart';

class BancoDados {
  static Database? _db;

  static Future<Database> get db async {
    _db ??= await openDatabase(
      join(await getDatabasesPath(), 'biovision.db'),
      version: 1,
      onCreate: (db, version) => db.execute('''
        CREATE TABLE usuarios (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nome TEXT NOT NULL,
          email TEXT NOT NULL UNIQUE,
          senha_hash TEXT NOT NULL
        )
      '''),
    );
    return _db!;
  }

  static String normalizarEmail(String email) => email.trim().toLowerCase();

  static String gerarHash(String senha) =>
      sha256.convert(utf8.encode(senha)).toString();

  static Future<bool> emailExiste(String email) async {
    final resultado = await (await db).query(
      'usuarios',
      where: 'email = ?',
      whereArgs: [normalizarEmail(email)],
    );
    return resultado.isNotEmpty;
  }

  static Future<void> cadastrar(String nome, String email, String senha) async {
    await (await db).insert('usuarios', {
      'nome': nome.trim(),
      'email': normalizarEmail(email),
      'senha_hash': gerarHash(senha),
    });
  }

  static Future<Usuario?> login(String email, String senha) async {
    final resultado = await (await db).query(
      'usuarios',
      where: 'email = ? AND senha_hash = ?',
      whereArgs: [normalizarEmail(email), gerarHash(senha)],
    );
    if (resultado.isEmpty) return null;
    return Usuario.fromMap(resultado.first);
  }
}
