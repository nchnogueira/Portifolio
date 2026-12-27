import json
from pathlib import Path

for folder in ['docs/atlas-secas-rj/data']:
    if not Path(folder).exists():
        print(f'Ignorado (inexistente): {folder}')
        continue
    with open(f'{folder}/dates.json') as f:
        dates = json.load(f)
    with open(f'{folder}/spei_12.json') as f:
        s12 = json.load(f)
    with open(f'{folder}/forecast.json') as f:
        fc = json.load(f)
    print(f'=== {folder} ===')
    print(f'  dates: total={len(dates)}, primeiro={dates[0]}, set/2026={dates[548]}, ultimo={dates[-1]}')
    print(f'  spei_12: pixels={len(s12["pixels"])}, colunas={len(s12["pixels"][0])}, n_historical={s12.get("n_historical")}')
    print(f'  forecast: n_historical={fc.get("n_historical")}, n_forecast={fc.get("n_forecast")}')
