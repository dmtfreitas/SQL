CREATE TABLE telefone (
    numero_telefone VARCHAR(255)
);

INSERT INTO telefone (numero_telefone) VALUE ('+55 (11) 98288-3471');
INSERT INTO telefone (numero_telefone) VALUE ('+55 (11) 97019-8034');
INSERT INTO telefone (numero_telefone) VALUE ('+55 (11) 95346-2396');

-- SUBSTRING()
SELECT
    numero_telefone,
    SUBSTRING(numero_telefone, 1, 3) AS codigo_area,
    SUBSTRING(numero_telefone, 5, 4) AS DDD
FROM telefone;