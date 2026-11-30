import 'aluno.dart';
import 'veiculo.dart';

class Rota {
  final int codigo;
  final String nome;
  final String origem;
  final String destino;
  final Veiculo veiculo;
  final List<Aluno> alunos = [];

  Rota({
    required this.codigo,
    required this.nome,
    required this.origem,
    required this.destino,
    required this.veiculo,
  });

  // Regra de negócio: adicionar aluno respeitando a capacidade do veículo
  bool adicionarAluno(Aluno aluno) {
    if (alunos.length >= veiculo.capacidade) {
      return false; // lotado
    }
    if (alunos.contains(aluno)) {
      return false; // já está na rota
    }
    alunos.add(aluno);
    return true;
  }

  @override
  String toString() {
    return 'Rota $codigo: $nome ($origem → $destino) | '
        'Veículo: ${veiculo.placa} | Alunos: ${alunos.length}/${veiculo.capacidade}';
  }
}
