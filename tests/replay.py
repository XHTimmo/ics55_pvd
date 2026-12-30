"""Reconstruct 50% crossing times from measurements on the linear ramps."""
import csv
from pathlib import Path
from detector import UP, DOWN

with Path('reports/chain.csv').open() as f:
    rows=list(csv.DictReader(f))
if len(rows)!=144 or any(r['failures'] for r in rows):
    raise ValueError('Expected 144 clean edge pairs')
with Path('build/replay.txt').open('w') as f:
    for row in rows:
        i=int(row['pls'])
        span=round((UP[i]-DOWN[i]+.24)*1000)
        rise=(float(row['rise_V'])-DOWN[i]+.12)*1000
        fall=span+20+(UP[i]+.12-float(row['fall_V']))*1000
        if not 0<rise<span<fall<2*span+20: raise ValueError(row)
        print(i,round(rise*1000),round(fall*1000),file=f)
