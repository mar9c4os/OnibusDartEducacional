import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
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
  List<Rota> rotas = [];
  List<Veiculo> veiculos = [];
  List<Motorista> motoristas = [];
  List<Aluno> alunos = [];

  @override
  void initState() {
    super.initState();
    _carregarDados();
  }

  Future<void> _carregarDados() async {
    final prefs = await SharedPreferences.getInstance();
    final r = prefs.getString('rotas_salvas');
    final v = prefs.getString('veiculos_salvos');
    final m = prefs.getString('motoristas_salvos');
    final a = prefs.getString('alunos_salvos');

    setState(() {
      if (r != null) {
        rotas = (jsonDecode(r) as List).map((e) => Rota.fromJson(e)).toList();
      }
      if (v != null) {
        veiculos =
            (jsonDecode(v) as List).map((e) => Veiculo.fromJson(e)).toList();
      }
      if (m != null) {
        motoristas =
            (jsonDecode(m) as List).map((e) => Motorista.fromJson(e)).toList();
      }
      if (a != null) {
        alunos =
            (jsonDecode(a) as List).map((e) => Aluno.fromJson(e)).toList();
      }
    });
  }

  Future<void> _salvarDados() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        'rotas_salvas', jsonEncode(rotas.map((e) => e.toJson()).toList()));
    await prefs.setString('veiculos_salvos',
        jsonEncode(veiculos.map((e) => e.toJson()).toList()));
    await prefs.setString('motoristas_salvos',
        jsonEncode(motoristas.map((e) => e.toJson()).toList()));
    await prefs.setString(
        'alunos_salvos', jsonEncode(alunos.map((e) => e.toJson()).toList()));
  }

  Future<void> _escolherTipo() async {
    final tipo = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('O que deseja cadastrar?'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, 'rota'),
            child: const Text('Rota'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, 'veiculo'),
            child: const Text('Veículo'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, 'motorista'),
            child: const Text('Motorista'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context, 'aluno'),
            child: const Text('Aluno'),
          ),
        ],
      ),
    );

    if (!mounted || tipo == null) return;

    if (tipo == 'rota' && veiculos.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cadastre um veículo antes de criar uma rota.'),
        ),
      );
      return;
    }

    final resultado = await Navigator.push<Object>(
      context,
      MaterialPageRoute(
        builder: (_) => FormularioPage(
          tipo: tipo,
          veiculosDisponiveis: veiculos,
        ),
      ),
    );

    if (resultado == null) return;

    setState(() {
      if (resultado is Rota) rotas.add(resultado);
      if (resultado is Veiculo) veiculos.add(resultado);
      if (resultado is Motorista) motoristas.add(resultado);
      if (resultado is Aluno) alunos.add(resultado);
    });
    _salvarDados();
  }

  Future<void> _editar(String tipo, int index) async {
    final itemAtual = tipo == 'rota'
        ? rotas[index]
        : tipo == 'veiculo'
            ? veiculos[index]
            : tipo == 'motorista'
                ? motoristas[index]
                : alunos[index];

    if (tipo == 'rota' && veiculos.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cadastre um veículo primeiro.')),
      );
      return;
    }

    final resultado = await Navigator.push<Object>(
      context,
      MaterialPageRoute(
        builder: (_) => FormularioPage(
          tipo: tipo,
          veiculosDisponiveis: veiculos,
          itemParaEditar: itemAtual,
        ),
      ),
    );

    if (resultado == null) return;

    setState(() {
      if (resultado is Rota) rotas[index] = resultado;
      if (resultado is Veiculo) veiculos[index] = resultado;
      if (resultado is Motorista) motoristas[index] = resultado;
      if (resultado is Aluno) alunos[index] = resultado;
    });
    _salvarDados();
  }

  Future<void> _confirmarRemocao(String tipo, int index) async {
    final nome = tipo == 'rota'
        ? rotas[index].nome
        : tipo == 'veiculo'
            ? veiculos[index].placa
            : tipo == 'motorista'
                ? motoristas[index].nome
                : alunos[index].nome;

    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar exclusão'),
        content: Text('Remover "$nome"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Remover'),
          ),
        ],
      ),
    );

    if (confirmar == true) {
      setState(() {
        if (tipo == 'rota') rotas.removeAt(index);
        if (tipo == 'veiculo') veiculos.removeAt(index);
        if (tipo == 'motorista') motoristas.removeAt(index);
        if (tipo == 'aluno') alunos.removeAt(index);
      });
      _salvarDados();
    }
  }

  Future<void> _atribuirMotorista(int index) async {
    if (motoristas.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cadastre um motorista primeiro.')),
      );
      return;
    }

    final escolhido = await showDialog<Motorista>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text('Motorista para ${veiculos[index].placa}'),
        children: motoristas
            .map(
              (m) => SimpleDialogOption(
                onPressed: () => Navigator.pop(context, m),
                child: Text('${m.nome} (CNH: ${m.cnh})'),
              ),
            )
            .toList(),
      ),
    );

    if (escolhido != null) {
      setState(() {
        veiculos[index].motoristaResponsavel = escolhido;
      });
      _salvarDados();
    }
  }

  Widget _lista<T>(
    List<T> itens,
    String titulo,
    String tipo,
    String Function(T) linha1,
    String Function(T) linha2, {
    Widget Function(T, int)? extra,
  }) {
    return ExpansionTile(
      title: Text('$titulo (${itens.length})'),
      children: itens.isEmpty
          ? [const ListTile(title: Text('Nenhum cadastro.'))]
          : List.generate(itens.length, (index) {
              final item = itens[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: ListTile(
                  title: Text(linha1(item)),
                  subtitle: Text(linha2(item)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (extra != null) extra(item, index),
                      IconButton(
                        icon: const Icon(Icons.edit),
                        tooltip: 'Editar',
                        onPressed: () => _editar(tipo, index),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        tooltip: 'Remover',
                        onPressed: () => _confirmarRemocao(tipo, index),
                      ),
                    ],
                  ),
                ),
              );
            }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestão de Transporte Escolar'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Colors.blue.shade50,
            child: Text(
              'Rotas: ${rotas.length} | Veículos: ${veiculos.length} | '
              'Motoristas: ${motoristas.length} | Alunos: ${alunos.length}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                _lista<Rota>(
                  rotas,
                  'Rotas',
                  'rota',
                  (r) => r.nome,
                  (r) =>
                      '${r.origem} → ${r.destino} | Veículo: ${r.veiculo.placa}',
                ),
                _lista<Veiculo>(
                  veiculos,
                  'Veículos',
                  'veiculo',
                  (v) => v.placa,
                  (v) =>
                      '${v.modelo} | Capacidade: ${v.capacidade} | Motorista: ${v.motoristaResponsavel?.nome ?? "não atribuído"}',
                  extra: (v, index) => IconButton(
                    icon: const Icon(Icons.person_add),
                    tooltip: 'Atribuir motorista',
                    onPressed: () => _atribuirMotorista(index),
                  ),
                ),
                _lista<Motorista>(
                  motoristas,
                  'Motoristas',
                  'motorista',
                  (m) => m.nome,
                  (m) => 'CNH: ${m.cnh} | Validade: ${m.validadeCnh}',
                ),
                _lista<Aluno>(
                  alunos,
                  'Alunos',
                  'aluno',
                  (a) => a.nome,
                  (a) => 'Matrícula: ${a.matricula} | Série: ${a.serie}',
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _escolherTipo,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class FormularioPage extends StatefulWidget {
  final String tipo;
  final List<Veiculo> veiculosDisponiveis;
  final Object? itemParaEditar;

  const FormularioPage({
    super.key,
    required this.tipo,
    this.veiculosDisponiveis = const [],
    this.itemParaEditar,
  });

  @override
  State<FormularioPage> createState() => _FormularioPageState();
}

class _FormularioPageState extends State<FormularioPage> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> _ctrl = {};
  Veiculo? _veiculoSelecionado;

  TextEditingController c(String key) =>
      _ctrl.putIfAbsent(key, () => TextEditingController());

  @override
  void initState() {
    super.initState();
    _preencherCampos();
  }

  void _preencherCampos() {
    final item = widget.itemParaEditar;
    if (item == null) return;

    if (item is Rota) {
      c('codigo').text = item.codigo.toString();
      c('nome').text = item.nome;
      c('origem').text = item.origem;
      c('destino').text = item.destino;
      _veiculoSelecionado = item.veiculo;
    } else if (item is Veiculo) {
      c('placa').text = item.placa;
      c('modelo').text = item.modelo;
      c('capacidade').text = item.capacidade.toString();
    } else if (item is Motorista) {
      c('nome').text = item.nome;
      c('cpf').text = item.cpf;
      c('telefone').text = item.telefone ?? '';
      c('cnh').text = item.cnh;
      c('validade').text = item.validadeCnh;
    } else if (item is Aluno) {
      c('nome').text = item.nome;
      c('cpf').text = item.cpf;
      c('telefone').text = item.telefone ?? '';
      c('matricula').text = item.matricula;
      c('serie').text = item.serie;
    }
  }

  @override
  void dispose() {
    for (final c in _ctrl.values) {
      c.dispose();
    }
    super.dispose();
  }

  String get _titulo {
    final edicao = widget.itemParaEditar != null;
    switch (widget.tipo) {
      case 'rota':
        return edicao ? 'Editar Rota' : 'Nova Rota';
      case 'veiculo':
        return edicao ? 'Editar Veículo' : 'Novo Veículo';
      case 'motorista':
        return edicao ? 'Editar Motorista' : 'Novo Motorista';
      default:
        return edicao ? 'Editar Aluno' : 'Novo Aluno';
    }
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;

    switch (widget.tipo) {
      case 'rota':
        if (_veiculoSelecionado == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Selecione um veículo.')),
          );
          return;
        }
        Navigator.pop(
          context,
          Rota(
            codigo: int.parse(c('codigo').text),
            nome: c('nome').text,
            origem: c('origem').text,
            destino: c('destino').text,
            veiculo: _veiculoSelecionado!,
          ),
        );
        break;
      case 'veiculo':
        Navigator.pop(
          context,
          Veiculo(
            placa: c('placa').text,
            modelo: c('modelo').text,
            capacidade: int.parse(c('capacidade').text),
          ),
        );
        break;
      case 'motorista':
        Navigator.pop(
          context,
          Motorista(
            nome: c('nome').text,
            cpf: c('cpf').text,
            telefone: c('telefone').text,
            cnh: c('cnh').text,
            validadeCnh: c('validade').text,
          ),
        );
        break;
      case 'aluno':
        Navigator.pop(
          context,
          Aluno(
            nome: c('nome').text,
            cpf: c('cpf').text,
            telefone: c('telefone').text,
            matricula: c('matricula').text,
            serie: c('serie').text,
          ),
        );
        break;
    }
  }

  Widget _campo(String key, String label, String hint,
      {TextInputType? tipo, bool obrigatorio = true}) {
    return TextFormField(
      controller: c(key),
      keyboardType: tipo,
      decoration: InputDecoration(labelText: label, hintText: hint),
      validator: (v) =>
          (obrigatorio && (v == null || v.isEmpty)) ? 'Campo obrigatório' : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final campos = <Widget>[];

    switch (widget.tipo) {
      case 'rota':
        campos.addAll([
          _campo('codigo', 'Código', 'Ex.: 1', tipo: TextInputType.number),
          _campo('nome', 'Nome da rota', 'Ex.: Centro → Escola'),
          _campo('origem', 'Origem', 'Ex.: Centro'),
          _campo('destino', 'Destino', 'Ex.: Escola Municipal'),
          DropdownButtonFormField<Veiculo>(
            value: _veiculoSelecionado,
            decoration: const InputDecoration(
              labelText: 'Veículo',
              hintText: 'Selecione um veículo já cadastrado',
            ),
            items: widget.veiculosDisponiveis
                .map(
                  (v) => DropdownMenuItem(
                    value: v,
                    child:
                        Text('${v.placa} (${v.modelo}, cap. ${v.capacidade})'),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => _veiculoSelecionado = v),
            validator: (v) => v == null ? 'Selecione um veículo' : null,
          ),
        ]);
        break;
      case 'veiculo':
        campos.addAll([
          _campo('placa', 'Placa', 'Ex.: ABC1D23'),
          _campo('modelo', 'Modelo', 'Ex.: Kombi'),
          _campo('capacidade', 'Capacidade', 'Ex.: 20',
              tipo: TextInputType.number),
        ]);
        break;
      case 'motorista':
        campos.addAll([
          _campo('nome', 'Nome', 'Ex.: Carlos Silva'),
          _campo('cpf', 'CPF', 'Ex.: 12345678901'),
          _campo('telefone', 'Telefone', 'Ex.: 11999990001',
              obrigatorio: false),
          _campo('cnh', 'CNH', 'Ex.: 11111111111'),
          _campo('validade', 'Validade da CNH', 'Ex.: 2027-05-10'),
        ]);
        break;
      case 'aluno':
        campos.addAll([
          _campo('nome', 'Nome', 'Ex.: João Pedro'),
          _campo('cpf', 'CPF', 'Ex.: 11122233344'),
          _campo('telefone', 'Telefone', 'Ex.: 11988880001',
              obrigatorio: false),
          _campo('matricula', 'Matrícula', 'Ex.: A001'),
          _campo('serie', 'Série', 'Ex.: 7º ano'),
        ]);
        break;
    }

    return Scaffold(
      appBar: AppBar(title: Text(_titulo)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ...campos,
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _salvar, child: const Text('Salvar')),
          ],
        ),
      ),
    );
  }
}
