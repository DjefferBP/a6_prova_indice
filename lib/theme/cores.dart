import 'package:material_ui/material_ui.dart';

class Cores {
  static const petroleo = Color(0xFF0B4F5C);
  static const petroleoEscuro = Color(0xFF063D47);
  static const teal = Color(0xFF0D9488);
  static const tealClaro = Color(0xFFCCFBF1);
  static const coral = Color(0xFFFF6B5B);
  static const coralClaro = Color(0xFFFFE4E1);
  static const fundo = Color(0xFFF8FAFC);
  static const borda = Color(0xFFE2E8F0);
  static const texto = Color(0xFF0F172A);
  static const textoSecundario = Color(0xFF64748B);
}

class Estilos {
  static const titulo = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Cores.texto,
  );

  static const subTitulo = TextStyle(
    fontSize: 13,
    color: Cores.textoSecundario,
  );

  static const negrito = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
    color: Cores.texto,
  );
}
