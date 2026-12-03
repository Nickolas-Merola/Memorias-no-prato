<div align="center">

# 🍽️ Memória no Prato

**Os pratos da minha vida, as pessoas ligadas a eles e as histórias que cada um carrega.**

Portfólio pessoal de gastronomia com site, API, banco de dados e dashboard.

![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![Node.js](https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)
![Express](https://img.shields.io/badge/Express-000000?style=for-the-badge&logo=express&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Chart.js](https://img.shields.io/badge/Chart.js-FF6384?style=for-the-badge&logo=chartdotjs&logoColor=white)
![Linux](https://img.shields.io/badge/VM_Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)

| 🍲 52 pratos | 👥 6 pessoas | 🥕 110 ingredientes | 📜 19 memórias |
|:---:|:---:|:---:|:---:|

Projeto individual da disciplina **Pesquisa e Inovação**<br>
Análise e Desenvolvimento de Sistemas · **São Paulo Tech School** · 2026

</div>

---

## 📑 Sumário

- [Sobre o projeto](#-sobre-o-projeto)
- [Funcionalidades](#-funcionalidades)
- [Páginas do site](#️-páginas-do-site)
- [Níveis de acesso](#-níveis-de-acesso)
- [Arquitetura](#️-arquitetura)
- [Banco de dados](#️-banco-de-dados)
- [API](#-api)
- [Dashboard](#-dashboard)
- [Tecnologias](#️-tecnologias)
- [Estrutura de pastas](#-estrutura-de-pastas)
- [Como executar](#-como-executar)
- [Decisões do projeto](#-decisões-do-projeto)
- [Próximos passos](#-próximos-passos)
- [Autor](#-autor)

---

## 📖 Sobre o projeto

A minha relação com a gastronomia começou aos 5 anos, observando a minha avó na cozinha. Desde então, a comida sempre esteve ligada às pessoas e aos momentos que importam para mim: o churrasco com o meu pai, a Páscoa com bacalhau, as rabanadas de Natal e, mais tarde, a cozinha de um restaurante de parrilla.

O **Memória no Prato** reúne essas lembranças em um só lugar. Pedi para a minha família me contar os pratos e as histórias de cada fase da minha vida e transformei esses relatos em dados: pratos, ingredientes, pessoas e memórias, guardados em um banco de dados e mostrados em um site.

> 💬 *O dashboard responde quatro perguntas: **o que** eu cozinho, **com o quê**, **com quem** e **desde quando**.*

### 🌍 ODS 11 · Meta 11.4

O projeto se relaciona com o **ODS 11 (Cidades e Comunidades Sustentáveis)**, na meta **11.4**: proteger e salvaguardar o patrimônio cultural. Receitas e histórias de família fazem parte do patrimônio cultural imaterial e se perdem quando ninguém as registra.

---

## ✨ Funcionalidades

| | Funcionalidade | Descrição |
|---|---|---|
| 🍲 | **Pratos** | Cartões com foto, categoria, origem, dificuldade, tempo de preparo, nota em estrelas e ingredientes |
| 👵 | **Pessoas** | As pessoas ligadas aos pratos, por apelido, relação e foto |
| 📜 | **Memórias** | A história de cada prato, com o ano em que aconteceu |
| 🧭 | **Sobre mim** | A minha linha da vida em duas partes, *À mesa com a família* e *Da mesa para o fogão*, com um ícone para cada marco |
| 📊 | **Dashboard** | 4 indicadores e 4 gráficos em Chart.js, calculados direto do banco |
| 🔐 | **Cadastro e login** | Criação de conta com validação de senha forte e login com sessão |
| ✍️ | **Cadastros do autorizado** | Pratos (com escolha dos ingredientes), pessoas e ingredientes, com a autorização conferida no servidor |

<!-- Para mostrar as telas, salve os prints em uma pasta "docs/" e descomente:
<img src="docs/pratos.png" alt="Página de pratos" width="800">
<img src="docs/dashboard.png" alt="Dashboard" width="800">
-->

---

## 🗺️ Páginas do site

| Página | Arquivo | Acesso |
|---|---|---|
| Início | `index.html` | 🌐 Todos |
| Sobre mim | `sobremim.html` | 🌐 Todos |
| Pratos | `pratos.html` | 🌐 Todos |
| Pessoas | `pessoas.html` | 🌐 Todos |
| Memórias | `memorias.html` | 🌐 Todos |
| Entrar / Cadastro | `entrar.html` / `cadastro.html` | 🌐 Todos |
| Dashboard | `dashboard.html` | 🔑 Logados |
| Cadastrar prato | `cadastroPratos.html` | ⭐ Autorizados |
| Cadastrar pessoa | `cadastroPessoas.html` | ⭐ Autorizados |
| Cadastrar ingrediente | `cadastroIngrediente.html` | ⭐ Autorizados |

---

## 🔐 Níveis de acesso

O site tem **três níveis**:

| Nível | Quem é | O que pode fazer |
|---|---|---|
| 🌐 **Visitante** | Qualquer pessoa, sem login | Navegar por início, sobre mim, pratos, pessoas e memórias |
| 🔑 **Logado** | Quem criou uma conta e entrou | Tudo do visitante + o dashboard |
| ⭐ **Autorizado** | Usuário com `autorizado = 1` no banco | Tudo do logado + cadastrar pratos, pessoas e ingredientes |

```mermaid
flowchart LR
    A([Visitante]) --> B[Navega pelo site]
    A --> C[Faz login]
    C --> D{autorizado = 1?}
    D -- Sim --> E[Início com os links<br>de cadastro no menu]
    D -- Não --> F[Dashboard]
```

- O front guarda a sessão no `sessionStorage` e usa ela para mostrar o dashboard, o botão Sair e os links de cadastro.
- Como o `sessionStorage` pode ser alterado no navegador, **o back-end confere no banco se o usuário é autorizado antes de cada cadastro**. Quem não é autorizado recebe **403**.
- Quem tenta abrir uma página restrita sem permissão é redirecionado para o login (dashboard) ou para o início (cadastros).

---

## 🏗️ Arquitetura

O projeto usa o template **web-data-viz** da SPTech, com o padrão **rotas → controllers → models**. A API e o banco de dados rodam juntos em uma **máquina virtual Linux**.

```mermaid
flowchart LR
    subgraph Navegador
        H[HTML + CSS] --> J[JavaScript<br>fetch]
    end
    subgraph VM["Máquina virtual Linux"]
        R[routes] --> C[controllers<br>validação e status HTTP] --> M[models<br>instruções SQL]
        M -- SQL com ? --> DB[(MySQL<br>banco memorias)]
        DB -- resultado --> M
    end
    J -- requisição HTTP --> R
    C -- JSON --> J
```

| Camada | O que faz | Exemplo |
|---|---|---|
| **routes** | Liga a URL à função certa | `GET /pratos/listar` |
| **controllers** | Valida os dados, confere a autorização e escolhe o status da resposta | `pratosController.cadastrar` |
| **models** | Monta e executa o SQL | `SELECT ... FROM prato JOIN categoria ...` |
| **config.js** | Abre a conexão e roda o SQL com parâmetros | `database.executar(instrucao, parametros)` |

---

## 🗄️ Banco de dados

Banco **MySQL** chamado `memorias`, com **8 tabelas**. O script completo (tabelas e dados) está em [`Banco de dados/banco.sql`](Banco%20de%20dados/banco.sql), e o DER do MySQL Workbench em [`Banco de dados/DER.mwb`](Banco%20de%20dados/DER.mwb).

Os dados vêm de **relatos reais da minha família**. Quando um prato veio sem receita, os ingredientes foram completados com receitas tradicionais.

```mermaid
erDiagram
    categoria ||--o{ prato : classifica
    origem ||--o{ prato : "vem de"
    pessoa |o--o{ prato : "ligada a"
    prato ||--o{ prato_ingrediente : leva
    ingrediente ||--o{ prato_ingrediente : "aparece em"
    prato ||--o{ memoria : guarda

    categoria {
        int idCategoria PK
        varchar nome UK
    }
    origem {
        int idOrigem PK
        varchar nome UK
    }
    pessoa {
        int idPessoa PK
        varchar Apelido
        varchar relacao
        varchar foto
    }
    prato {
        int idPrato PK
        varchar nome UK
        int fkCategoria FK
        int fkOrigem FK
        int fkPessoa FK
        int dificuldade
        int tempoPreparo
        int notaPessoal
        varchar foto
    }
    ingrediente {
        int idIngrediente PK
        varchar nome UK
        varchar tipo
    }
    prato_ingrediente {
        int fkPrato PK, FK
        int fkIngrediente PK, FK
    }
    memoria {
        int idMemoria PK
        int fkPrato FK
        varchar titulo
        varchar descricao
        year ano
    }
    usuario {
        int idUsuario PK
        varchar nome
        varchar email UK
        varchar senha
        boolean autorizado
    }
```

| Tabela | Guarda |
|---|---|
| `categoria` | Tipos de comida (churrasco, doces, massas...) |
| `origem` | De onde o prato vem |
| `pessoa` | As pessoas ligadas aos pratos, só por apelido e relação, e o nome do arquivo da foto |
| `prato` | O prato, com dificuldade e nota de 1 a 5 (garantidas por `CHECK`) e o nome do arquivo da foto |
| `ingrediente` e `prato_ingrediente` | Quais ingredientes cada prato leva (N:N) |
| `memoria` | A história ligada a cada prato, com o ano em que aconteceu |
| `usuario` | Contas de login e a coluna `autorizado` |

**Regras no próprio banco:** nomes de prato, ingrediente, categoria e origem e o e-mail do usuário são `UNIQUE` (sem duplicados); dificuldade e nota só aceitam de 1 a 5 (`CHECK`); o e-mail precisa ter `@`.

**Fotos:** o banco guarda só o nome do arquivo. As fotos dos pratos ficam em `public/assets/imgs/imgsPratos/`. Quando a coluna está vazia (`NULL`), o cartão do prato mostra um fundo padrão e o da pessoa mostra a inicial do apelido.

---

## 🔌 API

Todas as rotas respondem em JSON.

| Método | Rota | O que faz |
|---|---|---|
| `GET` | `/pratos/listar` | Lista os pratos com categoria, origem, nota e foto |
| `GET` | `/pratos/ingredientes` | Lista os ingredientes de cada prato |
| `GET` | `/pratos/todosIngredientes` | Lista todos os ingredientes (checkboxes do cadastro) |
| `GET` | `/pratos/categorias` | Lista as categorias (`<select>` do cadastro) |
| `GET` | `/pratos/origens` | Lista as origens (`<select>` do cadastro) |
| `POST` | `/pratos/cadastrar` | Cadastra um prato com os ingredientes escolhidos ⭐ |
| `GET` | `/pessoas/listar` | Lista as pessoas |
| `POST` | `/pessoas/cadastrar` | Cadastra uma pessoa ⭐ |
| `GET` | `/ingredientes/listarTipos` | Lista os tipos de ingrediente |
| `POST` | `/ingredientes/cadastrar` | Cadastra um ingrediente ⭐ |
| `GET` | `/memorias/listar` | Lista as memórias, da mais antiga à mais recente |
| `POST` | `/usuarios/cadastrar` | Cria uma conta |
| `POST` | `/usuarios/autenticar` | Faz o login (devolve id, nome, e-mail e autorização, nunca a senha) |
| `GET` | `/dashboard/kpis` | Os 4 indicadores |
| `GET` | `/dashboard/categorias` | Pratos por categoria |
| `GET` | `/dashboard/ingredientes` | Os 8 ingredientes mais usados |
| `GET` | `/dashboard/memoriasPessoas` | Memórias por pessoa |
| `GET` | `/dashboard/memorias` | Memórias por ano |

⭐ = só usuários autorizados (conferido no banco a cada requisição).

---

## 📊 Dashboard

Disponível para usuários **logados**.

**Indicadores (KPIs)**

| Indicador | Mostra |
|---|---|
| 🍽️ Pratos cadastrados | Quantos pratos fazem parte da minha história |
| ⭐ Nota média | A média das minhas notas, de 1 a 5 |
| 📜 Memórias | Quantas memórias estão registradas |
| 👥 Pessoas | Quantas pessoas estão no projeto |

**Gráficos (Chart.js)**

| Gráfico | Tipo | Pergunta que responde |
|---|---|---|
| Pratos por categoria | Barras deitadas | **O que** eu cozinho? |
| Ingredientes mais usados | Barras deitadas (top 8, sem temperos e gorduras) | **Com o quê** eu cozinho? |
| Quem está nas minhas memórias | Barras em pé | **Com quem** eu cozinho? |
| Minha trajetória em memórias | Linha, com o total acumulado por ano | **Desde quando** eu cozinho? |

---

## 🛠️ Tecnologias

| Camada | Tecnologia |
|---|---|
| Front-end | HTML, CSS e JavaScript puro |
| Back-end | Node.js com Express (template web-data-viz da SPTech) |
| Banco de dados | MySQL |
| Ambiente | Máquina virtual Linux (API + banco) |
| Gráficos | Chart.js |
| Fontes | Lora e Outfit (Google Fonts) |
| Planejamento | Trello |
| Versionamento | Git e GitHub |
| Apoio de IA | Claude, com o uso registrado no Diário de Prompts |

---

## 📁 Estrutura de pastas

```
Memorias-no-prato/
├── Banco de dados/
│   ├── banco.sql            # tabelas + dados reais
│   └── DER.mwb              # diagrama do banco (MySQL Workbench)
└── web-data-viz/
    ├── app.js               # sobe o servidor e registra as rotas
    ├── .env.exemplo         # modelo das variáveis de ambiente
    ├── package.json
    ├── public/              # tudo o que o navegador recebe
    │   ├── *.html           # as páginas do site
    │   ├── css/             # um CSS geral + um por página
    │   ├── js/              # um JS por página + sessao.js
    │   └── assets/
    │       └── imgs/
    │           ├── imgsPratos/    # fotos dos pratos
    │           └── imgsFamilia/   # fotos das pessoas (fora do Git)
    └── src/
        ├── routes/          # URLs da API
        ├── controllers/     # validações e respostas
        ├── models/          # instruções SQL
        └── database/
            └── config.js    # conexão com o MySQL
```

---

## 🚀 Como executar

### Pré-requisitos

- [Node.js](https://nodejs.org/) (versão LTS)
- [MySQL](https://dev.mysql.com/downloads/) (com o MySQL Workbench, se quiser uma interface gráfica)
- [Git](https://git-scm.com/)

### 1. Clone o repositório

```bash
git clone https://github.com/Nickolas-Merola/Memorias-no-prato.git
cd Memorias-no-prato
```

### 2. Crie o banco de dados

Rode o script `Banco de dados/banco.sql` no MySQL. Ele cria o banco `memorias`, as tabelas e os dados.

```bash
mysql -u root -p < "Banco de dados/banco.sql"
```

> No MySQL Workbench, abra o arquivo e execute tudo (⚡).
> O script começa com `DROP DATABASE IF EXISTS memorias;`, então pode ser rodado de novo sempre que quiser voltar ao banco original. **Atenção:** isso apaga tudo o que foi cadastrado pelo site.

### 3. Configure o ambiente

```bash
cd web-data-viz
cp .env.exemplo .env.dev
```

Abra o `.env.dev` e coloque o usuário e a senha do **seu** MySQL em `DB_USER` e `DB_PASSWORD`.

### 4. Instale as dependências e rode

```bash
npm install
npm start
```

Acesse **http://localhost:3333** 🎉

### 5. Entre como usuário autorizado

O banco já tem um usuário **autorizado**: `teste@teste.com`, senha `teste123`. Com ele, dá para cadastrar pratos, pessoas e ingredientes.

Uma conta criada pela página de cadastro começa **sem** autorização. Para liberar, rode no MySQL:

```sql
UPDATE usuario SET autorizado = TRUE WHERE email = 'email@da.conta';
```

### Problemas comuns

| Erro | Causa provável |
|---|---|
| `AMBIENTE NÃO CONFIGURADO` | O arquivo `.env.dev` não existe ou está fora da pasta `web-data-viz` |
| `Access denied for user` | Usuário ou senha do MySQL errados no `.env.dev` |
| `Unknown database 'memorias'` | O `banco.sql` ainda não foi executado |
| `Cannot find module` | Faltou rodar `npm install` |
| Pessoas aparecem só com a inicial | Normal: as fotos das pessoas não vão para o GitHub |

---

## 🧠 Decisões do projeto

- **SQL sempre com parâmetros (`?`)**: os valores vão separados da instrução, o que protege contra SQL Injection.
- **Autorização conferida no servidor**: o front pode ser alterado, então o back-end consulta o banco antes de cada cadastro.
- **Validação nas duas pontas**: o JavaScript da página avisa o usuário na hora, e o controller valida de novo antes de gravar.
- **Sem duplicados**: pratos, ingredientes e e-mails são `UNIQUE` no banco. Pessoas podem repetir apelido (podem existir duas "Tia").
- **Senha forte no cadastro**: mínimo de 8 caracteres, com maiúscula, minúscula, número e caractere especial.
- **Senha sem criptografia, por escopo**: em um sistema real, a senha seria guardada com hash (por exemplo, bcrypt).
- **Privacidade**: este repositório é público, então as pessoas aparecem só por apelido e relação, e as fotos delas ficam fora do Git (pasta `imgsFamilia` no `.gitignore`).

---

## 🔭 Próximos passos

- [x] Fotos dos pratos e das pessoas nos cartões
- [x] Ingredientes de cada prato, com escolha no cadastro
- [x] Cadastro de ingredientes
- [x] Três níveis de acesso
- [ ] Cadastro de memórias pelo site
- [ ] Página de cada prato, com as memórias dele
- [ ] Senhas com hash

---

## 👨‍🍳 Autor

<div align="center">

**Nickolas Merola da Silva**<br>
Análise e Desenvolvimento de Sistemas · São Paulo Tech School

*Feito com carinho, e muita dedicação!* 🍲

</div>