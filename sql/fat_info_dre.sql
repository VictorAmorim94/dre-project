create or replace table dre-finance.financeiro_dre.FAT_INFO_DRE as  (
with pivot_mes_valores as (
select 
  codigo
  , descricao
  , valor
  , case 
      when mes = "janeiro"    then 1 
      when mes = "fevereiro"  then 2 
      when mes = "marco"      then 3 
      when mes = "abril"      then 4 
      when mes = "maio"       then 5 
      when mes = "junho"      then 6 
      when mes = "julho"      then 7 
      when mes = "agosto"     then 8 
      when mes = "setembro"   then 9 
      when mes = "outubro"    then 10 
      when mes = "novembro"   then 11 
      when mes = "dezembro"   then 12 
    end as int_nr_mes
  , mes as chr_ds_mes
  , ano as int_nr_ano
 from `dre-finance.stg_financeiro_dre.STG_FAT_INFO_DRE`
)
, fat_dre as (
select 
  codigo as chr_num_codigo
  , descricao as chr_ds_codigo
  , CAST(
    REPLACE(REPLACE(valor, '.', ''), ',', '.') AS NUMERIC
  ) as num_vl_lancamento
  , date(int_nr_ano, int_nr_mes,1) as dat_dt_competencia 
   from pivot_mes_valores
)  
select * from fat_dre 
 where fat_dre.num_vl_lancamento > 0

)