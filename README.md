Análise de Dados E-commerce: Projeto Zepto Brasil 🛒

Este projeto demonstra o uso de SQL (SQLite) para transformar dados brutos de um e-commerce em informações estratégicas para tomada de decisão.

 # Contexto

O objetivo foi processar um inventário com mais de 1.600 produtos, realizando a limpeza, normalização e tradução dos dados para o mercado brasileiro, permitindo análises de faturamento e gestão de estoque.

# Tecnologias Utilizadas

Banco de Dados: SQLite

Interface: DBeaver

Linguagem: SQL (DDL e DML)

# Etapas do Projeto

1. Modelagem e ETL

Criação de tabelas e importação de dados via CSV.

Renomeação de colunas técnicas para termos de negócio em português.

Resolução de Problemas (Troubleshooting): Identificação e correção de erro de escala monetária (preços divididos indevidamente), utilizando comandos de atualização em massa (UPDATE).

2. Limpeza e Normalização

Tradução das categorias principais para facilitar o agrupamento e análise macro.

Padronização de valores monetários e arredondamento para duas casas decimais.

Auditoria de integridade com DISTINCT e COUNT para validar a unicidade dos SKUs.

3. Insights de Negócio (KPIs)

Faturamento por Categoria: Identificação dos setores com maior valor em stock.

Análise de Ruptura: Identificação de itens de alto valor fora de stock.

Ticket Médio: Cálculo da média de preços de venda por departamento.

# Resultados e Visualizações

### 1. Faturamento Estimado por Categoria

<img width="1037" height="853" alt="image" src="https://github.com/user-attachments/assets/c9bd18d3-ee9f-461b-bec9-25dd4c4cdc40" />

### 2. Gestão de Ruptura (Produtos Fora de Stock)

<img width="1031" height="597" alt="image" src="https://github.com/user-attachments/assets/bb32ca24-c324-41d5-93e7-b846aec71211" />

### 3. Análise de Descontos por Categoria

<img width="1043" height="666" alt="image" src="https://github.com/user-attachments/assets/56bd2d28-6a5f-47cd-ad78-df7f79adaac7" />

### 4. Top 10 Produtos com Maior Estoque Disponível

<img width="782" height="560" alt="image" src="https://github.com/user-attachments/assets/201156da-462d-4f17-a418-a972de0b5c7d" />

