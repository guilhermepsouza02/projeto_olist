-- Consolida itens por pedido (1 linha por pedido) para evitar duplicação.
-- no cruzamento com pedidos e avaliações
DROP TABLE IF EXISTS tratado.frete_pedido;

CREATE TABLE tratado.frete_pedido as
SELECT
    order_id,
    count(*) AS qtd_itens,
    SUM(price::numeric) AS valor_produtos,
    SUM(freight_value::numeric) AS valor_frete,
    ROUND(100 * SUM(freight_value::numeric)
        / SUM(price::numeric), 1) AS pct_frete
FROM bruto.itens_pedido
GROUP BY order_id;