import 'package:material_ui/material_ui.dart';

import '../models/estrutura.dart';
import '../models/sistema.dart';
import '../services/dados_locais.dart';
import '../theme/cores.dart';
import '../widgets/cartao.dart';
import '../widgets/layout_principal.dart';
import '../widgets/navegacao.dart';
import 'detalhes_page.dart';

class AprenderPage extends StatefulWidget {
  final String filtroInicial;

  const AprenderPage({super.key, this.filtroInicial = 'todos'});

  @override
  State<AprenderPage> createState() => _AprenderPageState();
}

class _AprenderPageState extends State<AprenderPage> {
  late String _filtro = widget.filtroInicial;
  List<Sistema> _sistemas = [];
  List<Estrutura> _estruturas = [];

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final sistemas = await DadosLocais.sistemas();
    final estruturas = await DadosLocais.estruturas();
    if (!mounted) return;
    setState(() {
      _sistemas = sistemas;
      _estruturas = estruturas;
    });
  }

  Sistema _sistemaDe(String id) => _sistemas.firstWhere((s) => s.id == id);

  List<Estrutura> get _filtradas => _filtro == 'todos'
      ? _estruturas
      : _estruturas.where((e) => e.sistemaId == _filtro).toList();

  @override
  Widget build(BuildContext context) {
    final carregado = _sistemas.isNotEmpty;
    return LayoutPrincipal(
      ativo: 1,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Aprender', style: Estilos.titulo),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _chip('todos', 'Todos'),
              for (final s in _sistemas) _chip(s.id, s.nome),
            ],
          ),
          const SizedBox(height: 20),
          if (carregado && _filtro == 'todos')
            for (final s in _sistemas)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _cartaoSistema(
                  s,
                  s.resumo,
                  () => setState(() => _filtro = s.id),
                ),
              ),
          if (carregado && _filtro != 'todos')
            _cartaoSistema(
              _sistemaDe(_filtro),
              _sistemaDe(_filtro).explicacao,
              null,
            ),
          const SizedBox(height: 20),
          const Text('Estruturas', style: Estilos.negrito),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final e in _filtradas)
                SizedBox(width: 180, child: _cartaoEstrutura(e)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _chip(String id, String rotulo) {
    final selecionado = _filtro == id;
    return ChoiceChip(
      label: Text(rotulo),
      selected: selecionado,
      showCheckmark: false,
      selectedColor: Cores.teal,
      backgroundColor: Colors.white,
      side: BorderSide(color: selecionado ? Cores.teal : Cores.borda),
      labelStyle: TextStyle(
        color: selecionado ? Colors.white : Cores.texto,
        fontWeight: FontWeight.bold,
      ),
      onSelected: (_) => setState(() => _filtro = id),
    );
  }

  Widget _cartaoSistema(Sistema sistema, String texto, VoidCallback? aoTocar) {
    final quantidade = _estruturas
        .where((e) => e.sistemaId == sistema.id)
        .length;
    return Cartao(
      onTap: aoTocar,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              sistema.imagem,
              width: 120,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sistema ${sistema.nome.toLowerCase()}',
                  style: Estilos.negrito.copyWith(fontSize: 17),
                ),
                const SizedBox(height: 4),
                Text(texto, style: Estilos.subtitulo),
                const SizedBox(height: 8),
                Selo('$quantidade estruturas'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartaoEstrutura(Estrutura estrutura) {
    return Cartao(
      padding: const EdgeInsets.all(6),
      onTap: () => Navigator.of(context).push(
        rota(
          DetalhesPage(
            estrutura: estrutura,
            sistema: _sistemaDe(estrutura.sistemaId),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 4 / 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(estrutura.imagemCartao, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(6),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(estrutura.nome, style: Estilos.negrito),
                      Text(
                        estrutura.localizacao,
                        style: Estilos.subtitulo.copyWith(fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const CircleAvatar(
                  radius: 12,
                  backgroundColor: Cores.teal,
                  child: Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
