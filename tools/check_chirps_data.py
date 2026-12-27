import os
import duckdb

db_path = os.environ.get("CHIRPS_DB_PATH", "data/db/chirps_rj.duckdb")
con = duckdb.connect(db_path, read_only=True)
print('--- Exemplo prec_mensal_pixel ---')
print(con.execute('SELECT * FROM prec_mensal_pixel LIMIT 3').fetchall())

print('--- Meses distintos em chirps para 2026 ---')
query = """
SELECT 
    strftime(data, '%Y-%m') as mes,
    count(distinct data) as dias,
    count(*) as total_registros
FROM chirps 
WHERE data >= '2026-01-01'
GROUP BY 1 
ORDER BY 1
"""
print(con.execute(query).fetchall())

con.close()
