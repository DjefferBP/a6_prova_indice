import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/questao.dart';
import '../models/tentativa.dart';
import '../services/dados_locais.dart';
import '../services/sessao.dart';
import '../services/tentativas_service.dart';
import '../theme/cores.dart';
import '../widgets/cartao.dart';
import '../widgets/icone.dart';
import '../widgets/layout_principal.dart';
import '../widgets/navegacao.dart';
import 'inicio_page.dart';
import 'resultado_page.dart';

class QuizPage extends StatefulWidget {
  final bool iniciarDireto;

  const QuizPage({super.key, this.iniciarDireto = false});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  static const _letras = ['A', 'B', 'C', 'D'];

  List<Questao> _questoes = [];
  bool _iniciado = false;
  int _indice = 0;
  int? _selecionada;
  bool _confirmada = false;
  int _acertos = 0;
  int _segundos = 0;
  bool _salvando = false;
  final _cronometro = Stopwatch();
  Timer? _timer;

  bool get _emAndamento => _iniciado && !_salvando;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _carregar() async {
    final questoes = await DadosLocais.questoes();
    if (!mounted) return;
    setState(() => _questoes = questoes);
    if (widget.iniciarDireto) _iniciar();
  }

  void _iniciar() {
    setState(() {
      _iniciado = true;
      _indice = 0;
      _selecionada = null;
      _confirmada = false;
      _acertos = 0;
      _segundos = 0;
    });
    _cronometro
      ..reset()
      ..start();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _segundos = _cronometro.elapsed.inSeconds);
    });
  }

  void _responder() {
    setState(() {
      _confirmada = true;
      if (_selecionada == _questoes[_indice].correta) _acertos++;
      if (_indice == _questoes.length - 1) {
        _cronometro.stop();
        _timer?.cancel();
        _segundos = _cronometro.elapsed.inSeconds;
      }
    });
  }

  void _proxima() {
    setState(() {
      _indice++;
      _selecionada = null;
      _confirmada = false;
    });
  }

  Future<void> _finalizar() async {
    if (_salvando) return;
    setState(() => _salvando = true);
    final agora = DateTime.now();
    final tentativa = Tentativa(
      id: agora.millisecondsSinceEpoch,
      usuarioId: Sessao.usuario!.id,
      pontuacao: _acertos * 10,
      acertos: _acertos,
      duracaoSegundos: _segundos,
      concluidoEm: agora,
    );
    await TentativasService.salvar(tentativa);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      rota(ResultadoPage(tentativa: tentativa, total: _questoes.length)),
    );
  }

  Future<bool> _confirmarSaida() async {
    if (!_emAndamento) return true;
    final sair = await showDialog<bool>(
      context: context,
      builder: (contexto) => AlertDialog(
        title: const Text('Sair do quiz?'),
        content: const Text('A tentativa atual será descartada.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(contexto).pop(false),
            child: const Text('Cancelar'),
          ),
          SizedBox(
            height: 40,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Cores.coral,
                foregroundColor: Cores.fundo,
                textStyle: TextStyle(fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () => Navigator.of(contexto).pop(true),
              child: const Text('Sair'),
            ),
          ),
        ],
      ),
    );
    if (sair == true) {
      _timer?.cancel();
      _cronometro.stop();
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_emAndamento,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _confirmarSaida() && context.mounted) {
          irPara(context, const InicioPage());
        }
      },
      child: LayoutPrincipal(
        ativo: 2,
        antesDeNavegar: _confirmarSaida,
        child: _iniciado ? _questao() : _introducao(),
      ),
    );
  }

  Widget _introducao() {
    const instrucoes = [
      'São 8 questões com quatro alternativas e uma correta.',
      'Selecione uma alternativa e toque em Responder.',
      'Cada acerto vale 10 pontos; erro vale zero.',
      'Não há limite de tempo; o cronômetro mede a duração.',
      'Sair antes de concluir descarta a tentativa.',
    ];
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text('Quiz de anatomia', style: Estilos.titulo),
        const SizedBox(height: 16),
        Cartao(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Teste seus conhecimentos sobre os sistemas e as estruturas do corpo humano.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text('Instruções', style: Estilos.negrito),
              const SizedBox(height: 8),
              for (final texto in instrucoes)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      const Icone('confirmar', cor: Cores.teal, tamanho: 16),
                      const SizedBox(width: 8),
                      Expanded(child: Text(texto)),
                    ],
                  ),
                ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _questoes.isEmpty ? null : _iniciar,
                child: const Text('Iniciar quiz'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _questao() {
    final questao = _questoes[_indice];
    final ultima = _indice == _questoes.length - 1;
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Row(
          children: [
            const Expanded(
              child: Text('Quiz de anatomia', style: Estilos.titulo),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: Cores.tealClaro,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icone('relogio', cor: Cores.petroleo, tamanho: 16),
                  const SizedBox(width: 6),
                  Text(
                    '$_segundos s',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Cores.petroleo,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Pergunta ${_indice + 1} de ${_questoes.length}',
          style: Estilos.subtitulo,
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: (_indice + 1) / _questoes.length,
          minHeight: 6,
          color: Cores.textoSecundario,
          backgroundColor: Cores.borda,
          borderRadius: BorderRadius.circular(4),
        ),
        const SizedBox(height: 16),
        Cartao(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 200,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        questao.imagem,
                        width: 200,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Selecione uma alternativa e toque em Responder.',
                      style: Estilos.subtitulo,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      questao.pergunta,
                      style: Estilos.negrito.copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: 12),
                    for (var i = 0; i < questao.alternativas.length; i++)
                      _alternativa(questao, i),
                    if (_confirmada) _feedback(questao),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: _confirmada
                          ? FilledButton(
                              onPressed: _salvando
                                  ? null
                                  : (ultima ? _finalizar : _proxima),
                              child: Text(ultima ? 'Finalizar' : 'Próxima'),
                            )
                          : FilledButton(
                              onPressed: _selecionada == null
                                  ? null
                                  : _responder,
                              child: const Text('Responder'),
                            ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _alternativa(Questao questao, int indice) {
    final selecionada = _selecionada == indice;
    Color fundo = Colors.white;
    Color borda = Cores.borda;
    if (_confirmada && indice == questao.correta) {
      fundo = Cores.tealClaro;
      borda = Cores.teal;
    } else if (_confirmada && selecionada) {
      fundo = Cores.coralClaro;
      borda = Cores.coral;
    } else if (selecionada) {
      fundo = Cores.tealClaro;
      borda = Cores.teal;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: fundo,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: borda),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: _confirmada
              ? null
              : () => setState(() => _selecionada = indice),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Icon(
                  selecionada
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  size: 20,
                  color: selecionada ? Cores.teal : Cores.textoSecundario,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${_letras[indice]}) ${questao.alternativas[indice]}',
                    style: TextStyle(
                      fontWeight: selecionada
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _feedback(Questao questao) {
    final acertou = _selecionada == questao.correta;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: acertou ? Cores.tealClaro : Cores.coralClaro,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            acertou
                ? 'Resposta correta!'
                : 'Resposta incorreta. Correta: ${_letras[questao.correta]}) ${questao.alternativas[questao.correta]}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: acertou ? Cores.petroleo : Cores.coral,
            ),
          ),
          const SizedBox(height: 4),
          Text(questao.explicacao),
        ],
      ),
    );
  }
}
