import 'pessoa.dart';

class Motorista extends Pessoa {
  final String cnh;
  final String validadeCnh;

  Motorista({
    required super.nome,
    required super.cpf,
    required super.telefone,
    required this.cnh,
    required this.validadeCnh,
  });

  bool cnhValida() => cnh.length == 11;

  Map<String, dynamic> toJson() => {
        'nome': nome,
        'cpf': cpf,
        'telefone': telefone,
        'cnh': cnh,
        'validadeCnh': validadeCnh,
      };

  factory Motorista.fromJson(Map<String, dynamic> json) => Motorista(
        nome: json['nome'],
        cpf: json['cpf'],
        telefone: json['telefone'],
        cnh: json['cnh'],
        validadeCnh: json['validadeCnh'],
      );

  @override
  String toString() =>
      'Motorista: $nome | CNH: $cnh | Validade: $validadeCnh';
}
