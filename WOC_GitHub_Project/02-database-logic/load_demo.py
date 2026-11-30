import csv, sqlite3
from pathlib import Path
here=Path(__file__).resolve().parent
con=sqlite3.connect(':memory:')
con.executescript((here/'schema.sql').read_text())
with (here.parent/'01-tableau-strategy'/'woc_track_g_marketing.csv').open(newline='') as f:
    for r in csv.DictReader(f):
        con.execute('INSERT INTO ad_performance VALUES (?,?,?,?,?,?,?,?)',(r['Ad_ID'],r['Date'],r['Campaign_Name'],r['Channel'],float(r['Spend']),int(r['Clicks']),int(r['Conversions']),float(r['Revenue_Generated'])))
for row in con.execute('SELECT * FROM channel_performance ORDER BY roas DESC'): print(row)
print('No verified customer purchase data supplied.')
