CREATE TABLE categorias_produto (
    nome_categoria VARCHAR(255)
);

INSERT INTO categorias_produto (nome_categoria) VALUE (' Eletrônicos');
INSERT INTO categorias_produto (nome_categoria) VALUE ('Telefonia ');
INSERT INTO categorias_produto (nome_categoria) VALUE (' Eletrodomésticos ');

-- TRIM()
SELECT
    TRIM(nome_categoria) AS categoria_limpa
FROM categorias_produto;