# 🍬 BD Doce — Sistema de Banco de Dados para Loja de Doces

---

## 📌 Descrição

Projeto de banco de dados relacional desenvolvido para simular o funcionamento completo de uma loja de doces.

---

## 🛠️ Tecnologias

* MySQL
* SQL
* brModelo

---

## ▶️ Como Executar

1. Criar o banco:

```sql
CREATE DATABASE bd_doce;
USE bd_doce;
```

2. Executar o arquivo:

```
bd_doce.sql
```

---

## 📊 Consultas SQL (Nível Prova)

### 1️⃣ Clientes que mais compraram

```sql
SELECT c.nome, COUNT(v.id_vendaPK) AS total_compras
FROM cliente c
JOIN venda v ON c.id_clientePK = v.id_clienteFK
GROUP BY c.nome
ORDER BY total_compras DESC;
```

### 2️⃣ Valor total por forma de pagamento

```sql
SELECT fp.descricao, SUM(p.valor) AS total
FROM pagamento p
JOIN forma_pagamento fp ON p.id_formaFK = fp.id_formaPK
GROUP BY fp.descricao;
```

### 3️⃣ Funcionário que mais vendeu

```sql
SELECT f.nome, SUM(v.valor_total) AS total_vendido
FROM funcionario f
JOIN venda v ON f.id_funcionarioPK = v.id_funcionarioFK
GROUP BY f.nome
ORDER BY total_vendido DESC;
```

### 4️⃣ Produtos com estoque baixo

```sql
SELECT p.nome, e.quantidade_atual, e.quantidade_minima
FROM estoque e
JOIN produto p ON e.id_produtoFK = p.id_produtoPK
WHERE e.quantidade_atual < e.quantidade_minima;
```

### 5️⃣ Total gasto por cliente

```sql
SELECT c.nome, SUM(v.valor_total) AS total_gasto
FROM cliente c
JOIN venda v ON c.id_clientePK = v.id_clienteFK
GROUP BY c.nome;
```

### 6️⃣ Compras por fornecedor

```sql
SELECT f.razao_social, COUNT(c.id_compraPK) AS total_compras
FROM fornecedor f
JOIN compra c ON f.id_fornecedorPK = c.id_fornecedorFK
GROUP BY f.razao_social;
```

### 7️⃣ Média de valor das vendas

```sql
SELECT AVG(valor_total) AS media_vendas
FROM venda;
```

### 8️⃣ Vendas com entrega atrasada

```sql
SELECT v.id_vendaPK, e.data_entrega
FROM venda v
JOIN entrega e ON v.id_vendaPK = e.id_vendaFK
WHERE e.data_entrega > e.data_envio;
```

### 9️⃣ Produtos nunca vendidos

```sql
SELECT p.nome
FROM produto p
LEFT JOIN venda_item vi ON p.id_produtoPK = vi.id_produtoFK
WHERE vi.id_produtoFK IS NULL;
```

### 🔟 Total movimentado no financeiro

```sql
SELECT tipo, SUM(valor) AS total
FROM financeiro
GROUP BY tipo;
```

---

## 📁 Estrutura de Pastas Profissional

```
bd_doce/
│
├── sql/
│   ├── bd_doce.sql
│   ├── inserts.sql
│   └── consultas.sql
│
├── docs/
│   └── diagrama.png
│
├── README.md
└── .gitignore
```

---

## 🔥 Diferencial do Projeto

Projeto com nível de sistema real (ERP), incluindo:

* Controle de vendas
* Estoque
* Financeiro
* Marketing
* Relacionamentos complexos

---

## 👨‍💻 Autor

Marcos Vinícius de Jesus da Silva
