class Sistema {
  final String id;
  final String nome;
  final String resumo;
  final String explicacao;
  final String imagem;

  Sistema({
    required this.id,
    required this.nome,
    required this.resumo,
    required this.explicacao,
    required this.imagem,
  });

  factory Sistema.fromJson(Map<String, dynamic> json) => Sistema(
        id: json['id'],
        nome: json['nome'],
        resumo: json['resumo'],
        explicacao: json['explicacao'],
        imagem: json['imagem'],
      );
}
