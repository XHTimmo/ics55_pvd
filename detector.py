"""Eight-range PVD. vsense is already divided by four outside the macro."""
from comparator import core
from circuit import Circuit
from regulator import mos

# CH32V103DS0 V1.0 table 3-4. Units: V at the external monitor input.
UP=(2.65,2.87,3.07,3.27,3.46,3.76,4.07,4.43)
DOWN=(2.50,2.70,2.89,3.08,3.27,3.55,3.84,4.18)


def design():
    c=Circuit('ics55_pvd','vdd g ref vsense en out s0 s1 s2 s3 s4 s5 s6 s7')
    # Local regeneration suppresses kickback before the ladder tap has settled.
    core(c,'vsense','threshold','vdd',strength=.7)
    # Reuse the local complementary decision to choose rising/falling taps.
    # out=1 indicates a healthy rail, so the lower threshold then applies.
    mos(c,'pickrise','threshold neg rise g','n',3,.5)
    mos(c,'pickfall','threshold out fall g','n',3,.5)
    taps={}
    for label,values in [('rise',UP),('fall',DOWN)]:
        for i,value in enumerate(values):
            # Offset each tap by the nominal comparator trip shift, referred
            # to the monitored rail. Keep the specified system hysteresis.
            tap = round(value + (-.012 if label=='rise' else .012),3)
            name=taps.setdefault(tap,label+str(i))
            mos(c,f'mux{label}{i}',f'{name} s{i} {label} g','n',2,.5)
    last,prev=0,'g'
    for i,(target,node) in enumerate(sorted(taps.items())+[(4.80,'ref')]):
        count=5 if i==0 else 1
        # ~720 um total. Correct the effective series end resistance per strip.
        length=round(((target-last)*150/count-.04)*200)/200
        c.string(f'ladder{i}',prev,node,'g',count,length)
        last,prev=target,node
    return c


if __name__=='__main__': design().write('views')
