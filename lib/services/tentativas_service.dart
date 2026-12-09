import 'dart:convert';
import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/tentativa.dart';

class TentativasService {
  static const _chave = 'tentativas';

  static Future<List<Tentativa>> _todas() async {
    final prefs = await SharedPreferences.getInstance();
    final texto = prefs.getString(_chave);
    if (texto == null) return [];
    return (jsonDecode(texto) as List)
        .map((e) => Tentativa.fromJson(e))
        .toList();
  }

  static Future<void> salvar(Tentativa tentativa) async {
    final prefs = await SharedPreferences.getInstance();
    final lista = await _todas();
    if (lista.any((t) => t.id == tentativa.id)) return;
    lista.add(tentativa);
    await prefs.setString(
      _chave,
      jsonEncode(lista.map((t) => t.toJson()).toList()),
    );
  }

  static Future<List<Tentativa>> doUsuario(int usuarioId) async {
    final lista =
        (await _todas()).where((t) => t.usuarioId == usuarioId).toList();
    lista.sort((a, b) => b.concluidoEm.compareTo(a.concluidoEm));
    return lista;
  }

  static Future<int?> melhorPontuacao(int usuarioId) async {
    final lista = await doUsuario(usuarioId);
    if (lista.isEmpty) return null;
    return lista.map((t) => t.pontuacao).reduce(max);
  }
}
