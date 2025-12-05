
CREATE OR REPLACE TABLE dre-finance.financeiro_dre.DIM_GRUPO_DRE (
    id_cd_grupo INT64,
    chr_dsc_grupo STRING
);

INSERT INTO dre-finance.financeiro_dre.DIM_GRUPO_DRE (id_cd_grupo, chr_dsc_grupo)
VALUES
(1, '1 - Receita Bruta'),
(2, '2 - Deduções da receita bruta'),
(3, '3 - Receita Líquida'),
(4, '4 - Custos de produção'),
(5, '5 - Lucro bruto'),
(6, '6 - Despesas Operacionais'),
(7, '7 - EBITDA'),
(8, '8 - Resultado Financeiro'),
(9, '9 - EBIT'),
(10, '10 - Imposto de Renda / CSLL'),
(11, '11 - Lucro Líquido');