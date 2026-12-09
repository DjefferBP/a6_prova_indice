import 'package:material_ui/material_ui.dart';

import '../models/sistema.dart';
import '../services/dados_locais.dart';
import '../services/sessao.dart';
import '../services/tentativas_service.dart';
import '../theme/cores.dart';
import '../widgets/cartao.dart';
import '../widgets/icone.dart';
import '../widgets/layout_principal.dart';
import '../widgets/navegacao.dart';
import 'aprender_page.dart';
import 'quiz_page.dart';

class InicioPage extends StatefulWidget {
  const InicioPage({super.key});

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  List<Sistema> _sistemas = [];
  int? _melhor;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final usuario = Sessao.usuario;
    if (usuario == null) return;
    final sistemas = await DadosLocais.sistemas();
    final melhor = await TentativasService.melhorPontuacao(usuario.id);
    if (!mounted) return;
    setState(() {
      _sistemas = sistemas;
      _melhor = melhor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutPrincipal(
      ativo: 0,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Olá, ${Sessao.usuario?.nome ?? ''}!', style: Estilos.titulo),
          const SizedBox(height: 4),
          const Text(
            'Escolha um sistema para estudar ou teste seus conhecimentos.',
            style: Estilos.subtitulo,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              for (final sistema in _sistemas)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Cartao(
                      padding: const EdgeInsets.all(8),
                      onTap: () => irPara(
                        context,
                        AprenderPage(filtroInicial: sistema.id),
                      ),
                      child: Column(
                        children: [
                          AspectRatio(
                            aspectRatio: 1,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(
                                sistema.imagem,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(sistema.nome, style: Estilos.negrito),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              children: [
                Expanded(
                  child: _atalho(
                    'Aprender',
                    'aprender',
                    Cores.petroleo,
                    () => irPara(context, const AprenderPage()),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _atalho(
                    'Quiz',
                    'quiz',
                    Cores.coral,
                    () => irPara(context, const QuizPage()),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    child: Cartao(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icone('ranking', cor: Cores.teal),
                          const SizedBox(height: 6),
                          const Text(
                            'Melhor resultado',
                            style: Estilos.subtitulo,
                          ),
                          Text(
                            _melhor == null ? 'Sem tentativas' : '$_melhor/80',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Cores.petroleo,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _atalho(String titulo, String icone, Color cor, VoidCallback aoTocar) {
    return SizedBox(
      height: 100,
      child: Material(
        color: cor,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: aoTocar,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icone(icone, tamanho: 24),
                const SizedBox(height: 10),
                Text(
                  titulo,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
