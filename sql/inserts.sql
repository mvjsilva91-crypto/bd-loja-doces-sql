USE bd_doce;

-- =====================
-- CLIENTES (20)
-- =====================
INSERT INTO cliente (nome, cpf, email, sexo, ativo) VALUES
('Ana Silva','11111111111','ana@email.com','F',1),
('Bruno Costa','22222222222','bruno@email.com','M',1),
('Carlos Souza','33333333333','carlos@email.com','M',1),
('Daniela Lima','44444444444','daniela@email.com','F',1),
('Eduardo Alves','55555555555','edu@email.com','M',1),
('Fernanda Rocha','66666666666','fer@email.com','F',1),
('Gabriel Martins','77777777777','gabriel@email.com','M',1),
('Helena Dias','88888888888','helena@email.com','F',1),
('Igor Ramos','99999999999','igor@email.com','M',1),
('Juliana Melo','10101010101','ju@email.com','F',1),
('Kleber Pinto','12121212121','kleber@email.com','M',1),
('Larissa Freitas','13131313131','larissa@email.com','F',1),
('Marcos Silva','14141414141','marcos@email.com','M',1),
('Natalia Gomes','15151515151','nat@email.com','F',1),
('Otavio Barros','16161616161','otavio@email.com','M',1),
('Paula Teixeira','17171717171','paula@email.com','F',1),
('Rafael Nunes','18181818181','rafa@email.com','M',1),
('Sabrina Cruz','19191919191','sabrina@email.com','F',1),
('Tiago Farias','20202020202','tiago@email.com','M',1),
('Vanessa Lopes','21212121212','vanessa@email.com','F',1);

-- =====================
-- FUNCIONARIOS (10)
-- =====================
INSERT INTO funcionario (nome, cargo, salario, ativo) VALUES
('João','Vendedor',2000,1),
('Maria','Caixa',1800,1),
('Pedro','Gerente',4000,1),
('Lucas','Vendedor',2100,1),
('Carla','RH',2500,1),
('Renato','Financeiro',3000,1),
('Aline','Marketing',2800,1),
('Diego','Estoquista',1900,1),
('Paulo','Vendedor',2200,1),
('Beatriz','Caixa',1800,1);

-- =====================
-- PRODUTOS (20)
-- =====================
INSERT INTO produto (nome, descricao, preco_venda, ativo) VALUES
('Brigadeiro','Doce tradicional',3.50,1),
('Beijinho','Coco',3.50,1),
('Trufa','Chocolate',5.00,1),
('Bolo','Chocolate',30.00,1),
('Cupcake','Baunilha',8.00,1),
('Brownie','Chocolate',7.00,1),
('Pudim','Leite condensado',15.00,1),
('Quindim','Ovo e coco',4.00,1),
('Doce de leite','Caseiro',6.00,1),
('Paçoca','Amendoim',2.50,1),
('Torta','Morango',25.00,1),
('Mousse','Maracujá',10.00,1),
('Geladinho','Fruta',3.00,1),
('Cocada','Coco',4.50,1),
('Pé de moleque','Amendoim',5.00,1),
('Churros','Doce de leite',6.00,1),
('Donut','Chocolate',7.00,1),
('Macaron','Importado',12.00,1),
('Pavê','Chocolate',18.00,1),
('Sorvete','Diversos sabores',9.00,1);

-- =====================
-- FORMA PAGAMENTO (5)
-- =====================
INSERT INTO forma_pagamento (descricao) VALUES
('Dinheiro'),
('Cartão Crédito'),
('Cartão Débito'),
('Pix'),
('Transferência');

-- =====================
-- CANAL VENDA (5)
-- =====================
INSERT INTO canal_venda (descricao) VALUES
('Loja Física'),
('Instagram'),
('WhatsApp'),
('iFood'),
('Site');

-- =====================
-- FORNECEDOR (5)
-- =====================
INSERT INTO fornecedor (razao_social, cnpj, email, telefone, ativo) VALUES
('Fornecedor A','11111111111111','a@email.com','1111',1),
('Fornecedor B','22222222222222','b@email.com','2222',1),
('Fornecedor C','33333333333333','c@email.com','3333',1),
('Fornecedor D','44444444444444','d@email.com','4444',1),
('Fornecedor E','55555555555555','e@email.com','5555',1);

-- =====================
-- VENDAS (20)
-- =====================
INSERT INTO venda (id_clienteFK,id_funcionarioFK,id_canalFK,valor_total) VALUES
(1,1,1,50),(2,2,2,30),(3,3,1,40),(4,4,3,25),(5,5,2,60),
(6,6,1,35),(7,7,4,45),(8,8,2,55),(9,9,3,20),(10,10,1,70),
(11,1,2,30),(12,2,3,80),(13,3,1,90),(14,4,2,22),(15,5,3,44),
(16,6,1,33),(17,7,2,66),(18,8,3,77),(19,9,1,88),(20,10,2,99);

-- =====================
-- VENDA ITEM (20)
-- =====================
INSERT INTO venda_item (id_vendaFK,id_produtoFK,quantidade,preco_unidade) VALUES
(1,1,2,3.50),(2,2,3,3.50),(3,3,1,5),(4,4,1,30),(5,5,2,8),
(6,6,1,7),(7,7,2,15),(8,8,3,4),(9,9,2,6),(10,10,5,2.5),
(11,11,1,25),(12,12,2,10),(13,13,3,3),(14,14,2,4.5),(15,15,1,5),
(16,16,2,6),(17,17,1,7),(18,18,2,12),(19,19,1,18),(20,20,3,9);

-- =====================
-- PAGAMENTO (20)
-- =====================
INSERT INTO pagamento (id_vendaFK,id_formaFK,valor) VALUES
(1,1,50),(2,2,30),(3,3,40),(4,4,25),(5,5,60),
(6,1,35),(7,2,45),(8,3,55),(9,4,20),(10,5,70),
(11,1,30),(12,2,80),(13,3,90),(14,4,22),(15,5,44),
(16,1,33),(17,2,66),(18,3,77),(19,4,88),(20,5,99);

-- =====================
-- FINANCEIRO (20)
-- =====================
INSERT INTO financeiro (tipo,origem,valor,id_vendaFK) VALUES
('entrada','venda',50,1),
('entrada','venda',30,2),
('entrada','venda',40,3),
('entrada','venda',25,4),
('entrada','venda',60,5),
('entrada','venda',35,6),
('entrada','venda',45,7),
('entrada','venda',55,8),
('entrada','venda',20,9),
('entrada','venda',70,10),
('entrada','venda',30,11),
('entrada','venda',80,12),
('entrada','venda',90,13),
('entrada','venda',22,14),
('entrada','venda',44,15),
('entrada','venda',33,16),
('entrada','venda',66,17),
('entrada','venda',77,18),
('entrada','venda',88,19),
('entrada','venda',99,20);
