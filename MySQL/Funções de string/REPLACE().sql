CREATE TABLE produtos (
    nome_produto VARCHAR(255),
    descricao VARCHAR(255)
);

INSERT INTO produtos (nome_produto) VALUE ('Notebook Profissional A1');
INSERT INTO produtos (nome_produto) VALUE ('Smartphone XYZ Pro');
INSERT INTO produtos (nome_produto) VALUE ('Cafeteira Elétrica Max');

-- REPLACE()
SELECT
    REPLACE(nome_produto, 'Notebook', 'Not') AS novo_nome
FROM produtos;