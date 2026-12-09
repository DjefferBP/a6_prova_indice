import 'package:material_ui/material_ui.dart';

import '../services/banco_dados.dart';
import '../theme/cores.dart';
import '../widgets/icone.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final _formKey = GlobalKey<FormState>();
  final _nome = TextEditingController();
  final _email = TextEditingController();
  final _senha = TextEditingController();
  final _confirmar = TextEditingController();
  bool _ocultarSenha = true;
  bool _ocultarConfirmar = true;
  bool _salvando = false;
  String? _erroEmail;

  @override
  void dispose() {
    _nome.dispose();
    _email.dispose();
    _senha.dispose();
    _confirmar.dispose();
    super.dispose();
  }

  Future<void> _cadastrar() async {
    if (_salvando) return;
    setState(() => _erroEmail = null);
    if (!_formKey.currentState!.validate()) return;
    setState(() => _salvando = true);
    if (await BancoDados.emailExiste(_email.text)) {
      setState(() {
        _erroEmail = 'E-mail já cadastrado.';
        _salvando = false;
      });
      _formKey.currentState!.validate();
      return;
    }
    await BancoDados.cadastrar(_nome.text, _email.text, _senha.text);
    if (!mounted) return;
    Navigator.of(context).pop('Conta criada com sucesso. Faça login.');
  }

  InputDecoration _decoracao(String rotulo, String icone, {Widget? sufixo}) {
    return InputDecoration(
      labelText: rotulo,
      prefixIcon: Padding(
        padding: const EdgeInsets.all(12),
        child: Icone(icone, cor: Cores.textoSecundario),
      ),
      suffixIcon: sufixo,
    );
  }

  Widget _botaoOlho(bool oculto, VoidCallback aoTocar) {
    return IconButton(
      onPressed: aoTocar,
      icon: Icone(oculto ? 'olho' : 'olho_fechado', cor: Cores.textoSecundario),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Expanded(
            flex: 2,
            child: Image.asset(
              'assets/fundos/dna_vertical.png',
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
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Image.asset(
                            'assets/logo/logo_horizontal_fundo_claro.png',
                            height: 44,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text('Criar conta', style: Estilos.titulo),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _nome,
                          decoration: _decoracao('Nome completo', 'perfil'),
                          validator: (v) => (v ?? '').trim().length < 3
                              ? 'O nome deve ter pelo menos 3 caracteres.'
                              : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: _decoracao('E-mail', 'email'),
                          onChanged: (_) => _erroEmail = null,
                          validator: (v) {
                            if (_erroEmail != null) return _erroEmail;
                            final email = (v ?? '').trim();
                            if (email.isEmpty) return 'Informe o e-mail.';
                            if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                .hasMatch(email)) {
                              return 'Informe um e-mail válido.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _senha,
                          obscureText: _ocultarSenha,
                          decoration: _decoracao(
                            'Senha',
                            'senha',
                            sufixo: _botaoOlho(
                              _ocultarSenha,
                              () => setState(() => _ocultarSenha = !_ocultarSenha),
                            ),
                          ),
                          validator: (v) => (v ?? '').length < 8
                              ? 'A senha deve ter pelo menos 8 caracteres.'
                              : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _confirmar,
                          obscureText: _ocultarConfirmar,
                          decoration: _decoracao(
                            'Confirmar senha',
                            'senha',
                            sufixo: _botaoOlho(
                              _ocultarConfirmar,
                              () => setState(
                                () => _ocultarConfirmar = !_ocultarConfirmar,
                              ),
                            ),
                          ),
                          validator: (v) => v != _senha.text || (v ?? '').isEmpty
                              ? 'As senhas não conferem.'
                              : null,
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: _salvando ? null : _cadastrar,
                            child: const Text('Cadastrar'),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text(
                              'Já tenho conta',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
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
