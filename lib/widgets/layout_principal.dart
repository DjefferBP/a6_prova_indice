import 'package:c2_djeffer/pages/aprender_page.dart';
import 'package:c2_djeffer/pages/inicio_page.dart';
import 'package:c2_djeffer/pages/login_page.dart';
import 'package:c2_djeffer/pages/perfil_page.dart';
import 'package:c2_djeffer/pages/quiz_page.dart';
import 'package:c2_djeffer/services/sessao.dart';
import 'package:c2_djeffer/theme/cores.dart';
import 'package:c2_djeffer/widgets/icone.dart';
import 'package:c2_djeffer/widgets/navegacao.dart';
import 'package:material_ui/material_ui.dart';

class LayoutPrincipal extends StatelessWidget {
  final int ativo;
  final Widget child;
  final Future<bool> Function()? antesDeNavegar;
  const new({
    super.key,
    required this.ativo,
    required this.child,
    this.antesDeNavegar,
  });

  static const _icones = ['inicio', 'aprender', 'quiz', 'perfil'];
  static const _rotulos = ['Início', 'Aprender', 'Quiz', 'Perfil'];

  Widget _pagina(int indice) {
    switch (indice) {
      case 1:
        return const AprenderPage();
      case 2:
        return const QuizPage();
      case 3:
        return const PerfilPage();
      default:
        return const InicioPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (Sessao.usuario == null) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => irPara(context, const LoginPage()),
      );
      return Scaffold(backgroundColor: Cores.fundo);
    }

    return Scaffold(
      backgroundColor: Cores.fundo,
      body: Row(
        children: [
          Container(
            width: 190,
            color: Cores.petroleo,
            child: SafeArea(
              child: SafeArea(
                right: false,
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 12,
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4, 0, 4, 28),
                      child: Image.asset(
                        'assets/logo/logo_horizontal_fundo_escuro.png',
                        height: 36,
                        alignment: Alignment.centerLeft,
                      ),
                    ),
                    for (var i = 0; i < 4; i++) _item(context, i),
                  ],
                ),
              ),
            ),
          ),
          Expanded(child: SafeArea(left: false, child: child)),
        ],
      ),
    );
  }

  Widget _item(BuildContext context, int indice) {
    final selecionado = indice == ativo;

    return Padding(
      padding: EdgeInsets.only(bottom: 6),
      child: Material(
        color: selecionado ? Cores.petroleoEscuro : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () async {
            if (antesDeNavegar != null && !await antesDeNavegar!()) return;
            if (!context.mounted) return;
            irPara(context, _pagina(indice));
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 3,
                  height: 20,
                  color: selecionado ? Cores.teal : Colors.transparent,
                ),
                const SizedBox(width: 12),
                Icone(_icones[indice], tamanho: 18),
                const SizedBox(width: 12),
                Text(
                  _rotulos[indice],
                  style: TextStyle(
                    color: selecionado ? Colors.white : Colors.white70,
                    fontWeight: selecionado
                        ? FontWeight.bold
                        : FontWeight.normal,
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
