### Tratamento de inconsistências na leitura da tabela `products`

Durante a validação da camada Bronze no Amazon Athena, foram identificados **94 registros inconsistentes entre os 49.688 produtos** do dataset Instacart.

O problema ocorreu porque alguns nomes de produtos continham vírgulas sem estarem delimitados por aspas, fazendo com que o `OpenCSVSerde` interpretasse incorretamente as colunas `product_name`, `aisle_id` e `department_id`.

**Solução implementada:**

Foi criada a tabela externa `products_regex`, utilizando o `RegexSerDe` do AWS Glue Data Catalog/Athena, com a seguinte expressão regular:

```sql
'input.regex' = '^([0-9]+),(.*),([0-9]+),([0-9]+)$'
```

Essa expressão permite identificar os campos numéricos nas extremidades do registro e preservar as vírgulas presentes no nome do produto.

**Resultado:** a nova configuração corrigiu a interpretação do CSV sem necessidade de modificar os arquivos originais armazenados no Amazon S3.

**Aprendizado:** a escolha adequada do SerDe é fundamental para garantir a integridade dos dados durante a leitura. A solução também permitiu preservar os dados brutos da camada Bronze, mantendo a rastreabilidade da origem.




CREATE EXTERNAL TABLE IF NOT EXISTS vendas.products (
    product_id STRING,
    product_name STRING,
    aisle_id STRING,
    department_id STRING
)
ROW FORMAT SERDE
    'org.apache.hadoop.hive.serde2.RegexSerDe'
WITH SERDEPROPERTIES (
    'input.regex' = '^([0-9]+),(.*),([0-9]+),([0-9]+)$'
)
STORED AS TEXTFILE
LOCATION 's3://vendas-478483354897-us-east-2-an/instacard_bruto/products/'
TBLPROPERTIES (
    'skip.header.line.count' = '1'
);
