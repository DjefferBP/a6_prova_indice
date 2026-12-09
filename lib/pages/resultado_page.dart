import 'package:material_ui/material_ui.dart';

import '../models/tentativa.dart';
import '../theme/cores.dart';
import '../widgets/cartao.dart';
import '../widgets/icone.dart';
import '../widgets/layout_principal.dart';
import '../widgets/navegacao.dart';
import 'inicio_page.dart';
import 'quiz_page.dart';

class ResultadoPage extends StatelessWidget {
  final Tentativa tentativa;
  final int total;

  const ResultadoPage({super.key, required this.tentativa, required this.total});

  String get _percentual {
    final valor = tentativa.acertos / total * 100;
    final texto = valor == valor.roundToDouble()
        ? valor.toInt().toString()
        : valor.toStringAsFixed(1).replaceAll('.', ',');
    return '$texto%';
  }

  @override
  Widget build(BuildContext context) {
    return LayoutPrincipal(
      ativo: 2,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Resultado do quiz', style: Estilos.titulo),
          const SizedBox(height: 16),
          Cartao(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                const Text('Pontuação', style: Estilos.subtitulo),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 10),
                  decoration: BoxDecoration(
                    color: Cores.petroleo,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${tentativa.pontuacao}/${total * 10}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    _item('confirmar', Cores.teal, '${tentativa.acertos}', 'Acertos'),
                    _item('fechar', Cores.coral, '${total - tentativa.acertos}', 'Erros'),
                    _item('ranking', Cores.petroleo, _percentual, 'Aproveitamento'),
                    _item('relogio', Cores.petroleo, '${tentativa.duracaoSegundos} s', 'Tempo'),
                  ],
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    FilledButton.icon(
                      style: FilledButton.styleFrom(backgroundColor: Cores.coral),
                      onPressed: () => Navigator.of(context).pushReplacement(
                        rota(const QuizPage(iniciarDireto: true)),
                      ),
                      icon: const Icone('restaurar', tamanho: 16),
                      label: const Text('Refazer quiz'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => irPara(context, const InicioPage()),
                      icon: const Icone('inicio', cor: Cores.petroleo, tamanho: 16),
                      label: const Text('Voltar ao início'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(String icone, Color cor, String valor, String rotulo) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: Cores.borda),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icone(icone, cor: cor),
            const SizedBox(height: 6),
            Text(valor, style: Estilos.negrito.copyWith(fontSize: 18)),
            Text(rotulo, style: Estilos.subtitulo.copyWith(fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
