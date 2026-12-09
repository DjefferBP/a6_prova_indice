import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/estrutura.dart';
import '../models/questao.dart';
import '../models/sistema.dart';

class DadosLocais {
  static Future<List<dynamic>> _ler(String arquivo) async =>
      jsonDecode(await rootBundle.loadString(arquivo));

  static Future<List<Sistema>> sistemas() async =>
      (await _ler('data/systems.json')).map((e) => Sistema.fromJson(e)).toList();

  static Future<List<Estrutura>> estruturas() async =>
      (await _ler('data/structures.json'))
          .map((e) => Estrutura.fromJson(e))
          .toList();

  static Future<List<Questao>> questoes() async =>
      (await _ler('data/questions.json')).map((e) => Questao.fromJson(e)).toList();
}
