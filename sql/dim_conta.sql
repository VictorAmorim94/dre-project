create or replace table dre-finance.financeiro_dre.DIM_CONTA as (
with base_full as (
  select *, 2018 as ano from `dre-finance.raw_financeiro_dre.RAW_2018`
  union all
  select *, 2019 as ano from `dre-finance.raw_financeiro_dre.RAW_2019`
  union all
  select *, 2020 as ano from `dre-finance.raw_financeiro_dre.RAW_2020`
)
, descricao_conta as (
select codigo
  , descricao as conta
  , case 
      when substring(codigo,0,5) = "03.01" then 1
      when substring(codigo,0,5) = "03.02" then 2
      when substring(codigo,0,5) = "03.03" then 3
      when substring(codigo,0,5) = "03.04" then 4
      when substring(codigo,0,5) = "03.05" then 5
      when substring(codigo,0,5) = "03.06" then 6
      when substring(codigo,0,5) = "03.07" then 7
      when substring(codigo,0,5) = "03.08" then 8
      when substring(codigo,0,5) = "03.09" then 9
      when substring(codigo,0,5) = "03.10" then 10
    else 11
  end as id_grupo from base_full
),ContasComPaiCalculado AS (
    SELECT
        codigo,
        conta,
        id_grupo,
        -- Calcula o código do pai/subgrupo removendo o último ponto e o que vier depois.
        REGEXP_REPLACE(codigo, r'\.[^\.]*$', '') AS codigo_pai
    FROM
        descricao_conta
)
SELECT
    t1.codigo as chr_cd_codigo,
    t1.conta AS chr_dsc_conta,
    t1.id_grupo as int_id_grupo,
    t1.codigo_pai as chr_cd_codigo_pai,
    t2.conta as chr_dsc_subgrupo1,
    if((CHARACTER_LENGTH(t1.codigo) - CHARACTER_LENGTH(REPLACE(t1.codigo, '.', '')) > 2),t1.conta,null) as chr_dsc_subgrupo2
FROM ContasComPaiCalculado AS t1
LEFT JOIN descricao_conta AS t2
  ON t2.codigo = t1.codigo_pai
group by  t1.codigo ,
    t1.conta ,
    t1.id_grupo ,
    t1.codigo_pai ,
    t2.conta ,
    if((CHARACTER_LENGTH(t1.codigo) - CHARACTER_LENGTH(REPLACE(t1.codigo, '.', '')) > 2),t1.conta,null)
)