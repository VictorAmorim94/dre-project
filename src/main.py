import os
from dotenv import load_dotenv
from utils import authenticate_sheets, get_bigquery_client, load_sheet_to_bigquery

def main():
    """
    Função principal para orquestrar o processo de ETL.
    """
    # 1. Carregar Variáveis de Ambiente
    load_dotenv()
    
    SERVICE_ACCOUNT_FILE = os.getenv("SERVICE_ACCOUNT_FILE")
    PROJECT_ID = os.getenv("PROJECT_ID")
    DATASET_ID = os.getenv("DATASET_ID")
    SHEET_ID = os.getenv("SHEET_ID")
    
    if not all([SERVICE_ACCOUNT_FILE, PROJECT_ID, DATASET_ID, SHEET_ID]):
        print("Erro: Variáveis de ambiente incompletas ou ausentes. Verifique seu arquivo .env.")
        return

    # 2. Autenticar Clientes
    print("Iniciando autenticação...")
    try:
        gspread_client = authenticate_sheets(SERVICE_ACCOUNT_FILE)
        bigquery_client = get_bigquery_client(SERVICE_ACCOUNT_FILE, PROJECT_ID)
        print("Autenticação bem-sucedida.")
    except Exception as e:
        print(f"Falha na Autenticação! Erro: {e}")
        return
    
    # 3. Executar o Carregamento
    load_sheet_to_bigquery(
        gspread_client, 
        bigquery_client, 
        SHEET_ID, 
        DATASET_ID
    )

if __name__ == "__main__":
    main()