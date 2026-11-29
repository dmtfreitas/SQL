DROP DATABASE IF EXISTS financial_dmt;

CREATE DATABASE IF NOT EXISTS financial_dmt;

USE financial_dmt;

-- CONTRIBUIDORES
CREATE TABLE contribuidores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    contribuidor VARCHAR(150) NOT NULL,
    cargo VARCHAR(150) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- RECEBIMENTOS
CREATE TABLE recebimentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_contribuidor INT NOT NULL,
    descricao VARCHAR(150) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    recebimento ENUM('MENSAL', 'QUINZENAL', 'SEMANAL', 'EVENTUAL') DEFAULT 'MENSAL',
    dia_recebimento INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_contribuidor) REFERENCES contribuidores(id)
);

-- CONTAS
CREATE TABLE contas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_contribuidor INT NOT NULL,
    conta VARCHAR(100) NOT NULL,
    tipo ENUM('CORRENTE', 'POUPANCA', 'DINHEIRO', 'DIGITAL') DEFAULT 'CORRENTE',
    saldo DECIMAL(10,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_contribuidor) REFERENCES contribuidores(id)
);

-- CATEGORIAS
CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    categoria VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- CARTOES DE CREDITO
CREATE TABLE cartoes_credito (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_contribuidor INT NOT NULL,
    cartao VARCHAR(100) NOT NULL,
    limite DECIMAL(10,2) NOT NULL,
    dia_fechamento INT,
    dia_vencimento INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_contribuidor) REFERENCES contribuidores(id)
);

-- COMPRAS
CREATE TABLE compras (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_contribuidor INT NOT NULL,
    id_categoria INT,
    id_cartao INT,
    id_conta INT,
    descricao VARCHAR(150) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data_compra DATE NOT NULL,
    forma_pagamento ENUM('CRÉDITO', 'DÉBITO', 'DINHEIRO', 'PIX') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_contribuidor) REFERENCES contribuidores(id),
    FOREIGN KEY (id_categoria) REFERENCES categorias(id),
    FOREIGN KEY (id_cartao) REFERENCES cartoes_credito(id),
    FOREIGN KEY (id_conta) REFERENCES contas(id)
);

-- CONTAS A PAGAR
CREATE TABLE contas_pagar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_contribuidor INT NOT NULL,
    id_categoria INT,
    descricao VARCHAR(150) NOT NULL,
    tipo ENUM('DESPESA', 'DÍVIDA') DEFAULT 'DESPESA',
    valor DECIMAL(10,2) NOT NULL,
    data_vencimento DATE NOT NULL,
    situacao ENUM('PENDENTE', 'PAGA') DEFAULT 'PENDENTE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_contribuidor) REFERENCES contribuidores(id),
    FOREIGN KEY (id_categoria) REFERENCES categorias(id)
);

-- OBJETIVOS FINANCEIROS
CREATE TABLE objetivos_financeiros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_contribuidor INT NOT NULL,
    nome VARCHAR(150) NOT NULL,
    valor_objetivo DECIMAL(10,2) NOT NULL,
    valor_reservado DECIMAL(10,2) DEFAULT 0.00,
    data_limite DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_contribuidor) REFERENCES contribuidores(id)
);

-- CATEGORIAS INICIAIS
INSERT INTO categorias (categoria) VALUES
('ALIMENTAÇÃO'),
('MORADIA'),
('LAZER'),
('SAÚDE'),
('LIMPEZA'),
('ASSINATURAS'),
('TRANSPORTE'),
('EDUCAÇÃO'),
('VESTUÁRIO'),
('VIAGENS');
