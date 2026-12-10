CREATE TABLE produtos (
    nome_produto VARCHAR(255),
    descricao VARCHAR(255)
);

INSERT INTO produtos (descricao) VALUE (' notebook de alto DESEMPENHO para profissionais');
INSERT INTO produtos (descricao) VALUE ('smartphone com a melhor câmera do MERCADO ');
INSERT INTO produtos (descricao) VALUE (' Cafeteira rápida e eficiente para SEU café da manhã ');

-- TRIM(LOWER())
SELECT
    TRIM(LOWER(descricao)) AS descricao_formatada
FROM produtos;