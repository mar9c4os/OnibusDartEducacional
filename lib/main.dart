import 'package:flutter/material.dart';
import 'models/aluno.dart';
import 'models/motorista.dart';
import 'models/veiculo.dart';
import 'models/rota.dart';

void main() => runApp(const TransporteApp());

class TransporteApp extends StatelessWidget {
  const TransporteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestão de Transporte Escolar',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final List<Rota> rotas;

  @override
  void initState() {
    super.initState();

    // Motoristas
    final m1 = Motorista(
      nome: 'Carlos Silva',
      cpf: '12345678901',
      telefone: '11999990001',
      cnh: '11111111111',
      validadeCnh: '2027-05-10',
    );
    final m2 = Motorista(
      nome: 'Ana Souza',
      cpf: '98765432100',
      cnh: '22222222222',
      validadeCnh: '2026-11-20',
    );
    final m3 = Motorista(
      nome: 'Joana Prado',
      cpf: '55544433322',
      telefone: '11977770003',
      cnh: '33333333333',
      validadeCnh: '2028-01-15',
    );

    // Veículos
    final v1 = Veiculo(placa: 'ABC1D23', modelo: 'Kombi', capacidade: 3)
      ..motoristaResponsavel = m1;
    final v2 = Veiculo(placa: 'XYZ9K88', modelo: 'Sprinter', capacidade: 4)
      ..motoristaResponsavel = m2;
    final v3 = Veiculo(placa: 'QWE4R56', modelo: 'Van', capacidade: 6)
      ..motoristaResponsavel = m3;
    final v4 = Veiculo(placa: 'JKL7M90', modelo: 'Micro-ônibus', capacidade: 10)
      ..motoristaResponsavel = m1;
    final v5 = Veiculo(placa: 'PQR2S34', modelo: 'Ônibus', capacidade: 20)
      ..motoristaResponsavel = m2;

    // Alunos
    final a1 = Aluno(nome: 'João Pedro', cpf: '11122233344', telefone: '11988880001', matricula: 'A001', serie: '7º ano');
    final a2 = Aluno(nome: 'Maria Clara', cpf: '22233344455', matricula: 'A002', serie: '8º ano');
    final a3 = Aluno(nome: 'Lucas Lima', cpf: '33344455566', telefone: '11988880003', matricula: 'A003', serie: '9º ano');
    final a4 = Aluno(nome: 'Beatriz Rocha', cpf: '44455566677', matricula: 'A004', serie: '6º ano');
    final a5 = Aluno(nome: 'Rafael Alves', cpf: '55566677788', telefone: '11988880005', matricula: 'A005', serie: '7º ano');

    // 5 Rotas
    final r1 = Rota(codigo: 1, nome: 'Centro → Escola', origem: 'Centro', destino: 'Escola Municipal', veiculo: v1);
    final r2 = Rota(codigo: 2, nome: 'Bairro Norte → Escola', origem: 'Bairro Norte', destino: 'Escola Municipal', veiculo: v2);
    final r3 = Rota(codigo: 3, nome: 'Vila Sul → Escola', origem: 'Vila Sul', destino: 'Escola Municipal', veiculo: v3);
    final r4 = Rota(codigo: 4, nome: 'Jardim Leste → Escola', origem: 'Jardim Leste', destino: 'Escola Municipal', veiculo: v4);
    final r5 = Rota(codigo: 5, nome: 'Parque Oeste → Escola', origem: 'Parque Oeste', destino: 'Escola Municipal', veiculo: v5);

    // Vinculando alunos (respeitando capacidade)
    r1.adicionarAluno(a1);
    r1.adicionarAluno(a2);
    r1.adicionarAluno(a3);

    r2.adicionarAluno(a4);
    r2.adicionarAluno(a5);

    r3.adicionarAluno(a1);
    r3.adicionarAluno(a2);

    r4.adicionarAluno(a3);
    r4.adicionarAluno(a4);
    r4.adicionarAluno(a5);

    r5.adicionarAluno(a1);
    r5.adicionarAluno(a2);
    r5.adicionarAluno(a3);
    r5.adicionarAluno(a4);
    r5.adicionarAluno(a5);

    rotas = [r1, r2, r3, r4, r5];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestão de Transporte Escolar'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: rotas.length,
        itemBuilder: (context, index) {
          final rota = rotas[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(child: Text('${rota.codigo}')),
              title: Text(rota.nome),
              subtitle: Text(
                '${rota.origem} → ${rota.destino}\n'
                'Veículo: ${rota.veiculo.placa} | '
                'Alunos: ${rota.alunos.length}/${rota.veiculo.capacidade}',
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
