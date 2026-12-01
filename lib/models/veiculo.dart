import 'motorista.dart';

class Veiculo {
  final String placa;
  final String modelo;
  final int capacidade;
  Motorista? motoristaResponsavel;

  Veiculo({
    required this.placa,
    required this.modelo,
    required this.capacidade,
  });

  bool estaDisponivel() =>
      motoristaResponsavel != null && capacidade > 0;

  Map<String, dynamic> toJson() => {
        'placa': placa,
        'modelo': modelo,
        'capacidade': capacidade,
      };

  factory Veiculo.fromJson(Map<String, dynamic> json) => Veiculo(
        placa: json['placa'],
        modelo: json['modelo'],
        capacidade: json['capacidade'],
      );

  @override
  String toString() =>
      'Veículo: $placa | Modelo: $modelo | Capacidade: $capacidade | '
      'Motorista: ${motoristaResponsavel?.nome ?? "não atribuído"}';
}
