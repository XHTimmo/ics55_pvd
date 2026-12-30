"""Measure all eight ranges in both directions, with real external divider resistors."""
import sys
from itertools import product
from detector import UP, DOWN, design
from monitor import BUILD, CORNERS, LIB, RC, crossings, extracted, report, run
from mismatch import local_models, draw

C=design()


def sweep(path,deck,corner='tt',v=3.3,t=27,ref=1.2,codes=range(8),chain=None,skew=0):
    # 1 mV/us on the monitored rail. Initialize every new selection below its
    # falling point. Change the one-hot word only with the comparator disabled.
    start=150 if chain else 10
    levels=[(0,2.3)]
    enables=[(0,0)]
    bits=[[(0,0)] for _ in range(8)]
    windows=[]
    for i in codes:
        low,high=DOWN[i]-.12,UP[i]+.12
        delta=round((high-low)*1000)
        a=start+40
        b=a+delta
        d=b+20+delta
        levels.extend([(start,low),(a,low),(b,high),(b+20,high),(d,low),(d+20,low)])
        enables.extend([(start+8,0),(start+9,v),(d+15,v),(d+16,0)])
        bits[i].extend([(start,0),(start+1,v),(d+18,v),(d+19,0)])
        windows.append((i,a,b,d))
        start=d+40
    def source(name,points):
        return f'V{name} {name} 0 pwl('+' '.join(f'{when}u {value}' for when,value in points)+')'
    signal=[source('mon',levels),source('ctrl',enables)]
    signal.extend(source('s'+str(i),b) if len(b)>1 else f'Vs{i} s{i} 0 0' for i,b in enumerate(bits))
    signal.extend([f'Rtop mon sense {30000*(1+skew)}','Rbot sense 0 10k',
                   'Vpower rail local 0','Xd local 0 ref sense ctrl out s0 s1 s2 s3 s4 s5 s6 s7 ics55_pvd',
                   'Cl out 0 100f'])
    if chain:
        signal.append(chain)
    else:
        signal.extend([f'Vdd rail 0 {v}',f'Vref ref 0 {ref}'])
    rows=run(path,deck,'\n'.join(signal),start,2,'v(mon) v(out) i(vpower) v(ref) v(sense)',corner,t,bool(chain))
    results=[]
    for i,a,b,d in windows:
        edges=crossings(rows,v,a-25,d+14)
        idle=max(abs(r[2]) for r in rows if d+22<r[0]<d+35)
        iq=max(r[3]*1e6 for r in rows if b+8<r[0]<b+18)
        reference=next(r[4] for r in rows if r[0]>=b)
        data=dict(corner=corner,vdd=v,temp_C=t,pls=i,reference_V=reference,rise_V='',fall_V='',
                  rise_error_mV='',fall_error_mV='',window_mV='',supply_uA=iq,failures='edges')
        if [e[0] for e in edges]==[True,False]:
            rise,fall=[e[2] for e in edges]
            err1,err2=(rise-UP[i])*1000,(fall-DOWN[i])*1000
            checks=dict(points=max(abs(err1),abs(err2))<=60,hysteresis=rise>fall,
                        disable=idle<.1*v,iq=0<iq<25)
            data.update(rise_V=rise,fall_V=fall,rise_error_mV=err1,fall_error_mV=err2,
                        window_mV=(rise-fall)*1000,failures=' '.join(k for k,p in checks.items() if not p))
        results.append(data)
    return results


if __name__=='__main__':
    target=sys.argv[1]
    if target=='pvt':
        cases=product(CORNERS,[3,3.3,3.6],[-40,27,125])
        report(target,lambda p:sweep('pvt/'+'_'.join(map(str,p)),C.cell().spice(),*p),cases)
    elif target=='mc':
        defs=local_models(LIB,C)
        report(target,lambda seed:[dict(seed=seed,**r) for r in sweep(f'mc/{seed}',draw(C,seed,defs))],range(1,65))
    elif target=='post':
        report(target,lambda rc:[dict(rc=rc,**r) for r in sweep('post/'+rc,extracted(rc))],RC)
    else: raise ValueError(target)
