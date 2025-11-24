#
# SCRIPTS DE CARGA TEMPORAL PARA EL PROYECTO DE GRADUADOS
#

import pandas as pd
from sqlalchemy import create_engine, text

print("========== CARGA TEMPORAL INICIADA ==========\n")

# ------------------------------------------------------------
# 1. CONFIGURACIÓN DE CONEXIÓN
# ------------------------------------------------------------
DB_USER = "postgres"
DB_PASS = "postgres"
DB_HOST = "localhost"
DB_PORT = "5432"
DB_NAME = "graduados_2021"     # <-- usa tu BD final

engine = create_engine(f"postgresql+psycopg2://{DB_USER}:{DB_PASS}@{DB_HOST}:{DB_PORT}/{DB_NAME}")

print("✔ Conexión correcta a PostgreSQL\n")

# ------------------------------------------------------------
# 2. CARGAR EL ARCHIVO EXCEL ORIGINAL
# ------------------------------------------------------------
archivo_excel = r"C:\Users\sergi\Downloads\drive-download-20251122T050637Z-1-001\20252-et0155-rec12-grupo-X-00-dataset-original.xlsx"

df = pd.read_excel(archivo_excel, sheet_name="GRADUADOS 2021")

print("✔ Archivo Excel cargado correctamente")
print(f"✔ Columnas encontradas: {len(df.columns)}\n")

# ------------------------------------------------------------
# 3. LIMPIAR NOMBRES DE COLUMNAS A SNAKE_CASE
# ------------------------------------------------------------
def limpiar_nombre(col):
    col = col.strip().lower()
    col = col.replace(" ", "_")
    col = col.replace("(", "").replace(")", "")
    col = col.replace("ó","o").replace("á","a").replace("é","e").replace("í","i").replace("ú","u")
    col = col.replace("ñ","n")
    col = col.replace("/","_").replace("-","_")
    return col

df.columns = [limpiar_nombre(c) for c in df.columns]

print("✔ Nombres de columnas normalizados (snake_case)\n")

# ------------------------------------------------------------
# 4. CREAR TABLA TEMPORAL EN POSTGRESQL
# ------------------------------------------------------------
nombre_tabla = "tmp_graduados"

with engine.connect() as conn:
    conn.execute(text(f"DROP TABLE IF EXISTS public.{nombre_tabla};"))
    conn.commit()

column_defs = ",\n    ".join([f"{col} TEXT" for col in df.columns])
create_table_sql = f"""
CREATE TABLE public.{nombre_tabla} (
    id SERIAL PRIMARY KEY,
    {column_defs}
);
"""

with engine.connect() as conn:
    conn.execute(text(create_table_sql))
    conn.commit()

print(f"✔ Tabla temporal '{nombre_tabla}' creada correctamente\n")

# ------------------------------------------------------------
# 5. INSERTAR LOS DATOS
# ------------------------------------------------------------
print(f"✔ Insertando datos en '{nombre_tabla}' ...")

df.to_sql(nombre_tabla, engine, if_exists="append", index=False)

print(f"✔ Datos insertados correctamente en la tabla '{nombre_tabla}'.\n")

print("========== CARGA TEMPORAL TERMINADA ==========")
