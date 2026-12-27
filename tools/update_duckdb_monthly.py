import os
import duckdb

db_path = os.environ.get("CHIRPS_DB_PATH", "data/db/chirps_rj.duckdb")
con = duckdb.connect(db_path)

print("Verificando estado anterior...")
print(con.execute("SELECT min(data_mes), max(data_mes), count(distinct data_mes), count(*) FROM prec_mensal_pixel").fetchall())

print("Atualizando prec_mensal_pixel para incluir todo o ano de 2026 presente em chirps...")
con.execute("DELETE FROM prec_mensal_pixel WHERE data_mes >= '2026-01-01'")

q_insert = """
INSERT INTO prec_mensal_pixel (lon, lat, data_mes, prec_mensal)
SELECT 
    lon, 
    lat, 
    date_trunc('month', data)::DATE as data_mes, 
    sum(prec) as prec_mensal
FROM chirps
WHERE data >= '2026-01-01'
GROUP BY lon, lat, date_trunc('month', data)
ORDER BY lon, lat, data_mes
"""
con.execute(q_insert)

print("Novo estado de prec_mensal_pixel:")
res = con.execute("SELECT min(data_mes), max(data_mes), count(distinct data_mes), count(*) FROM prec_mensal_pixel").fetchall()
print(res)

con.close()
print("DuckDB atualizado com sucesso!")
