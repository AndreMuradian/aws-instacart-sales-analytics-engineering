-- OBSERVAÇÃO:
-- A tabela original foi criada manualmente pelo
-- AWS Glue Data Catalog em 23/11/2026.
-- Este SQL documenta uma forma de reproduzir sua estrutura.

CREATE EXTERNAL TABLE vendas.orders (
    order_id BIGINT,
    user_id BIGINT,
    eval_set STRING,
    order_number INT,
    order_dow INT,
    order_hour_of_day INT,
    days_since_prior_order STRING
)
ROW FORMAT SERDE
    'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES (
    'separatorChar' = ',',
    'quoteChar' = '"'
)
STORED AS TEXTFILE
LOCATION 's3://vendas-478483354897-us-east-2-an/instacard_bruto/orders/'
TBLPROPERTIES (
    'skip.header.line.count' = '1',
    'classification' = 'csv'
);
