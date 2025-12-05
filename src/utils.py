import gspread
from oauth2client.service_account import ServiceAccountCredentials
from google.cloud import bigquery
import pandas as pd
import os

def authenticate_sheets(service_account_file: str) -> gspread.Client:
    """
    Autentica e retorna o cliente gspread.
    """
    creds = ServiceAccountCredentials.from_json_keyfile_name(service_account_file)
    return gspread.authorize(creds)

def get_bigquery_client(service_account_file: str, project_id: str) -> bigquery.Client:
    """
    Configura e retorna o cliente BigQuery.
    Define a variável de ambiente necessária para o BQ usar a credencial.
    """
    os.environ["GOOGLE_APPLICATION_CREDENTIALS"] = service_account_file
    return bigquery.Client(project=project_id)

# --- Função de Carregamento de Dados ---

def load_sheet_to_bigquery(
    gspread_client: gspread.Client, 
    bigquery_client: bigquery.Client, 
    sheet_id: str, 
    dataset_id: str
):
    """
    Abre a planilha, itera pelas abas e carrega cada uma para uma tabela no BigQuery.
    """
    try:
        sheet = gspread_client.open_by_key(sheet_id)
        print(f"Iniciando o carregamento da planilha '{sheet.title}' para o BigQuery...")
    except Exception as e:
        print(f"ERRO: Não foi possível abrir a planilha com ID {sheet_id}. {e}")
        return

    all_worksheets = sheet.worksheets() 

    for worksheet in all_worksheets:
        sheet_name = worksheet.title
        table_id = f"{dataset_id}.RAW_{sheet_name.replace(' ', '_').lower()}"
        print(f"\n-> Processando a aba: '{sheet_name}'...")
        
        try:
            data = worksheet.get_all_values()
            
            if not data or len(data) < 2: 
                print("  [AVISO] Aba vazia ou com apenas o cabeçalho. Pulando.")
                continue
                
            header = data[0]
            data_rows = data[1:]

            sanitized_header = []
            for col_name in header:
                # Substitui '/' e outros caracteres inválidos por '_'
                clean_name = col_name.replace('/', '_').replace('-', '_').replace(' ', '_')
                
                if clean_name.startswith('_'):
                    clean_name = 'col' + clean_name 
                
                sanitized_header.append(clean_name.lower()) # Conversão para minúsculas
        
        # Cria um DataFrame Pandas usando o cabeçalho limpo
            df = pd.DataFrame(data_rows, columns=sanitized_header)
            
            job_config = bigquery.LoadJobConfig(write_disposition="WRITE_TRUNCATE")

            job = bigquery_client.load_table_from_dataframe(
                df, table_id, job_config=job_config
            )  
            
            job.result()
            print(f" Dados carregados para a tabela: {table_id}")
            
        except Exception as e:
            print(f"FALHA ao processar a aba '{sheet_name}'. Erro: {e}")

    print("\nProcessamento BigQuery concluído para todas as abas!")