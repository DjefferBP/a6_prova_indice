class Questao {
  final int id;
  final String pergunta;
  final List<String> alternativas;
  final int correta;
  final String explicacao;
  final String imagem;

  Questao({
    required this.id,
    required this.pergunta,
    required this.alternativas,
    required this.correta,
    required this.explicacao,
    required this.imagem,
  });

  factory Questao.fromJson(Map<String, dynamic> json) => Questao(
        id: json['id'],
        pergunta: json['pergunta'],
        alternativas: List<String>.from(json['alternativas']),
        correta: json['correta'],
        explicacao: json['explicacao'],
        imagem: json['imagem'],
      );
}
