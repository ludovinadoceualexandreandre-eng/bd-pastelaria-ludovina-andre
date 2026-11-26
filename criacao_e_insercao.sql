DROP DATABASE IF EXISTS gestao_pastelaria;
CREATE DATABASE gestao_pastelaria
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE gestao_pastelaria;

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE,
    endereco VARCHAR(150) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria ENUM('Doce', 'Salgado', 'Bebida') NOT NULL,
    preco DECIMAL(10,2) NOT NULL CHECK (preco > 0),
    disponivel TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE encomenda (
    id_encomenda INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    data_encomenda DATE NOT NULL,
    data_entrega DATE NOT NULL,
    estado ENUM('Pendente', 'Em preparacao', 'Pronta', 'Entregue', 'Cancelada') NOT NULL DEFAULT 'Pendente',
    forma_pagamento ENUM('M-Pesa', 'E-Mola', 'Numerario', 'Transferencia') NOT NULL,
    CONSTRAINT fk_encomenda_cliente
        FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE item_encomenda (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_encomenda INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    preco_unitario DECIMAL(10,2) NOT NULL CHECK (preco_unitario > 0),
    CONSTRAINT fk_item_encomenda
        FOREIGN KEY (id_encomenda) REFERENCES encomenda(id_encomenda)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_item_produto
        FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO cliente (nome, telefone, email, endereco) VALUES
('Ana Macuacua','841000001','ana@email.com','Matola'),
('Bruno Cossa','841000002','bruno@email.com','Magoanine'),
('Carla Matusse','841000003','carla@email.com','Zimpeto'),
('Daniel Nhantumbo','841000004','daniel@email.com','Malhangalene'),
('Eva Sitoe','841000005','eva@email.com','Liberdade'),
('Fabio Tembe','841000006','fabio@email.com','Costa do Sol'),
('Graca Bila','841000007','graca@email.com','Machava'),
('Helio Jamal','841000008','helio@email.com','Benfica'),
('Ilda Chauque','841000009','ilda@email.com','Infulene'),
('Joao Mabunda','841000010','joao@email.com','Alto Mae'),
('Katia Mucavele','841000011','katia@email.com','Polana'),
('Luis Mondlane','841000012','luis@email.com','Chamanculo'),
('Marta Langa','841000013','marta@email.com','Matola Gare'),
('Nelson Bila','841000014','nelson@email.com','Laulane'),
('Olga Cumbane','841000015','olga@email.com','Fomento'),
('Paulo Manjate','841000016','paulo@email.com','Maxaquene'),
('Quiteria Sampaio','841000017','quiteria@email.com','Coop'),
('Rui Chongo','841000018','rui@email.com','Mafalala'),
('Sara Mucavele','841000019','sara@email.com','Tsalala'),
('Tomas Cuamba','841000020','tomas@email.com','Matola Rio');

INSERT INTO produto (nome, categoria, preco, disponivel) VALUES
('Bolo de chocolate','Doce',850.00,1),
('Bolo de baunilha','Doce',750.00,1),
('Cupcake','Doce',80.00,1),
('Pastel de nata','Doce',60.00,1),
('Donut','Doce',70.00,1),
('Bolo de cenoura','Doce',800.00,1),
('Queque','Doce',50.00,1),
('Rissol de frango','Salgado',45.00,1),
('Rissol de carne','Salgado',50.00,1),
('Chamussa de peixe','Salgado',55.00,1),
('Chamussa de carne','Salgado',60.00,1),
('Empada de frango','Salgado',65.00,1),
('Croquete','Salgado',45.00,1),
('Pao de queijo','Salgado',40.00,1),
('Pizza pequena','Salgado',180.00,1),
('Sandes natural','Salgado',150.00,1),
('Sumo de laranja','Bebida',100.00,1),
('Sumo de manga','Bebida',100.00,1),
('Agua mineral','Bebida',40.00,1),
('Bolo de aniversario','Doce',1800.00,1);

INSERT INTO encomenda (id_cliente, data_encomenda, data_entrega, estado, forma_pagamento) VALUES
(1,'2026-11-01','2026-11-03','Entregue','M-Pesa'),
(2,'2026-11-02','2026-11-04','Entregue','Numerario'),
(3,'2026-11-03','2026-11-05','Entregue','E-Mola'),
(4,'2026-11-04','2026-11-06','Pronta','M-Pesa'),
(5,'2026-11-05','2026-11-07','Entregue','Transferencia'),
(6,'2026-11-06','2026-11-08','Pronta','Numerario'),
(7,'2026-11-07','2026-11-09','Em preparacao','M-Pesa'),
(8,'2026-11-08','2026-11-10','Entregue','E-Mola'),
(9,'2026-11-09','2026-11-11','Pendente','Numerario'),
(10,'2026-11-10','2026-11-12','Em preparacao','M-Pesa'),
(11,'2026-11-11','2026-11-13','Pendente','E-Mola'),
(12,'2026-11-12','2026-11-14','Pendente','Numerario'),
(13,'2026-11-13','2026-11-15','Pronta','Transferencia'),
(14,'2026-11-14','2026-11-16','Pendente','M-Pesa'),
(15,'2026-11-15','2026-11-17','Em preparacao','Numerario'),
(16,'2026-11-16','2026-11-18','Pendente','E-Mola'),
(17,'2026-11-17','2026-11-19','Pendente','M-Pesa'),
(18,'2026-11-18','2026-11-20','Pendente','Numerario'),
(19,'2026-11-19','2026-11-21','Pendente','Transferencia'),
(20,'2026-11-20','2026-11-22','Pendente','M-Pesa');

INSERT INTO item_encomenda (id_encomenda, id_produto, quantidade, preco_unitario) VALUES
(1,1,1,850.00),
(2,8,20,45.00),
(3,10,15,55.00),
(4,2,1,750.00),
(5,3,12,80.00),
(6,11,20,60.00),
(7,6,1,800.00),
(8,9,15,50.00),
(9,12,10,65.00),
(10,15,2,180.00),
(11,4,10,60.00),
(12,13,20,45.00),
(13,20,1,1800.00),
(14,14,25,40.00),
(15,5,12,70.00),
(16,16,5,150.00),
(17,17,10,100.00),
(18,18,8,100.00),
(19,19,12,40.00),
(20,7,20,50.00);
