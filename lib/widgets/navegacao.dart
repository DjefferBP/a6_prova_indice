import 'package:material_ui/material_ui.dart';

Route<T> rota<T>(Widget pagina) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 300),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (_, _, _) => pagina,
    transitionsBuilder: (_, animacao, _, child) =>
        FadeTransition(opacity: animacao, child: child),
  );
}

void irPara(BuildContext context, Widget pagina) {
  Navigator.of(context).pushAndRemoveUntil(rota(pagina), (_) => false);
}
