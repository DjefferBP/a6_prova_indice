import 'package:material_ui/material_ui.dart';

import '../models/estrutura.dart';
import '../models/sistema.dart';
import '../theme/cores.dart';
import '../widgets/cartao.dart';
import '../widgets/icone.dart';
import '../widgets/layout_principal.dart';

class DetalhesPage extends StatelessWidget {
  final Estrutura estrutura;
  final Sistema sistema;

  const DetalhesPage({super.key, required this.estrutura, required this.sistema});

  @override
  Widget build(BuildContext context) {
    return LayoutPrincipal(
      ativo: 1,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icone('voltar', cor: Cores.texto),
              ),
              const SizedBox(width: 4),
              const Text('Detalhes da estrutura', style: Estilos.titulo),
            ],
          ),
          const SizedBox(height: 16),
          Cartao(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    estrutura.imagem,
                    width: 260,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        estrutura.nome,
                        style: Estilos.titulo.copyWith(fontSize: 26),
                      ),
                      const SizedBox(height: 6),
                      Selo('Sistema ${sistema.nome.toLowerCase()}'),
                      const SizedBox(height: 16),
                      _info('info', 'Localização', '${estrutura.localizacao}.'),
                      _info('camadas', 'Descrição', estrutura.descricao),
                      _info('confirmar', 'Função principal', estrutura.funcao),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _info(String icone, String titulo, String texto) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Cores.borda),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icone(icone, cor: Cores.teal, tamanho: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo, style: Estilos.negrito.copyWith(fontSize: 14)),
                const SizedBox(height: 2),
                Text(texto, style: Estilos.subtitulo),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
