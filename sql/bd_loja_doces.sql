CREATE DATABASE bd_doce;
USE bd_doce;

-- =====================
-- TABELAS BASE
-- =====================

CREATE TABLE cliente (
    id_clientePK INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    cpf CHAR(11),
    email VARCHAR(100),
    sexo CHAR(1),
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    ativo INT,
    UNIQUE (cpf, email)
);

CREATE TABLE funcionario (
    id_funcionarioPK INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    cargo VARCHAR(100),
    salario DECIMAL(10,2),
    data_demissao DATETIME NULL,
    ativo INT
);

CREATE TABLE fornecedor (
    id_fornecedorPK INT AUTO_INCREMENT PRIMARY KEY,
    razao_social VARCHAR(200),
    cnpj CHAR(14),
    email VARCHAR(100),
    telefone VARCHAR(20),
    ativo INT,
    UNIQUE (cnpj, email)
);

CREATE TABLE produto (
    id_produtoPK INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    descricao VARCHAR(200),
    preco_venda DECIMAL(10,2),
    ativo INT
);

CREATE TABLE forma_pagamento (
    id_formaPK INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(100)
);

CREATE TABLE canal_venda (
    id_canalPK INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(100)
);

CREATE TABLE marketing (
    id_campanhaPK INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    canal VARCHAR(100),
    data_inicio DATE,
    data_fim DATE
);

-- =====================
-- TABELAS DEPENDENTES
-- =====================

CREATE TABLE endereco (
    id_enderecoPK INT AUTO_INCREMENT PRIMARY KEY,
    id_clienteFK INT,
    tipo_logradouro VARCHAR(100),
    logradouro VARCHAR(100),
    numero VARCHAR(20),
    complemento VARCHAR(50),
    bairro VARCHAR(50),
    cidade VARCHAR(50),
    uf CHAR(2),
    cep CHAR(8),
    FOREIGN KEY (id_clienteFK) REFERENCES cliente(id_clientePK)
);

CREATE TABLE contato (
    id_contatoPK INT AUTO_INCREMENT PRIMARY KEY,
    id_clienteFK INT,
    tipo CHAR(3),
    telefone VARCHAR(20),
    FOREIGN KEY (id_clienteFK) REFERENCES cliente(id_clientePK)
);

CREATE TABLE calendario_evento (
    id_eventoPK INT AUTO_INCREMENT PRIMARY KEY,
    id_campanhaFK INT,
    nome VARCHAR(100),
    data DATE,
    descricao VARCHAR(200),
    FOREIGN KEY (id_campanhaFK) REFERENCES marketing(id_campanhaPK)
);

-- =====================
-- VENDAS
-- =====================

CREATE TABLE venda (
    id_vendaPK INT AUTO_INCREMENT PRIMARY KEY,
    id_clienteFK INT,
    id_funcionarioFK INT,
    id_canalFK INT,
    id_eventoFK INT,
    id_campanhaFK INT,
    valor_total DECIMAL(10,2),
    data_venda DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_clienteFK) REFERENCES cliente(id_clientePK),
    FOREIGN KEY (id_funcionarioFK) REFERENCES funcionario(id_funcionarioPK),
    FOREIGN KEY (id_canalFK) REFERENCES canal_venda(id_canalPK),
    FOREIGN KEY (id_eventoFK) REFERENCES calendario_evento(id_eventoPK),
    FOREIGN KEY (id_campanhaFK) REFERENCES marketing(id_campanhaPK)
);

CREATE TABLE pagamento (
    id_pagamentoPK INT AUTO_INCREMENT PRIMARY KEY,
    id_vendaFK INT,
    id_formaFK INT,
    valor DECIMAL(10,2),

    FOREIGN KEY (id_vendaFK) REFERENCES venda(id_vendaPK),
    FOREIGN KEY (id_formaFK) REFERENCES forma_pagamento(id_formaPK)
);

CREATE TABLE venda_item (
    id_venda_itemPK INT AUTO_INCREMENT PRIMARY KEY,
    id_vendaFK INT,
    id_produtoFK INT,
    quantidade INT,
    preco_unidade DECIMAL(10,2),

    FOREIGN KEY (id_vendaFK) REFERENCES venda(id_vendaPK),
    FOREIGN KEY (id_produtoFK) REFERENCES produto(id_produtoPK)
);

-- =====================
-- COMPRAS
-- =====================

CREATE TABLE compra (
    id_compraPK INT AUTO_INCREMENT PRIMARY KEY,
    id_fornecedorFK INT,
    id_funcionarioFK INT,
    valor_total DECIMAL(10,2),
    data_compra DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_fornecedorFK) REFERENCES fornecedor(id_fornecedorPK),
    FOREIGN KEY (id_funcionarioFK) REFERENCES funcionario(id_funcionarioPK)
);

CREATE TABLE compra_item (
    id_compra_itemPK INT AUTO_INCREMENT PRIMARY KEY,
    id_compraFK INT,
    id_produtoFK INT,
    quantidade INT,
    preco_unidade DECIMAL(10,2),

    FOREIGN KEY (id_compraFK) REFERENCES compra(id_compraPK),
    FOREIGN KEY (id_produtoFK) REFERENCES produto(id_produtoPK)
);

-- =====================
-- ESTOQUE
-- =====================

CREATE TABLE lote_produto (
    id_lotePK INT AUTO_INCREMENT PRIMARY KEY,
    id_produtoFK INT,
    prioridade VARCHAR(100),
    data_validade DATE,

    FOREIGN KEY (id_produtoFK) REFERENCES produto(id_produtoPK)
);

CREATE TABLE estoque (
    id_estoquePK INT AUTO_INCREMENT PRIMARY KEY,
    id_produtoFK INT,
    id_loteFK INT,
    quantidade_atual INT,
    quantidade_minima INT,

    FOREIGN KEY (id_produtoFK) REFERENCES produto(id_produtoPK),
    FOREIGN KEY (id_loteFK) REFERENCES lote_produto(id_lotePK)
);

CREATE TABLE categoria_especial (
    id_categoriaPK INT AUTO_INCREMENT PRIMARY KEY,
    id_produtoFK INT,
    descricao VARCHAR(200),

    FOREIGN KEY (id_produtoFK) REFERENCES produto(id_produtoPK)
);

-- =====================
-- ENTREGA
-- =====================

CREATE TABLE entrega (
    id_entregaPK INT AUTO_INCREMENT PRIMARY KEY,
    id_vendaFK INT,
    id_enderecoFK INT,
    status VARCHAR(20),
    data_envio DATETIME DEFAULT CURRENT_TIMESTAMP,
    data_entrega DATETIME,

    FOREIGN KEY (id_vendaFK) REFERENCES venda(id_vendaPK),
    FOREIGN KEY (id_enderecoFK) REFERENCES endereco(id_enderecoPK)
);

-- =====================
-- FINANCEIRO
-- =====================

CREATE TABLE financeiro (
    id_movimentacaoPK INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(100),
    origem VARCHAR(100),
    valor DECIMAL(10,2),
    data_movimentacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_vendaFK INT,
    id_compraFK INT,
    id_campanhaFK INT,

    FOREIGN KEY (id_vendaFK) REFERENCES venda(id_vendaPK),
    FOREIGN KEY (id_compraFK) REFERENCES compra(id_compraPK),
    FOREIGN KEY (id_campanhaFK) REFERENCES marketing(id_campanhaPK)
);
