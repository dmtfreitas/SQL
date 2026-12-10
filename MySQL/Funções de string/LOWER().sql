CREATE TABLE clientes (
    nome VARCHAR(255),
	sobrenome VARCHAR(255),
	cidade VARCHAR(255)
);

INSERT INTO clientes (cidade) VALUE ('São PAULO');
INSERT INTO clientes (cidade) VALUE ('Rio de Janeiro');
INSERT INTO clientes (cidade) VALUE ('BELO Horizonte');

-- LOWER()
SELECT
    LOWER(cidade) AS cidade_padronizada
FROM clientes;