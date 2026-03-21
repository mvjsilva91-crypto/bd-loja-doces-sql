CREATE VIEW vw_vendas_clientes AS
SELECT 
    c.nome AS cliente,
    v.id_vendaPK,
    v.valor_total,
    v.data_venda
FROM cliente c
JOIN venda v ON c.id_clientePK = v.id_clienteFK;
