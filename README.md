```markdown
# 🚌 Sistema de Gestão de Transporte Escolar

Aplicativo Flutter/Dart para gerenciar alunos, motoristas, veículos e rotas de transporte escolar. Os dados ficam salvos no aparelho e continuam disponíveis depois de fechar e abrir o app.

## 👥 Integrantes

| Nome | GitHub |
|------|--------|
| Marcos | [@mar9c4os](https://github.com/mar9c4os) |
| [Érika] | [@ERiKA-123g](https://github.com/ERIKA-123g) |

## 🎯 Tema

Gestão de transporte escolar: alunos, motoristas, veículos e rotas. A regra de negócio principal está em `Rota.adicionarAluno`, que respeita a capacidade do veículo e evita duplicidade.

## 🧱 Estrutura

```
lib/
├── main.dart              # telas, formulários, navegação e persistência
└── models/
    ├── pessoa.dart        # superclasse abstrata
    ├── aluno.dart         # herda de Pessoa
    ├── motorista.dart     # herda de Pessoa
    ├── veiculo.dart       # composição com Motorista
    └── rota.dart          # composição com Veiculo e Aluno
```

## 🚀 Como rodar

```bash
git clone https://github.com/mar9c4os/OnibusDartEducacional.git
cd OnibusDartEducacional
flutter pub get
flutter run -d chrome
```

> Modo web: não exige Visual Studio nem permissões de administrador.

## 🖥️ Funcionalidades

- **Cadastrar** rotas, veículos, motoristas e alunos por formulários com validação e placeholders explicando o formato de cada campo.
- **Listar** os cadastros em seções expansíveis, com `Card` e `ListTile` mostrando pelo menos 3 informações por item.
- **Editar** qualquer item pelo ícone de lápis.
- **Remover** com confirmação antes de excluir.
- **Vincular** um veículo existente a uma rota (o cadastro de rota exige veículo prévio).
- **Atribuir** um motorista a um veículo pelo botão de pessoa ao lado do veículo.
- **Resumo no topo** com o total de rotas, veículos, motoristas e alunos.
- **Persistência** com `shared_preferences`: os dados continuam após fechar e abrir o app.

## 🧠 POO aplicada

| Conceito | Onde |
|----------|------|
| Herança | `Aluno` e `Motorista` estendem `Pessoa` |
| Classe abstrata | `Pessoa` |
| Polimorfismo | `List<Pessoa>` |
| Encapsulamento | `_documento` com getter/setter |
| Composição | `Veiculo`→`Motorista`; `Rota`→`Veiculo`/`Aluno` |
| Regra de negócio | `Rota.adicionarAluno` |

## 📌 Requisitos atendidos

- [x] Formulário com 3+ campos e `setState`
- [x] Regra de negócio aplicada no cadastro
- [x] Lista atualizada na hora
- [x] Remoção com confirmação
- [x] Navegação com `Navigator` (formulário devolve dados)
- [x] Persistência com `shared_preferences`
- [x] Extras: edição, resumo no topo, validação com mensagem, placeholders
- [x] README e commits dos dois integrantes
```
