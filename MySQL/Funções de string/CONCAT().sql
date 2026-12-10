CREATE TABLE clientes (
    nome VARCHAR(255),
	sobrenome VARCHAR(255),
	cidade VARCHAR(255)
);

INSERT INTO clientes (nome, sobrenome) VALUES ('Demétrio', 'Oliveira');

-- CONCAT()
SELECT
    CONCAT(nome, ' ', sobrenome) AS nome_completo
FROM clientes;