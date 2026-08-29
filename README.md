# 🏥 Análise de Custos de Planos de Saúde — SQL

Projeto de portfólio em **SQL puro**, com modelagem de dados do zero, para identificar os fatores associados ao maior custo de beneficiários de uma seguradora de saúde.

---

## 📌 Contexto e Problema de Negócio

Uma seguradora de saúde nos Estados Unidos deseja entender **quais características de seus beneficiários estão associadas a maiores custos**, para orientar decisões de precificação de planos e priorizar programas de prevenção em saúde.

Este projeto simula essa demanda: a partir de uma base pública, foram formuladas **5 perguntas de negócio**, transformadas em **hipóteses testáveis** e validadas com consultas SQL.

## 🎯 Objetivo do Projeto

Praticar, do zero, os conceitos de **modelagem dimensional (fato-dimensão)** e consultas em **SQL**, unindo conhecimento clínico (fisioterapia) com habilidades técnicas de análise de dados em saúde.

## 🗂️ Fonte de Dados

- **Base:** [Medical Cost Personal Dataset](https://www.kaggle.com/datasets/mirichoi0218/insurance) (Kaggle)
- **Volume:** 1.338 registros de beneficiários
- **Colunas originais:** idade, sexo, IMC, nº de filhos, tabagismo, região, custo do plano

## 🛠️ Stack Utilizada

- **SQLite** — banco de dados
- **DB Browser for SQLite** — desenvolvimento e execução das queries
- **SQL** — DDL, DML, `CASE WHEN`, `JOIN`, `GROUP BY`, `VIEW`

## 🧱 Modelagem de Dados (Star Schema)

```
raw_insurance (staging - dado bruto)
        │
        ▼
┌─────────────────────┐        ┌─────────────────┐
│  dim_beneficiario    │        │   fato_custos    │
├─────────────────────┤        ├─────────────────┤
│ id_beneficiario (PK) │◄───────│ id_custo (PK)    │
│ sexo                 │        │ id_beneficiario  │
│ regiao               │        │  (FK)            │
│ faixa_etaria         │        │ charges          │
│ faixa_imc            │        └─────────────────┘
│ fumante               │
│ qts_filhos            │
└─────────────────────┘
```

`charges` é a única medida numérica de interesse analítico (o fato); todas as demais colunas — mesmo as numéricas, como idade e IMC — descrevem o beneficiário e por isso viraram dimensões, categorizadas com `CASE WHEN`.

## 🔍 Metodologia

1. Definição do tema e escolha da base de dados
2. Modelagem fato-dimensão (star schema)
3. Criação das tabelas (`CREATE TABLE`)
4. Carga do dado bruto em tabela de staging (`raw_insurance`)
5. Transformação de variáveis contínuas em faixas categóricas (`CASE WHEN`)
6. Carga das tabelas finais (`INSERT INTO ... SELECT`), com checagem de integridade referencial
7. Formulação de 5 perguntas de negócio → hipóteses → validação via SQL
8. Criação de `VIEW`s reutilizáveis para cada análise

## 📊 Principais Resultados

| # | Pergunta de negócio | Resultado |
|---|---|---|
| 1 | Fumante jovem (18-24) é o perfil de maior custo? | ❌ Refutada — fumantes de **55-64 anos** são o grupo de maior custo |
| 2 | Existe diferença de custo entre regiões? | ✅ Confirmada — **southeast** é ~19% mais cara que southwest |
| 3 | Custo aumenta com a idade? | ✅ Confirmada — relação crescente e consistente |
| 4 | IMC elevado + tabagismo eleva o custo? | ✅ Confirmada — **tabagismo supera até obesidade grave** |
| 5 | Nº de filhos afeta IMC, tabagismo ou custo? | ❌ Refutada — sem relação relevante |

**Achado central:** o **tabagismo é o fator isolado de maior impacto no custo** — um beneficiário fumante com peso normal chega a custar mais que um não-fumante com obesidade grave (Classe III).

📄 Relatório completo, com todas as queries e resultados detalhados: [`Projeto_SQL_Custos_Plano_Saude.docx`](./Projeto_SQL_Custos_Plano_Saude.docx)

## 📁 Estrutura do Repositório

```
├── README.md
├── insurance.csv                        # base de dados original
├── insurance.db                         # banco SQLite com todas as tabelas e views
├── sql/
│   ├── 01_create_tables.sql             # criação das tabelas
│   ├── 02_transformacoes.sql            # CASE WHEN (faixas)
│   ├── 03_carga_dados.sql               # INSERT INTO ... SELECT
│   ├── 04_hipoteses.sql                 # queries de validação das 5 hipóteses
│   └── 05_views.sql                     # views criadas
└── Projeto_SQL_Custos_Plano_Saude.docx  # relatório completo
```

## ▶️ Como Reproduzir

1. Baixe o [DB Browser for SQLite](https://sqlitebrowser.org/)
2. Abra o arquivo `insurance.db` neste repositório
3. Vá em **Execute SQL** e explore as tabelas (`dim_beneficiario`, `fato_custos`) e as views (`vw_custo_por_regiao`, etc.)
4. Os scripts em `/sql` documentam cada etapa do processo, do zero

## 🧠 Principais Aprendizados Técnicos

- Modelagem dimensional (fato x dimensão) e critério para distinguir medida de atributo descritivo
- Particularidades de sintaxe do SQLite (`INTEGER PRIMARY KEY`, `FOREIGN KEY` inline)
- `CASE WHEN` para categorização de variáveis contínuas — e o cuidado com "buracos" em faixas decimais
- `JOIN` entre tabela fato e dimensão para análises agregadas
- `GROUP BY` com múltiplas dimensões e o cuidado com granularidade excessiva
- Criação de `VIEW`s para reuso de consultas
- Formulação de hipóteses testáveis a partir de perguntas de negócio abertas

---

**Autor:** Gabriel — Fisioterapeuta em transição para Análise de Dados em Saúde
📎 [LinkedIn](#) · [Outros projetos do portfólio](#)
