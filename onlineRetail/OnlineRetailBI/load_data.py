
import pandas as pd
from pathlib import Path
from sqlalchemy import create_engine, text, URL
from getpass import getpass

print("=== ONLINE RETAIL ELT ===")

# 1. Extraction Excel
excel_file = Path(__file__).parent / "Online Retail.xlsx"

if not excel_file.exists():
    raise FileNotFoundError(
        "Online Retail.xlsx introuvable dans le dossier du projet."
    )

print("Lecture du fichier Excel...")
df = pd.read_excel(excel_file)

print("Lignes :", len(df))
print("Colonnes :", list(df.columns))

# 2. Préparation des noms de colonnes
df.columns = [
    "invoice_no",
    "stock_code",
    "description",
    "quantity",
    "invoice_date",
    "unit_price",
    "customer_id",
    "country"
]

# 3. Connexion PostgreSQL
password = getpass("Mot de passe PostgreSQL : ")

url = URL.create(
    drivername="postgresql+psycopg2",
    username="postgres",
    password=password,
    host="localhost",
    port=5433,
    database="online_retail_dw"
)

engine = create_engine(url)

try:
    # 4. Création du schéma RAW
    with engine.begin() as connection:
        connection.execute(
            text("CREATE SCHEMA IF NOT EXISTS raw")
        )

    # 5. Chargement des données
    print("Chargement dans PostgreSQL...")

    # Vérifier si la table existe
    with engine.connect() as connection:
        table_exists = connection.execute(
            text("""
                SELECT EXISTS (
                    SELECT 1
                    FROM information_schema.tables
                    WHERE table_schema = 'raw'
                    AND table_name = 'raw_online_retail'
                )
            """)
        ).scalar()

    if table_exists:
        # Vider les anciennes données sans supprimer la table
        with engine.begin() as connection:
            connection.execute(
                text("DELETE FROM raw.raw_online_retail")
            )

        # Ajouter les nouvelles données
        df.to_sql(
            name="raw_online_retail",
            con=engine,
            schema="raw",
            if_exists="append",
            index=False,
            chunksize=5000,
            method="multi"
        )

    else:
        # Première création de la table
        df.to_sql(
            name="raw_online_retail",
            con=engine,
            schema="raw",
            if_exists="fail",
            index=False,
            chunksize=5000,
            method="multi"
        )

    # 6. Vérification
    with engine.connect() as connection:
        total = connection.execute(
            text("SELECT COUNT(*) FROM raw.raw_online_retail")
        ).scalar()

    print("Nombre de lignes chargées :", total)

    if total != len(df):
        raise ValueError("Le nombre de lignes chargées est incorrect.")

    print("ETL terminé avec succès !")

finally:
    engine.dispose()
