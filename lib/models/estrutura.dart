class Estrutura {
  final String id;
  final String nome;
  final String sistemaId;
  final String localizacao;
  final String descricao;
  final String funcao;
  final String imagem;
  final String imagemCartao;

  Estrutura({
    required this.id,
    required this.nome,
    required this.sistemaId,
    required this.localizacao,
    required this.descricao,
    required this.funcao,
    required this.imagem,
    required this.imagemCartao,
  });

  factory Estrutura.fromJson(Map<String, dynamic> json) => Estrutura(
    id: json['id'],
    nome: json['nome'],
    sistemaId: json['sistemaId'],
    localizacao: json['localizacao'],
    descricao: json['descricao'],
    funcao: json['funcao'],
    imagem: json['imagem'],
    imagemCartao: json['imagemCartao'],
  );
}
