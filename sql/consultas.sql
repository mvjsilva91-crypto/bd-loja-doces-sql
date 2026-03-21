USE bd_doce;

-- =============================
-- 1. Clientes que mais compraram
-- =============================
SELECT c.nome, COUNT(v.id_vendaPK) AS total_compras
FROM cliente c
JOIN venda v ON c.id_clientePK = v.id_clienteFK
GROUP BY c.nome
ORDER BY total_compras DESC;

-- =============================
-- 2. Total gasto por cliente
-- =============================
SELECT c.nome, SUM(v.valor_total) AS total_gasto
FROM cliente c
JOIN venda v ON c.id_clientePK = v.id_clienteFK
GROUP BY c.nome
ORDER BY total_gasto DESC;

-- =============================
-- 3. Produtos mais vendidos
-- =============================
SELECT p.nome, SUM(vi.quantidade) AS total_vendido
FROM produto p
JOIN venda_item vi ON p.id_produtoPK = vi.id_produtoFK
GROUP BY p.nome
ORDER BY total_vendido DESC;

-- =============================
-- 4. Funcionário que mais vendeu
-- =============================
SELECT f.nome, SUM(v.valor_total) AS total_vendido
FROM funcionario f
JOIN venda v ON f.id_funcionarioPK = v.id_funcionarioFK
GROUP BY f.nome
ORDER BY total_vendido DESC;

-- =============================
-- 5. Total vendido por mês
-- =============================
SELECT MONTH(data_venda) AS mes, SUM(valor_total) AS total
FROM venda
GROUP BY mes;

-- =============================
-- 6. Formas de pagamento mais usadas
-- =============================
SELECT fp.descricao, COUNT(p.id_pagamentoPK) AS quantidade
FROM forma_pagamento fp
JOIN pagamento p ON fp.id_formaPK = p.id_formaFK
GROUP BY fp.descricao
ORDER BY quantidade DESC;

-- =============================
-- 7. Produtos nunca vendidos
-- =============================
SELECT p.nome
FROM produto p
LEFT JOIN venda_item vi ON p.id_produtoPK = vi.id_produtoFK
WHERE vi.id_produtoFK IS NULL;

-- =============================
-- 8. Produtos com estoque baixo
-- =============================
SELECT p.nome, e.quantidade_atual, e.quantidade_minima
FROM produto p
JOIN estoque e ON p.id_produtoPK = e.id_produtoFK
WHERE e.quantidade_atual < e.quantidade_minima;

-- =============================
-- 9. Compras por fornecedor
-- =============================
SELECT f.razao_social, COUNT(c.id_compraPK) AS total_compras
FROM fornecedor f
JOIN compra c ON f.id_fornecedorPK = c.id_fornecedorFK
GROUP BY f.razao_social;

-- =============================
-- 10. Média de vendas
-- =============================
SELECT AVG(valor_total) AS media_vendas
FROM venda;

-- =============================
-- 11. Total financeiro por tipo
-- =============================
SELECT tipo, SUM(valor) AS total
FROM financeiro
GROUP BY tipo;

-- =============================
-- 12. Vendas com entrega atrasada
-- =============================
SELECT v.id_vendaPK, e.data_envio, e.data_entrega
FROM venda v
JOIN entrega e ON v.id_vendaPK = e.id_vendaFK
WHERE e.data_entrega > e.data_envio;

-- =============================
-- 13. Total de vendas por canal
-- =============================
SELECT cv.descricao, COUNT(v.id_vendaPK) AS total_vendas
FROM canal_venda cv
JOIN venda v ON cv.id_canalPK = v.id_canalFK
GROUP BY cv.descricao;

-- =============================
-- 14. Total vendido por produto (valor)
-- =============================
SELECT p.nome, SUM(vi.quantidade * vi.preco_unidade) AS faturamento
FROM produto p
JOIN venda_item vi ON p.id_produtoPK = vi.id_produtoFK
GROUP BY p.nome
ORDER BY faturamento DESC;

-- =============================
-- 15. Clientes sem compras
-- =============================
SELECT c.nome
FROM cliente c
LEFT JOIN venda v ON c.id_clientePK = v.id_clienteFK
WHERE v.id_vendaPK IS NULL;
