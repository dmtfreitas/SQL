CREATE TABLE produtos (
    nome_produto VARCHAR(255),
    descricao VARCHAR(255)
);

INSERT INTO produtos (nome_produto) VALUE ('Notebook Profissional A1');
INSERT INTO produtos (nome_produto) VALUE ('Smartphone XYZ Pro');
INSERT INTO produtos (nome_produto) VALUE ('Cafeteira Elétrica Max');

-- LENGHT()
SELECT
    nome_produto,
    LENGTH(nome_produto) AS tamanho_nome
FROM produtos;