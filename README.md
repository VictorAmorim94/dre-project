
📊 Automação da DRE com BigQuery, Python e Power BI

![Python](https://img.shields.io/badge/Python-3.10+-blue)
![BigQuery](https://img.shields.io/badge/BigQuery-GCP-informational?logo=googlecloud)
![Power BI](https://img.shields.io/badge/PowerBI-Business%20Intelligence-yellow?logo=powerbi)

📌 Sobre o Projeto

Este repositório contém um projeto de automação de DRE (Demonstração do Resultado do Exercício), centralizando dados dispersos e transformando-os em uma solução de Business Intelligence com:

- Google BigQuery
- Python (ETL automatizado)
- Power BI (modelagem, medidas DAX e dashboards)

🔐 Como Configurar Credenciais do Google (Passo a Passo Completo)
1. Acesse o Google Cloud
https://console.cloud.google.com/

2. Crie um Projeto

- Clique em Selecione um projeto
- Clique em Novo projeto
- Escolha um nome → Criar

3. Habilite as APIs necessárias 
```
No menu lateral em APIs e Serviços → Biblioteca
Habilite:
1 - Google Sheets API
2 - BigQuery API
3 - Drive API (opcional, mas recomendado)
```
4. Crie a Service Account
```
Menu lateral:

IAM e Administração → Contas de Serviço → Criar Conta

Nome: etl-service-account
Permissões:
1 - BigQuery Admin
2 - Editor
3 - Sheets Editor

Clique em Criar e Continuar
```
5. Baixar a chave JSON
```
Ainda na Service Account:

Clique nela

Aba Chaves

Adicionar chave → JSON

Baixe o arquivo → renomeie para:

credentials/service_account.json
!!!! (Não suba isso no GitHub!) !!!!
```
6. Compartilhe o Google Sheets com a Service Account
```
A service account tem um e-mail do tipo:

etl-service-account@SEU_PROJETO.iam.gserviceaccount.com

Vá no Google Sheets → Compartilhar → cole esse e-mail.
```

📥 Instalação do Projeto

1 - git clone https://github.com/seuusuario/dre-automation

2 - cd dre-automation

3 - pip install -r requirements.txt

4 - Crie seu arquivo .env:
```
PROJECT_ID=seu-projeto
DATASET_ID=dataset_destino
SHEET_ID=id_da_planilha
SERVICE_ACCOUNT_FILE=credentials/service_account.json
```
🚀 Execução
python main.py

📊 Resultado Final
Relatório : https://app.powerbi.com/view?r=eyJrIjoiMjY1NGMyZjctMzhhYS00NTNkLWIyNzYtMGZjNWM5ZGVlNDIxIiwidCI6IjI1M2FjZTc1LTJjNzMtNDA1My1hODg5LTliNDZiYTBiMWRhZiJ9
- DRE unificada
- Análises Vertical e Horizontal automaticamente
- KPIs como EBITDA, Receita Bruta e Resultado Operacional
- Dashboard interativo no Power BI
- Pipeline automatizado Sheets → BigQuery → Power BI
