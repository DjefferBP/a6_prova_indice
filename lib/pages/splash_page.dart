import 'dart:async';

import 'package:c2_djeffer/pages/login_page.dart';
import 'package:c2_djeffer/theme/cores.dart';
import 'package:c2_djeffer/widgets/navegacao.dart';
import 'package:material_ui/material_ui.dart';

class SplashPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late final AnimationController _entrada;
  late final AnimationController _progresso;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _entrada = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    )..forward();

    _progresso = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward();

    _timer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(rota(const LoginPage()));
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _entrada.dispose();
    _progresso.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Cores.petroleoEscuro,
      body: FadeTransition(
        opacity: _entrada,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.8, end: 1.0).animate(_entrada),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 56),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        'assets/logo/logo_horizontal_fundo_escuro.png',
                        height: 80,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Explore o corpo humano',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: 260,
                        child: AnimatedBuilder(
                          animation: _progresso,
                          builder: (_, _) => LinearProgressIndicator(
                            value: _progresso.value,
                            minHeight: 6,
                            color: Cores.coral,
                            backgroundColor: Colors.white24,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Carregando...',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Image.asset(
                  'assets/sistemas/respiratorio.png',
                  fit: BoxFit.cover,
                  height: double.infinity,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
