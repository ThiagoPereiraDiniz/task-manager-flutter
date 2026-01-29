# 📝 Todo App – Flutter

Aplicativo de gerenciamento de tarefas desenvolvido em **Flutter**, com foco em **boas práticas de arquitetura**, **persistência local** e **gerenciamento de estado**, seguindo padrões reais de mercado para nível **júnior profissional**.

---

## 📱 Visão Geral

O **Todo App** permite que o usuário:

- Criar tarefas
- Marcar tarefas como concluídas
- Excluir tarefas
- Salvar tarefas localmente (persistem após fechar o app)
- Agendar notificações para tarefas
- Ouvir a leitura da tarefa (Text-to-Speech)
- Alternar entre tema claro e escuro

---

## 🧠 Conceitos e Boas Práticas Aplicadas

- ✅ Arquitetura **Feature-First**
- ✅ Separação clara de responsabilidades
- ✅ Gerenciamento de estado com **Provider + ChangeNotifier**
- ✅ Persistência local com **SharedPreferences**
- ✅ Código desacoplado e escalável
- ✅ UI sem lógica de negócio
- ✅ Pronto para evoluções futuras (API, Firebase, testes)

---

## 🏗️ Arquitetura do Projeto

```txt
lib/
│
├── core/
│   ├── pages/
│   │   └── settings_page.dart
│   ├── services/
│   │   ├── notification_service.dart
│   │   ├── storage_service.dart
│   │   └── tts_service.dart
│
├── features/
│   └── todo/
│       ├── controllers/
│       │   └── todo_provider.dart
│       ├── models/
│       │   └── todo_model.dart
│       ├── pages/
│       │   └── todo_page.dart
│       ├── services/
│       │   └── todo_service.dart
│       └── widgets/
│           └── todo_tile.dart
│
└── main.dart
