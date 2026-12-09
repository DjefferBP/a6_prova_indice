class Usuario {
  final int id;
  final String nome;
  final String email;

  Usuario({required this.id, required this.nome, required this.email});

  factory Usuario.fromMap(Map<String, Object?> map) => Usuario(
        id: map['id'] as int,
        nome: map['nome'] as String,
        email: map['email'] as String,
      );
}
