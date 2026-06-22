# ✅ Gerenciador de Tarefas

Aplicação web de gerenciamento de tarefas (to-do) construída com **Ruby on Rails 8**, com autenticação nativa, controle de prioridades, prazos e marcação de tarefas concluídas. Cada usuário enxerga e gerencia apenas as suas próprias tarefas.

![Lista de tarefas](docs/01-tarefas.png)

---

## ✨ Funcionalidades

- 🔐 **Autenticação nativa do Rails 8** — cadastro, login, logout e recuperação de senha.
- 👤 **Tarefas por usuário** — cada conta acessa somente as próprias tarefas (escopo garantido no controller).
- 🎯 **Prioridades** — baixa, média e alta, com destaque visual por cor.
- 📅 **Prazos** — defina uma data de entrega; tarefas vencidas são marcadas como **Atrasada**.
- ☑️ **Concluir em um clique** — alterne entre pendente e concluída direto na lista.
- 🌎 **Interface 100% em português (pt-BR)** — datas e mensagens localizadas.
- 📱 **Layout responsivo** com tema escuro.

---

## 🖼️ Telas

| Cadastro | Login |
|----------|-------|
| ![Cadastro](docs/02-cadastro.png) | ![Login](docs/03-login.png) |

---

## 🛠️ Tecnologias

- [Ruby](https://www.ruby-lang.org/) 3.2
- [Ruby on Rails](https://rubyonrails.org/) 8.1
- SQLite (desenvolvimento)
- Hotwire (Turbo + Stimulus)
- Propshaft + Importmap
- Autenticação nativa do Rails 8 (`bin/rails generate authentication`)

---

## 🚀 Como rodar localmente

Pré-requisitos: **Ruby 3.2+** e **Bundler**.

```bash
# 1. Clone o repositório
git clone https://github.com/Dudainfinity/gerenciador-tarefas.git
cd gerenciador-tarefas

# 2. Instale as dependências
bundle install

# 3. Crie e migre o banco de dados
bin/rails db:prepare

# 4. Suba o servidor
bin/rails server
```

Acesse **http://localhost:3000**, crie sua conta e comece a organizar suas tarefas.

---

## 📂 Estrutura principal

```
app/
├── controllers/
│   ├── tasks_controller.rb          # CRUD de tarefas, sempre escopado em Current.user
│   ├── registrations_controller.rb  # Cadastro de novos usuários
│   └── sessions_controller.rb       # Login / logout
├── models/
│   ├── task.rb                      # enum de prioridade, validações e scopes
│   └── user.rb                      # has_secure_password + has_many :tasks
└── views/
    ├── tasks/                       # Lista, formulário e detalhes
    ├── registrations/               # Tela de cadastro
    └── sessions/                    # Tela de login
config/
└── locales/pt-BR.yml                # Traduções e formatos de data
```

---

## 🧱 Modelo de dados

**Task**

| Campo         | Tipo       | Observação                                   |
|---------------|------------|----------------------------------------------|
| `title`       | string     | Obrigatório                                  |
| `description` | text       | Opcional                                     |
| `done`        | boolean    | Padrão `false` (tarefa nasce pendente)       |
| `priority`    | integer    | enum: `baixa` (1), `media` (2), `alta` (3)   |
| `due_date`    | date       | Opcional; usada para sinalizar atraso        |
| `user`        | belongs_to | Dono da tarefa                               |

---

## 📌 Decisões de implementação

- O parâmetro `user_id` **não** é permitido no `task_params`: a tarefa é sempre associada ao usuário autenticado (`Current.user`), evitando que alguém crie tarefas para outra conta.
- `done` recebe `default: false, null: false` na migração, garantindo que toda tarefa comece como pendente.
- `priority` usa `enum` para ficar legível no código e na interface, com cores por nível.

---

## 📄 Licença

Projeto de uso livre para fins educacionais e de portfólio.

---

Desenvolvido por **[Dudainfinity](https://github.com/Dudainfinity)** 💜
