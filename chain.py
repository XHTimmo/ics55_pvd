"""Drive the PVD ladder from BGR and VREF. The monitor input remains externally divided."""
from pathlib import Path
from pvd_screen import C,sweep
from monitor import report,RC
from refbench import CODES
from sim import mom_adapter


def view(name,rc):
    root=Path(__file__).resolve().parent if name=='pvd' else Path(__file__).resolve().parents[1]/('ics55_ecos_'+name)
    p=root/'views'/('ics55_'+name+'.sp') if rc=='sch' else root/'build/physical'/(rc+'.reduced.spice')
    return p.read_text().replace('\\$','zz').replace('$','zz').replace('mom_3t','bgr_mom')


def test(args):
    rc,corner,v,t,skew=args
    net=mom_adapter()+'\n'.join(view(name,rc) for name in ('bgr','vref','pvd'))
    code=CODES[corner]
    pins=' '.join('rail' if code&(1<<bit) else '0' for bit in range(5))
    chain=f'''Vdd rail 0 pwl(0 0 10u {v})
Vstart enable 0 pwl(0 0 110u 0 112u {v})
Xbgr rail 0 bg {pins} ics55_bgr
Cbg bg 0 1p
Xbuffer rail 0 bg enable ref ics55_vref
Cload ref 0 5p'''
    rows=sweep('chain/'+'_'.join(map(str,args)),net,corner,v,t,chain=chain,skew=skew)
    return [dict(rc=rc,trim=code,top_skew=skew,**r) for r in rows]


if __name__=='__main__':
    points=[('tt_tt_tt',3.3,27,0),('ss_ss_ss',3,-40,.001),('ff_ff_ff',3.6,125,-.001)]
    report('chain',test,[(rc,*p) for rc in ['sch',*RC] for p in points])
