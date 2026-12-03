# Clone Ticketmaster - Projeto Banco de Dados I

Plataforma de Venda de Ingressos e Gestão de Eventos (Clone do Ticketmaster), desenvolvida como projeto da disciplina de **Banco de Dados I**.

O projeto é composto por um banco de dados relacional **PostgreSQL** e por uma aplicação de linha de comando (**CLI**) escrita em **TypeScript**, que permite listar, criar e excluir registros de todas as tabelas, além de executar consultas extras (relatórios) sobre os dados.

---

## Sumário

1. [Modelagem do Banco de Dados](#1-modelagem-do-banco-de-dados)
   - [1.1 Texto Conceitual do Domínio](#11-texto-conceitual-do-domínio)
   - [1.2 Esquema Conceitual - Modelo Entidade Relacionamento](#12-esquema-conceitual---modelo-entidade-relacionamento)
   - [1.3 Esquema Lógico Relacional](#13-esquema-lógico-relacional)
   - [1.4 Dicionário de Dados](#14-dicionário-de-dados)
   - [1.5 Consultas Extras](#15-consultas-extras)
2. [Tecnologias e Bibliotecas](#2-tecnologias-e-bibliotecas)
3. [Estrutura de Diretórios](#3-estrutura-de-diretórios)
4. [Arquitetura da Aplicação](#4-arquitetura-da-aplicação)
5. [Funcionalidades da CLI](#5-funcionalidades-da-cli)
6. [Como Executar o Projeto](#6-como-executar-o-projeto)

---

## 1. Modelagem do Banco de Dados

### 1.1 Texto Conceitual do Domínio

Deseja-se construir um aplicativo para compra de ingressos de eventos. Cada cliente terá um cadastro com nome, email, senha e data de nascimento cadastrados, e poderão realizar diversos pedidos, que possuem data de abertura, para o cliente poder inserir os itens ao pedido, e uma data de fechamento, quando o pedido é encerrado. Cada pedido pode conter ingressos de diversos eventos. Cada ingresso deve conter o preço unitário, o número do assento, se o evento for em um teatro ou estádio por exemplo, e o setor, caso seja em um local com diversos setores.

Cada ingresso está associado a um evento, que possui um titulo, a descrição do evento, o endereço do local, a data e horário de realização e a classificação etária do evento.

Um evento é planejado por um organizador, que possuem um cnpj, um nome e um telefone.

Cada evento contém a apresentação de um ou mais artistas, cada artista possui um nome, mas podem ser individuais, com cpf, e data de nascimento, ou uma banda, possuindo um cnpj.

### 1.2 Esquema Conceitual - Modelo Entidade Relacionamento

[Modelo Relacional - Clone da Ticketmaster](diagrams/modelo_relacional.png)

Arquivos-fonte dos diagramas em *diagrams/*

### 1.3 Esquema Lógico Relacional

Legenda: `#` Chave Primária, `&` Chave Estrangeira, `[]` Atributo Opcional

```
Clientes(#codigo_cliente, email, senha, nome, data_nascimento);

Pedidos(#codigo_pedido, &codigo_cliente, data_abertura, data_fechamento);

Ingressos(#codigo_ingresso, &codigo_evento, [&codigo_pedido], preco, [numero_assento], [setor], [data_compra]);

Organizadores(#codigo_organizador, cnpj, nome, telefone);

Eventos(#codigo_evento, &codigo_organizador, titulo, descricao, data, horario, classificacao, pais, cidade, rua, numero);

Apresentacoes(#&codigo_evento, #&codigo_artista, data_apresentacao, horario_apresentacao);

Artistas(#codigo_artista, nome, [cpf], [cnpj], [data_nascimento]);
```

> No script físico ([db.sql](db.sql)), os atributos `data` e `horario` de **Eventos** foram implementados como `data_evento` (`DATE`) e `horario_evento` (`TIME`). 

> As chaves primárias são do tipo `SERIAL` (autoincremento) e o preço dos ingressos é `DECIMAL(12, 2)`.

Regras de negócio refletidas no modelo:

- Um **pedido** com `data_fechamento` nula está "no carrinho" (ainda aberto).
- Um **ingresso** sem `codigo_pedido` / `data_compra` está disponível para venda.
- Um **artista** é uma pessoa (com `cpf` e `data_nascimento`) ou uma banda (com `cnpj`).

### 1.4 Dicionário de Dados

[Dicionário de Dados (Google Sheets)](https://docs.google.com/spreadsheets/d/1qM0Uo2d_JdSRl3nsp08evWAcLc9RgVjIs1dhumkhCJw/edit?usp=sharing)

### 1.5 Consultas Extras

As consultas SQL de relatório (junções, agregações e subconsultas) estão documentadas em [QUERIES.md](QUERIES.md) e podem ser executadas pela CLI no menu **Opções Extras**:

1. Artistas, eventos em que irão se apresentar, data e horário da apresentação (ordenado por data).
2. Pedidos de clientes que ainda não foram fechados (no carrinho).
3. Todos os clientes, seus pedidos, valor total de cada pedido e quantidade de ingressos.
4. Eventos com ingressos vendidos, quantidade vendida, valor total faturado e preço unitário.

---

## 2. Tecnologias e Bibliotecas

### Tecnologias

- [PostgreSQL] | Sistema Gerenciador de Banco de Dados
- [Docker]     | Execução do Contêiner do PostgreSQL
- [NodeJS]     | Ambiente de Execução da Aplicação
- [TypeScript] |  Linguagem da Aplicação

### Dependências (`dependencies`)

- [postgres] | Driver do PostgreSQL
- [inquirer] | Biblioteca de Prompts Interativos
- [chalk]    | Estilização de CLI
- [dotenv]   | Carrega as Variáveis de Ambiente
- [zod]      | Validação e Tipagem de Variáveis de Ambiente

### Dependências de Desenvolvimento (`devDependencies`)

- [tsx]         | Executa os Arquivos TypeScript sem a Necessidade de Compilação
- [typescript]  | Tipagem e Checagem Estática
- [@types/node] | Tipos do NodeJS |

---

## 3. Estrutura de Diretórios

```
Ticketmaster/
├── app.ts                      # Ponto de entrada: menu principal da CLI
├── db.sql                      # Script de criação das tabelas + carga de dados (INSERTs) + ajuste das sequências
├── dump.sql                    # Dump do banco gerado com pg_dump (estrutura + dados)
├── QUERIES.md                  # Consultas SQL extras (relatórios)
├── compose.yml                 # Docker Compose com o serviço PostgreSQL
├── .env.example                # Modelo das variáveis de ambiente
├── package.json                # Dependências e scripts npm
├── tsconfig.json               # Configuração do TypeScript
├── diagrams/                   # Diagramas do modelo de dados
│   ├── modelo_relacional.png
│   ├── modelo_relacional.excalidraw
│   └── modelo_ticketmaster.brM3
└── src/
    ├── env/
    │   └── index.ts            # Leitura (dotenv) e validação (zod) das variáveis de ambiente
    ├── lib/
    │   ├── db.ts               # Conexão com o PostgreSQL (instância `sql` do Postgres.js)
    │   ├── io.ts               # Funções de entrada: leitura de números/textos, selects e checkboxes alimentados pelo banco
    │   ├── theme.ts            # Tema de cores do terminal (chalk)
    │   ├── brl_formatter.ts    # Formatador de moeda em Real (R$)
    │   └── functions.ts        # Funções auxiliares (ex.: buscar a data de um evento)
    ├── repositories/           # Uma classe por tabela, com os métodos listAll(), insert() e delete()
    │   ├── clientes.ts
    │   ├── pedidos.ts
    │   ├── ingressos.ts
    │   ├── organizadores.ts
    │   ├── eventos.ts
    │   ├── artistas.ts
    │   └── apresentacoes.ts
    └── services/               # Menus (interfaces) da CLI
        ├── list_interface.ts   # Menu "Listar Registros"
        ├── insert_interface.ts # Menu "Criar Registros"
        ├── delete_interface.ts # Menu "Deletar Registros"
        ├── extra_options.ts    # Menu "Opções Extras"
        └── extra_queries.ts    # Implementação das consultas extras (QUERIES.md)
```

---

## 4. Arquitetura da Aplicação

A aplicação é organizada em camadas simples:

```
app.ts (menu principal)
   └── services/*_interface.ts (submenus)
   └── repositories/*.ts (operações SQL por tabela)
   └── lib/db.ts (conexão Postgres.js) ── env/index.ts (DATABASE_URL validada)
```

- **`app.ts`**: laço principal que exibe o menu e direciona para os submenus.
- **`services/`**: cada submenu exibe as tabelas disponíveis e chama o método correspondente do repositório.
- **`repositories/`**: cada classe (`Clientes`, `Pedidos`, `Ingressos`, `Organizadores`, `Eventos`, `Artistas`, `Apresentacoes`) possui métodos estáticos:
  - `listAll()` — executa `SELECT` e imprime os registros em formato de tabela;
  - `insert()` — coleta os dados via prompts e executa `INSERT`;
  - `delete()` — permite selecionar um ou mais registros e executa a exclusão.
- **`lib/io.ts`**: os prompts de seleção são preenchidos com dados do próprio banco (ex.: escolher o organizador de um evento a partir da lista de organizadores cadastrados), o que evita erros de chave estrangeira.

**Integridade Referencial nas Exclusões:** como as chaves estrangeiras não usam `ON DELETE CASCADE`, as exclusões são feitas dentro de **transações** (`sql.begin`), tratando os registros dependentes antes:

| Ao excluir                | Efeito nos dependentes                                                                           |
| ------------------------- | ------------------------------------------------------------------------------------------------ |
| Clientes                  | Ingressos dos seus pedidos voltam a ficar disponíveis; os pedidos são excluídos                  |
| Pedidos                   | Ingressos do pedido voltam a ficar disponíveis (`codigo_pedido` e `data_compra` = `NULL`)        |
| Organizadores             | Ingressos e eventos do organizador são excluídos                                                 |
| Eventos                   | Apresentações e ingressos do evento são excluídos                                                |
| Artistas                  | Apresentações do artista são excluídas                                                           |
| Ingressos / Apresentações | Exclusão direta                                                                                  |

---

## 5. Funcionalidades da CLI

```
 --- Ticketmaster CLI ---

 1 - LISTAR REGISTROS
 2 - CRIAR REGISTROS
 3 - DELETAR REGISTROS

 4 - OPÇÕES EXTRAS

 0 - SAIR
```

- **1 - Listar Registros**: exibe todos os registros de Clientes, Artistas, Organizadores, Eventos, Ingressos, Pedidos ou Apresentações.
- **2 - Criar Registros**: cadastra novos registros em qualquer uma das tabelas.
- **3 - Deletar Registros**: exclui um ou vários registros (seleção múltipla com a tecla Espaço).
- **4 - Opções Extras**: executa as 4 consultas de [QUERIES.md](QUERIES.md).
- **0 - Sair**: encerra a aplicação.

Navegação: digite o número da opção e pressione **Enter**. Nas listas de seleção, use as **setas** para navegar, **Espaço** para marcar (seleção múltipla) e **Enter** para confirmar. Em cada submenu, a opção **0** retorna ao menu anterior.

---

## 6. Como Executar o Projeto

### 6.1 Pré-requisitos

- [Node.js]
- [Docker]
- [Git]

### 6.2 Clonar o repositório e instalar as dependências

```bash
git clone https://github.com/GabrielVinicius1106/TicketmasterCLI
cd TicketmasterCLI
npm install
```

### 6.3 Configurar as Variáveis de Ambiente

Copie o arquivo de exemplo e preencha os valores:

```bash
cp .env.example .env
```

```env
# URL do Banco de Dados
DATABASE_URL='postgres://ticketmaster:senha123@localhost:5432/ticketmaster'

# Criação do Contêiner do PostgreSQL com Docker
POSTGRES_USER='ticketmaster'
POSTGRES_PASSWORD='senha123'
POSTGRES_DB='ticketmaster'
```

| Variável            | Descrição                                                                                                               |
| ------------------- | ----------------------------------------------------------------------------------------------------------------------- |
| `DATABASE_URL`      | URL de conexão usada pela aplicação, no formato `postgres://<usuario>:<senha>@<host>:<porta>/<banco>`. **Obrigatória**. |
| `POSTGRES_USER`     | Usuário criado no contêiner do PostgreSQL (usado pelo `compose.yml`).                                                   |
| `POSTGRES_PASSWORD` | Senha desse usuário.                                                                                                    |
| `POSTGRES_DB`       | Nome do banco criado no contêiner.                                                                                      |

> Os valores de `DATABASE_URL` devem ser os mesmos de `POSTGRES_USER`, `POSTGRES_PASSWORD` e `POSTGRES_DB`.

### 6.4 Subir o Banco de Dados com Docker

```bash
docker compose up -d
```

Isso cria o contêiner `ticketmaster_db` (PostgreSQL 18) exposto na porta `5432`, com os dados persistidos no volume `postgres_data`. Para verificar se está rodando:

```bash
docker compose ps
```

> Se já existir um PostgreSQL local usando a porta `5432`, pare-o ou altere o mapeamento de portas em [compose.yml](compose.yml) (e a porta em `DATABASE_URL`).

### 6.5 Criar as Tabelas e Popular o Banco

O contêiner sobe com o banco vazio. Execute **um** dos scripts abaixo (a partir da raiz do projeto, com as variáveis do `.env` carregadas):

```bash
# Carrega as variáveis do .env no shell atual
set -a && source .env && set +a

# Script de Criação + Dataset de Exemplo
docker exec -i ticketmaster_db psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" < db.sql

# docker exec : Executa um COMANDO em um CONTÊINER DOCKER. Nesse caso, estamos executando o PostgresSQL no CONTÊINER para CRIAR as TABELAS e POPULAR o BANCO DE DADOS
```

Também é possível registrar o banco de dados criado com o Docker no PgAdmin, e então executar o script *db.sql* diretamente por lá

O [db.sql](db.sql) cria as 7 tabelas, insere o dataset de exemplo (15 clientes, 6 organizadores, 24 artistas, 12 eventos, 18 pedidos, 148 ingressos e as apresentações) e ajusta as sequências `SERIAL` com `setval` para que novos registros recebam códigos corretos.

> Os scripts não removem tabelas existentes. Para recriar o banco do zero, apague o volume e repita os passos 6.4 e 6.5:
>
> ```bash
> docker compose down -v
> docker compose up -d
> ```

Sem Docker (PostgreSQL local), use o `psql` diretamente:

```bash
psql "$DATABASE_URL" -f db.sql
```

### 6.6 Executar a Aplicação

```bash
npm run app
```

O script executa `npx tsx app.ts`, rodando o TypeScript diretamente sem compilação. Para checar os tipos sem gerar arquivos:

```bash
npx tsc --noEmit
```

### 6.7 Encerrar

- Na CLI, escolha a opção **0 - SAIR** (ou pressione `Ctrl + C`).
- Para parar o banco: `docker compose stop` (mantém os dados) ou `docker compose down` (remove o contêiner, mantém o volume).
- Para acessar o banco manualmente: `docker exec -it ticketmaster_db psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"`.

### 6.8 Problemas Comuns

| Erro                                              | Causa provável / solução |
| ------------------------------------------------- | ------------------------------------------------------------------------------------------------------- |
| `Invalid Environment Variables.`                  | O arquivo `.env` não existe ou não possui `DATABASE_URL`. Seção 6.3                                     |
| `ECONNREFUSED 127.0.0.1:5432`                     | O banco não está rodando. Execute `docker compose up -d`.                                               |
| `relation "..." does not exist`                   | As tabelas ainda não foram criadas. Seção 6.5                                                           |
| `password authentication failed`                  | Credenciais de `DATABASE_URL` diferentes das usadas na criação do contêiner.                            |
| `relation "..." already exists` ao rodar `db.sql` | O banco já foi populado. Recrie o volume (`docker compose down -v`) antes de rodar o script novamente.  |
