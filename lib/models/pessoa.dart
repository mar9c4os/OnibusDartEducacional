abstract class Pessoa {
  final String nome;
  final String cpf;
  String? telefone; // atributo que pode ser nulo (?)

  Pessoa({
    required this.nome,
    required this.cpf,
    this.telefone,
  });

  // Atributo privado com getter
  String _documento = '';

  String get documento => _documento;

  set documento(String valor) {
    if (valor.isEmpty) {
      throw ArgumentError('Documento não pode ser vazio');
    }
    _documento = valor;
  }

  // Método com regra de negócio
  bool documentoValido() {
    return _documento.length >= 11;
  }
}
