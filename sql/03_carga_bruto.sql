-- Carrega os CSVs originais no schema bruto (rodar a partir da pasta projeto_olist)
-- TRUNCATE esvazia a tabela antes: o script pode rodar várias vezes sem duplicar
TRUNCATE bruto.pedidos;
\copy bruto.pedidos FROM '../data_set_olist/olist_orders_dataset.csv' WITH (FORMAT csv, HEADER true)

-- Clientes
TRUNCATE bruto.clientes;
\copy bruto.clientes FROM '../data_set_olist/olist_customers_dataset.csv' WITH (FORMAT csv, HEADER true)

-- geolocalização
TRUNCATE bruto.geolocalizacao;
\copy bruto.geolocalizacao FROM '../data_set_olist/olist_geolocation_dataset.csv' WITH (FORMAT csv, HEADER true)

-- Itens do pedido
TRUNCATE bruto.itens_pedido;
\copy bruto.itens_pedido FROM '../data_set_olist/olist_order_items_dataset.csv' WITH (FORMAT csv, HEADER true)

-- Pagamentos
TRUNCATE bruto.pagamentos;
\copy bruto.pagamentos FROM '../data_set_olist/olist_order_payments_dataset.csv' WITH (FORMAT csv, HEADER true)

-- Avaliações
TRUNCATE bruto.avaliacoes;
\copy bruto.avaliacoes FROM '../data_set_olist/olist_order_reviews_dataset.csv' WITH (FORMAT csv, HEADER true)

-- Produtos
TRUNCATE bruto.produtos;
\copy bruto.produtos FROM '../data_set_olist/olist_products_dataset.csv' WITH (FORMAT csv, HEADER true)

-- Vendedores
TRUNCATE bruto.vendedores;
\copy bruto.vendedores FROM '../data_set_olist/olist_sellers_dataset.csv' WITH (FORMAT csv, HEADER true)

-- Tradução de Categorias
TRUNCATE bruto.traducao_categorias;
\copy bruto.traducao_categorias FROM '../data_set_olist/product_category_name_translation.csv' WITH (FORMAT csv, HEADER true)