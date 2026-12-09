class Tentativa {
  final int id;
  final int usuarioId;
  final int pontuacao;
  final int acertos;
  final int duracaoSegundos;
  final DateTime concluidoEm;

  Tentativa({
    required this.id,
    required this.usuarioId,
    required this.pontuacao,
    required this.acertos,
    required this.duracaoSegundos,
    required this.concluidoEm,
  });

  factory Tentativa.fromJson(Map<String, dynamic> json) => Tentativa(
        id: json['id'],
        usuarioId: json['usuario_id'],
        pontuacao: json['pontuacao'],
        acertos: json['acertos'],
        duracaoSegundos: json['duracao_segundos'],
        concluidoEm: DateTime.parse(json['concluido_em']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'usuario_id': usuarioId,
        'pontuacao': pontuacao,
        'acertos': acertos,
        'duracao_segundos': duracaoSegundos,
        'concluido_em': concluidoEm.toIso8601String(),
      };
}
