import 'package:material_ui/material_ui.dart';

import '../services/banco_dados.dart';
import '../services/sessao.dart';
import '../theme/cores.dart';
import '../widgets/icone.dart';
import '../widgets/navegacao.dart';
import 'cadastro_page.dart';
import 'inicio_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _senha = TextEditingController();
  bool _ocultar = true;
  String? _erro;

  @override
  void dispose() {
    _email.dispose();
    _senha.dispose();
    super.dispose();
  }

  Future<void> _entrar() async {
    setState(() => _erro = null);
    if (!_formKey.currentState!.validate()) return;
    final usuario = await BancoDados.login(_email.text, _senha.text);
    if (!mounted) return;
    if (usuario == null) {
      setState(() => _erro = 'E-mail ou senha inválidos');
      return;
    }
    Sessao.usuario = usuario;
    irPara(context, const InicioPage());
  }

  Future<void> _criarConta() async {
    final mensagem = await Navigator.of(context).push<String>(
      rota(const CadastroPage()),
    );
    if (mensagem != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensagem), backgroundColor: Cores.teal),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Expanded(
            flex: 2,
            child: Image.asset(
              'assets/fundos/musculos_perfil_vertical.png',
              fit: BoxFit.cover,
              height: double.infinity,
            ),
          ),
          Expanded(
            flex: 3,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Image.asset(
                            'assets/logo/logo_horizontal_fundo_claro.png',
                            height: 48,
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text('Acesse sua conta', style: Estilos.titulo),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: _email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            labelText: 'E-mail',
                            prefixIcon: Padding(
                              padding: EdgeInsets.all(12),
                              child: Icone('email', cor: Cores.textoSecundario),
                            ),
                          ),
                          validator: (v) => (v ?? '').trim().isEmpty
                              ? 'Informe o e-mail.'
                              : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _senha,
                          obscureText: _ocultar,
                          decoration: InputDecoration(
                            labelText: 'Senha',
                            prefixIcon: const Padding(
                              padding: EdgeInsets.all(12),
                              child: Icone('senha', cor: Cores.textoSecundario),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () =>
                                  setState(() => _ocultar = !_ocultar),
                              icon: Icone(
                                _ocultar ? 'olho' : 'olho_fechado',
                                cor: Cores.textoSecundario,
                              ),
                            ),
                          ),
                          validator: (v) =>
                              (v ?? '').isEmpty ? 'Informe a senha.' : null,
                        ),
                        if (_erro != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            _erro!,
                            style: const TextStyle(
                              color: Cores.coral,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: _entrar,
                            child: const Text('Entrar'),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Center(
                          child: Text('Ainda não tem conta?', style: Estilos.subtitulo),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: OutlinedButton(
                            onPressed: _criarConta,
                            child: const Text('Criar conta'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
