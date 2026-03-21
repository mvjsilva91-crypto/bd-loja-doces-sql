# 🍬 BD Doce — Sistema de Banco de Dados para Loja de Doces

---

## 📌 Descrição

Projeto de banco de dados relacional desenvolvido para simular o funcionamento completo de uma loja de doces, incluindo controle de vendas, estoque, clientes e financeiro.

---

## 🛠️ Tecnologias

* MySQL
* SQL
* brModelo

---

## ⚙️ Recursos Avançados

- Views para consultas otimizadas
- Triggers para automação de processos
- Procedures para reutilização de lógica

---  

## ▶️ Como Executar

1. Criar o banco:

```sql
CREATE DATABASE bd_doce;
USE bd_doce;
```

2. Executar os arquivos na ordem:

```bash
sql/bd_doce.sql
sql/inserts.sql
sql/consultas.sql
```

---

## 📷 Diagrama do Banco (brModelo)

![Diagrama do Banco](docs/diagrama.png)

---

## 📊 Exemplos de Consultas

### 🔎 Clientes que mais compraram

```sql
SELECT c.nome, COUNT(v.id_vendaPK) AS total_compras
FROM cliente c
JOIN venda v ON c.id_clientePK = v.id_clienteFK
GROUP BY c.nome
ORDER BY total_compras DESC;
```

### 💰 Total gasto por cliente

```sql
SELECT c.nome, SUM(v.valor_total) AS total_gasto
FROM cliente c
JOIN venda v ON c.id_clientePK = v.id_clienteFK
GROUP BY c.nome;
```

### 📦 Produtos mais vendidos

```sql
SELECT p.nome, SUM(vi.quantidade) AS total_vendido
FROM venda_item vi
JOIN produto p ON vi.id_produtoFK = p.id_produtoPK
GROUP BY p.nome
ORDER BY total_vendido DESC;
```

---

## 📁 Estrutura de Pastas

```
bd_doce/
│
├── docs/
│  └── diagrama.png
│   
├── sql/
│   ├── bd_doce.sql
│   ├── consultas.sql
│   ├── inserts.sql
│   ├── procedures.sql
│   ├── triggers.sql
│   └── views.sql
│
└── .README.md
```

---

## 🔥 Diferencial do Projeto

Este projeto simula um sistema real de gestão (ERP), incluindo:

* Controle de vendas
* Gestão de estoque
* Cadastro de clientes
* Controle financeiro
* Marketing e campanhas
* Relacionamentos complexos entre tabelas

---

## 🚀 Funcionalidades

✔️ Cadastro de clientes
✔️ Registro de vendas e itens
✔️ Controle de estoque por lote
✔️ Gestão de compras
✔️ Controle de pagamentos
✔️ Sistema de entregas
✔️ Gestão financeira
✔️ Campanhas de marketing

---

## 👨‍💻 Autor

Marcos Vinícius de Jesus da Silva
