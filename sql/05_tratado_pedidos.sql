-- Primeira tabela da camada tratado: pedidos com datas convertidas e flag de atraso
-- Regras: datas sem hora (decisão do projeto); atrasado = NULL quando não há data de entrega
DROP TABLE IF EXISTS tratado.pedidos;

CREATE TABLE tratado.pedidos AS
SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp::date      AS data_compra,
    order_approved_at::date             AS data_aprovacao,
    order_delivered_carrier_date::date  AS data_envio,
    order_delivered_customer_date::date AS data_entrega,
    order_estimated_delivery_date::date AS data_estimada,
    CASE
        WHEN order_delivered_customer_date IS NULL THEN NULL
        WHEN order_delivered_customer_date::date > order_estimated_delivery_date::date THEN TRUE
        ELSE FALSE
    END AS atrasado
FROM bruto.pedidos;