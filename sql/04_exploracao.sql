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


-- Taxa de atraso por estado do cliente
SELECT
    c.customer_state AS estado,
    COUNT(p.atrasado) AS entregues,
    COUNT(*) FILTER (WHERE p.atrasado) AS atrasados,
    ROUND(100.0 * COUNT(*) FILTER (WHERE p.atrasado)
        / COUNT(p.atrasado), 1) AS taxa_atraso_pct
FROM tratado.pedidos p
JOIN bruto.clientes c ON c.customer_id = p.customer_id
WHERE p.atrasado IS NOT NULL
GROUP BY c.customer_state
ORDER BY taxa_atraso_pct DESC;

-- Taxa de atraso por estado (só estados com 500+ pedidos entregues)
SELECT
    c.customer_state                                AS estado,
    COUNT(p.atrasado)                               AS entregues,
    COUNT(*) FILTER (WHERE p.atrasado)              AS atrasados,
    ROUND(100.0 * COUNT(*) FILTER (WHERE p.atrasado)
          / COUNT(p.atrasado), 1)                   AS taxa_atraso_pct
FROM tratado.pedidos p
JOIN bruto.clientes c ON c.customer_id = p.customer_id
WHERE p.atrasado IS NOT NULL
GROUP BY c.customer_state
HAVING COUNT(p.atrasado) >= 500
ORDER BY taxa_atraso_pct DESC;

-- Pedidos que NÃO aparecem em itens (por status)
SELECT p.order_status, COUNT(*) AS pedidos
FROM tratado.pedidos p
LEFT JOIN tratado.frete_pedido f ON f.order_id = p.order_id
WHERE f.order_id IS NULL
GROUP BY p.order_status
ORDER BY pedidos DESC;

-- Prova: cada tabela tratada tem 1 linha por pedido?
SELECT 'pedidos' AS tabela, COUNT(*) AS linhas, COUNT(DISTINCT order_id) AS pedidos FROM tratado.pedidos
UNION ALL
SELECT 'avaliacoes', COUNT(*), COUNT(DISTINCT order_id) FROM tratado.avaliacoes_pedido
UNION ALL
SELECT 'frete', COUNT(*), COUNT(DISTINCT order_id) FROM tratado.frete_pedido;

-- Nota média de atraso por faixa de % de frete (pedidos entregues e avaliados)
SELECT
    CASE
        WHEN f.pct_frete <10 THEN  '1) até 10%'
        WHEN f.pct_frete <20 THEN  '2) 10 a 20%'
        WHEN f.pct_frete <30 THEN  '3) 20 a 30%'
        WHEN f.pct_frete <50 THEN  '4) 30 a 50%'
        WHEN f.pct_frete <100 THEN '5) 50 a 100%'
        WHEN f.pct_frete <200 THEN '6) 100 a 200%'
        ELSE                      '7) acima de 200%'
    END AS faixa_frete,
    COUNT(*) AS pedidos,
       ROUND(AVG(a.nota_media), 2) AS nota_media,
       ROUND(100.0 * COUNT(*) FILTER (WHERE p.atrasado)
            / COUNT(*), 1) AS taxa_atraso_pct
FROM tratado.pedidos p
JOIN tratado.frete_pedido f ON f.order_id=p.order_id
JOIN tratado.avaliacoes_pedido a ON a.order_id = p.order_id
WHERE p.atrasado IS NOT NULL
GROUP BY faixa_frete
ORDER BY faixa_frete;

-- O mesmo do anterior, porém com pedidos no prazo.
SELECT
    CASE
        WHEN f.pct_frete <10 THEN  '1) até 10%'
        WHEN f.pct_frete <20 THEN  '2) 10 a 20%'
        WHEN f.pct_frete <30 THEN  '3) 20 a 30%'
        WHEN f.pct_frete <50 THEN  '4) 30 a 50%'
        WHEN f.pct_frete <100 THEN '5) 50 a 100%'
        WHEN f.pct_frete <200 THEN '6) 100 a 200%'
        ELSE                      '7) acima de 200%'
    END AS faixa_frete,
    COUNT(*) AS pedidos,
       ROUND(AVG(a.nota_media), 2) AS nota_media,
       ROUND(100.0 * COUNT(*) FILTER (WHERE p.atrasado)
            / COUNT(*), 1) AS taxa_atraso_pct
FROM tratado.pedidos p
JOIN tratado.frete_pedido f ON f.order_id=p.order_id
JOIN tratado.avaliacoes_pedido a ON a.order_id = p.order_id
WHERE p.atrasado = FALSE -- só pedidos no prazo
GROUP BY faixa_frete
ORDER BY faixa_frete;
        