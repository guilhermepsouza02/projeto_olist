-- Avaliações: há pedidos com mais de uma avaliação?
SELECT COUNT(*) AS linhas,
       COUNT(DISTINCT order_id) AS pedidos_diferentes
FROM bruto.avaliacoes;

-- Quais pedidos têm mais de uma avaliação
SELECT order_id, COUNT(*) AS qtd_avaliacoes
FROM bruto.avaliacoes
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY qtd_avaliacoes DESC
LIMIT 10;