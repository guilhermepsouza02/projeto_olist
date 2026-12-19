-- Avaliações consolidadas: uma linha por pedido
-- Regra: pedido com mais de uma avaliação fica com a média das notas.
DROP TABLE IF EXISTS tratado.avaliacoes_pedido;

CREATE TABLE tratado.avaliacoes_pedido AS
SELECT
    order_id,
    AVG(review_score::int) AS nota_media,
    COUNT(*) AS qtd_avaliacoes
FROM bruto.avaliacoes
GROUP BY order_id;