import 'pessoa.dart';

class Aluno extends Pessoa {
  final String matricula;
  final String serie;

  Aluno({
    required super.nome,
    required super.cpf,
    super.telefone,
    required this.matricula,
    required this.serie,
  });

  Map<String, dynamic> toJson() => {
        'nome': nome,
        'cpf': cpf,
        'telefone': telefone,
        'matricula': matricula,
        'serie': serie,
      };

  factory Aluno.fromJson(Map<String, dynamic> json) => Aluno(
        nome: json['nome'],
        cpf: json['cpf'],
        telefone: json['telefone'],
        matricula: json['matricula'],
        serie: json['serie'],
      );

  @override
  String toString() =>
      'Aluno: $nome | Matrícula: $matricula | Série: $serie';
}
