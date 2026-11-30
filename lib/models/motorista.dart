import 'pessoa.dart';

class Motorista extends Pessoa {
  final String cnh;
  final String validadeCnh;

  Motorista({
    required super.nome,
    required super.cpf,
    super.telefone,
    required this.cnh,
    required this.validadeCnh,
  });

  // Regra de negócio: CNH válida se tiver 11 dígitos
  bool cnhValida() => cnh.length == 11;

  @override
  String toString() {
    return 'Motorista: $nome | CNH: $cnh | Validade: $validadeCnh';
  }
}
