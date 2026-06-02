-- selectiona os clientes que possuem email cadastrado
SELECT *
FROM clientes
WHERE FlEmail = 1;
-- WHERE FlEmail != 0
-- WHERE FlEmail <> 0

-- selecione todas as transações de 50 pontos
SELECT *
FROM transacoes
WHERE QtdePontos = 50;

-- selecione os clientes com mais de 500 pontos
SELECT *
FROM clientes
WHERE QtdePontos > 500;

-- selecione os produtos que tem 'churn' no nome
SELECT *
FROM produtos
WHERE DescNomeProduto = 'Churn_10pp'
OR DescNomeProduto = 'Churn_2pp'
OR DescNomeProduto = 'Churn_5pp';

SELECT *
FROM produtos
WHERE DescNomeProduto IN ('Churn_10pp', 'Churn_2pp', 'Churn_5pp');

SELECT *
FROM produtos
WHERE DescNomeProduto LIKE '%churn%'; -- É MUITO CUSTOSO, NÃO RECOMENDADO PARA BASES GRANDES. O MELHOR É USAR =
-- IMPORTANTE ENTENDER A BASE. O MENOS CUSTOSO SERIA FAZER WHERE DescCategoriaProduto =  'churn_model'