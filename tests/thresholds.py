from pathlib import Path
from detector import UP, DOWN

actual=[tuple(map(int,line.split())) for line in Path('build/model.txt').read_text().splitlines()]
expected=[(i,round(u*1000),round(d*1000)) for i,(u,d) in enumerate(zip(UP,DOWN,strict=True))]
if actual!=expected: raise ValueError((actual,expected))
print('PASS all 16 nominal crossings in the millivolt model')
