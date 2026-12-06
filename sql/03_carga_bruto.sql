-- Carrega os CSVs originais no schema bruto (rodar a partir da pasta projeto_olist)
-- TRUNCATE esvazia a tabela antes: o script pode rodar várias vezes sem duplicar
TRUNCATE bruto.pedidos;
\copy bruto.pedidos FROM '../data_set_olist/olist_orders_dataset.csv' WITH (FORMAT csv, HEADER true)