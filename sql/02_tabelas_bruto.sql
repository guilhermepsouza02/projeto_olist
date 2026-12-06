-- Tabela de pedidos, exatamente como no CSV (tudo TEXT)
CREATE TABLE IF NOT EXISTS bruto.pedidos (
    order_id TEXT,
    customer_id TEXT,
    order_status TEXT,
    order_purchase_timestamp TEXT,
    order_approved_at TEXT,
    order_delivered_carrier_date TEXT,
    order_delivered_customer_date TEXT,
    order_estimated_delivery_date TEXT
);

-- Geolocalização
CREATE TABLE IF NOT EXISTS bruto.geolocalizacao (
    geolocation_zip_code_prefix TEXT,
    geolocation_lat TEXT,
    geolocation_lng TEXT,
    geolocation_city TEXT,
    geolocation_state TEXT
);

-- Clientes
CREATE TABLE IF NOT EXISTS bruto.clientes (
    customer_id TEXT,
    customer_unique_id TEXT,
    customer_zip_code_prefix TEXT,
    customer_city TEXT,
    customer_state TEXT   
);

-- Pagamentos
CREATE TABLE IF NOT EXISTS bruto.pagamentos (
    order_id TEXT,
    payment_sequential TEXT,
    payment_type TEXT,
    payment_installments TEXT,
    payment_value TEXT
);

-- Itens do pedido
CREATE TABLE IF NOT EXISTS bruto.itens_pedido (
    order_id TEXT,
    order_item_id TEXT,
    product_id TEXT,
    seller_id TEXT,
    shipping_limit_date TEXT,
    price TEXT,
    freight_value TEXT
);

-- Avaliações
CREATE TABLE IF NOT EXISTS bruto.avaliacoes (
    review_id TEXT,
    order_id TEXT,
    review_score TEXT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TEXT,
    review_answer_timestamp TEXT
);

-- Produtos
CREATE TABLE IF NOT EXISTS bruto.produtos (
    product_id TEXT,
    product_category_name TEXT,
    product_name_lenght TEXT,
    product_description_lenght TEXT,
    product_photos_qty TEXT,
    product_weight_g TEXT,
    product_length_cm TEXT,
    product_height_cm TEXT,
    product_width_cm TEXT
);

-- Vendedores
CREATE TABLE IF NOT EXISTS bruto.vendedores (
    seller_id TEXT,
    seller_zip_code_prefix TEXT,
    seller_city TEXT,
    seller_state TEXT
);

-- Tradução de Categorias
CREATE TABLE IF NOT EXISTS bruto.traducao_categorias (
    product_category_name TEXT,
    product_category_name_english TEXT
);

