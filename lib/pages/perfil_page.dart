import 'package:material_ui/material_ui.dart';

import '../models/tentativa.dart';
import '../services/sessao.dart';
import '../services/tentativas_service.dart';
import '../theme/cores.dart';
import '../widgets/cartao.dart';
import '../widgets/icone.dart';
import '../widgets/layout_principal.dart';
import '../widgets/navegacao.dart';
import 'login_page.dart';

class PerfilPage extends StatefulWidget {
  const PerfilPage({super.key});

  @override
  State<PerfilPage> createState() => _PerfilPageState();
}

class _PerfilPageState extends State<PerfilPage> {
  List<Tentativa> _tentativas = [];
  int? _melhor;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final usuario = Sessao.usuario;
    if (usuario == null) return;
    final tentativas = await TentativasService.doUsuario(usuario.id);
    final melhor = await TentativasService.melhorPontuacao(usuario.id);
    if (!mounted) return;
    setState(() {
      _tentativas = tentativas;
      _melhor = melhor;
    });
  }

  void _sair() {
    Sessao.usuario = null;
    irPara(context, const LoginPage());
  }

  String _data(DateTime d) {
    String dois(int n) => n.toString().padLeft(2, '0');
    return '${dois(d.day)}/${dois(d.month)}/${d.year} ${dois(d.hour)}:${dois(d.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    final usuario = Sessao.usuario;
    return LayoutPrincipal(
      ativo: 3,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Meu perfil', style: Estilos.titulo),
          const SizedBox(height: 16),
          Cartao(
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: Cores.tealClaro,
                  child: Icone('perfil', cor: Cores.petroleo, tamanho: 26),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(usuario?.nome ?? '', style: Estilos.negrito.copyWith(fontSize: 20)),
                      Text(usuario?.email ?? '', style: Estilos.subtitulo),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Cores.borda),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icone('ranking', cor: Cores.teal),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Melhor pontuação', style: Estilos.subtitulo.copyWith(fontSize: 11)),
                          Text(
                            _melhor == null ? '-' : '$_melhor/80',
                            style: Estilos.negrito.copyWith(color: Cores.petroleo),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Histórico de tentativas', style: Estilos.negrito),
          const SizedBox(height: 12),
          Cartao(
            child: _tentativas.isEmpty
                ? const Text('Nenhuma tentativa realizada.', style: Estilos.subtitulo)
                : Column(
                    children: [
                      _linha('Data', 'Pontuação', 'Duração', cabecalho: true),
                      for (final t in _tentativas) ...[
                        const Divider(color: Cores.borda),
                        _linha(_data(t.concluidoEm), '${t.pontuacao}/80', '${t.duracaoSegundos} s'),
                      ],
                    ],
                  ),
          ),
          const SizedBox(height: 24),
          Center(
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: Cores.coral,
                side: const BorderSide(color: Cores.coral),
              ),
              onPressed: _sair,
              icon: const Icone('sair', cor: Cores.coral, tamanho: 16),
              label: const Text('Sair da conta'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _linha(String a, String b, String c, {bool cabecalho = false}) {
    final estilo = cabecalho
        ? Estilos.negrito.copyWith(fontSize: 12)
        : const TextStyle(fontSize: 14);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(a, style: estilo)),
          Expanded(child: Text(b, style: estilo)),
          Expanded(child: Text(c, style: estilo)),
        ],
      ),
    );
  }
}
