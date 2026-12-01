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

  bool adicionarAluno(Aluno aluno) {
    if (alunos.length >= veiculo.capacidade) return false;
    if (alunos.contains(aluno)) return false;
    alunos.add(aluno);
    return true;
  }

  Map<String, dynamic> toJson() => {
        'codigo': codigo,
        'nome': nome,
        'origem': origem,
        'destino': destino,
        'veiculo': veiculo.toJson(),
        'alunos': alunos.map((a) => a.toJson()).toList(),
      };

  factory Rota.fromJson(Map<String, dynamic> json) {
    final rota = Rota(
      codigo: json['codigo'],
      nome: json['nome'],
      origem: json['origem'],
      destino: json['destino'],
      veiculo: Veiculo.fromJson(json['veiculo']),
    );
    for (final a in (json['alunos'] as List)) {
      rota.alunos.add(Aluno.fromJson(a));
    }
    return rota;
  }

  @override
  String toString() =>
      'Rota $codigo: $nome ($origem → $destino) | Veículo: ${veiculo.placa} | Alunos: ${alunos.length}/${veiculo.capacidade}';
}
