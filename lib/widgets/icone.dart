import 'package:material_ui/material_ui.dart';

class Icone extends StatelessWidget {
  final String nome;
  final Color cor;
  final double tamanho;

  const Icone(
    this.nome, {
    super.key,
    this.cor = Colors.white,
    this.tamanho = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/icones/png_branco/$nome.png',
      width: tamanho,
      height: tamanho,
      color: cor,
    );
  }
}
