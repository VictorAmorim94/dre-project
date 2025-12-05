CREATE OR REPLACE TABLE dre-finance.stg_financeiro_dre.STG_FAT_INFO_DRE as (
SELECT 
  *, 2018 as ano
FROM `dre-finance.raw_financeiro_dre.RAW_2018`
UNPIVOT (
  valor FOR mes IN (
    janeiro,
    fevereiro,
    marco,
    abril,
    maio,
    junho,
    julho,
    agosto,
    setembro,
    outubro,
    novembro,
    dezembro
  )
)
union all 
SELECT 
  *, 2019 as ano
FROM `dre-finance.raw_financeiro_dre.RAW_2019`
UNPIVOT (
  valor FOR mes IN (
    janeiro,
    fevereiro,
    marco,
    abril,
    maio,
    junho,
    julho,
    agosto,
    setembro,
    outubro,
    novembro,
    dezembro
  )
)
union all
SELECT 
  *, 2020 as ano
FROM `dre-finance.raw_financeiro_dre.RAW_2020`
UNPIVOT (
  valor FOR mes IN (
    janeiro,
    fevereiro,
    marco,
    abril,
    maio,
    junho,
    julho,
    agosto,
    setembro,
    outubro,
    novembro,
    dezembro
  )
)
)