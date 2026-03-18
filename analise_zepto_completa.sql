-- 1. TRADUÇÃO E NORMALIZAÇÃO DE CATEGORIAS
-- Este passo garante que as análises reflitam o mercado brasileiro.

UPDATE zepto SET categoria = 'Petiscos e Snacks' WHERE categoria = 'Munchies';
UPDATE zepto SET categoria = 'Essenciais de Cozinha' WHERE categoria = 'Cooking Essentials';
UPDATE zepto SET categoria = 'Tabacaria e Conveniência' WHERE categoria = 'Paan Corner';
UPDATE zepto SET categoria = 'Cuidado Pessoal' WHERE categoria = 'Personal Care';
UPDATE zepto SET categoria = 'Gelados e Sobremesas' WHERE categoria = 'Ice Cream & Desserts';
UPDATE zepto SET categoria = 'Comida Pronta' WHERE categoria = 'Packaged Food';
UPDATE zepto SET categoria = 'Chocolates e Doces' WHERE categoria = 'Chocolates & Candies';
UPDATE zepto SET categoria = 'Limpeza e Lar' WHERE categoria = 'Home & Cleaning';
UPDATE zepto SET categoria = 'Higiene e Saúde' WHERE categoria = 'Health & Hygiene';
UPDATE zepto SET categoria = 'Padaria e Laticínios' WHERE categoria = 'Dairy, Bread & Batter';
UPDATE zepto SET categoria = 'Bebidas' WHERE categoria = 'Beverages';
UPDATE zepto SET categoria = 'Bisguitos e Bolachas' WHERE categoria = 'Biscuits';
UPDATE zepto SET categoria = 'Carnes e Peixes' WHERE categoria = 'Meats, Fish & Eggs';
UPDATE zepto SET categoria = 'Frutas e Vegetais' WHERE categoria = 'Fruits & Vegetables';

-- 2. AJUSTE DE VALORES MONETÁRIOS
-- Correção de escala para Reais (R$)
UPDATE zepto SET preco_venda_desconto = preco_venda_desconto * 100;
UPDATE zepto SET preco_mrp = preco_mrp * 100;

-- ==========================================================
-- CONSULTAS DE INSIGHTS (PARA O RELATÓRIO)
-- ==========================================================

-- INSIGHT 1: Faturamento Potencial por Categoria
-- (Valor total parado em estoque por setor)
SELECT 
    categoria, 
    ROUND(SUM(preco_venda_desconto * quantidade_disponivel), 2) AS faturamento_total_R$
FROM zepto
GROUP BY categoria
ORDER BY faturamento_total_R$ DESC;


-- INSIGHT 2: Gestão de Ruptura (Produtos esgotados)
-- (Itens com quantidade zero que precisam de reposição urgente)
SELECT nome_produto, categoria, quantidade_disponivel, preco_mrp
FROM zepto
WHERE quantidade_disponivel < 5
ORDER BY quantidade_disponivel ASC
LIMIT 10;


-- INSIGHT 3: Análise de Descontos por Categoria
-- (Identifica onde a estratégia promocional é mais agressiva)
SELECT 
    categoria, 
    ROUND(AVG(percentual_desconto), 2) AS desconto_medio_percentual
FROM zepto
GROUP BY categoria
ORDER BY desconto_medio_percentual DESC;


-- INSIGHT 4: Top 10 Produtos em Estoque
-- (Volume físico disponível para venda imediata)
SELECT nome_produto, categoria, quantidade_disponivel
FROM zepto
ORDER BY quantidade_disponivel DESC
LIMIT 10;