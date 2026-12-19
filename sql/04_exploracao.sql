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

-- Quantos pedidos atrasaram?
select atrasado, count(*) as pedidos
from tratado.pedidos
group by atrasado;

-- Taxa de atraso (só pedidos com data de entrega)
SELECT
    COUNT(*) FILTER (WHERE atrasado)                 AS atrasados,
    COUNT(atrasado)                                  AS entregues,
    ROUND(100.0 * COUNT(*) FILTER (WHERE atrasado)
          / COUNT(atrasado), 1)                      AS taxa_atraso_pct
FROM tratado.pedidos;

SELECT *
FROM tratado.avaliacoes_pedido
ORDER BY qtd_avaliacoes DESC
LIMIT 10;

-- Nota média: Atrasados Vs no prazo
SELECT
    p.atrasado,
    COUNT(*) AS pedidos,
    ROUND(AVG(a.nota_media), 2) AS nota_media
FROM tratado.pedidos p
join tratado.avaliacoes_pedido a ON a.order_id = p.order_id
WHERE p.atrasado IS NOT NULL
GROUP BY p.atrasado;