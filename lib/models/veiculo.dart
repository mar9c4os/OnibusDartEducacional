import 'motorista.dart';

class Veiculo {
  final String placa;
  final String modelo;
  final int capacidade;
  Motorista? motoristaResponsavel; // pode ser nulo

  Veiculo({
    required this.placa,
    required this.modelo,
    required this.capacidade,
  });

  // Regra de negócio: veículo disponível se tiver motorista e capacidade > 0
  bool estaDisponivel() => motoristaResponsavel != null && capacidade > 0;

  @override
  String toString() {
    return 'Veículo: $placa | Modelo: $modelo | Capacidade: $capacidade | '
        'Motorista: ${motoristaResponsavel?.nome ?? "não atribuído"}';
  }
}
