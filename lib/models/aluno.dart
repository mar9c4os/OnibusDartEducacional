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

  @override
  String toString() {
    return 'Aluno: $nome | Matrícula: $matricula | Série: $serie';
  }
}
