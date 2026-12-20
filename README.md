# Reduced models of the CabPK- and MCN1-elicited gastric mill rhythms with CCAP modulation

Code for the manuscript *Unmasking circuit degeneracy through neuromodulation: a dynamical systems analysis* (citation to be added).

The model describes the LG neuron of the crab gastric mill circuit, reduced to two separate 2-D models: one for the rhythm elicited by the neuropeptide CabPK (variables *V*<sub>L</sub>, *h*) and one for the rhythm elicited by the projection neuron MCN1 (variables *V*<sub>L</sub>, *s*). Int1 is at quasi-steady state, and the pyloric pacemaker AB neuron provides a periodic forcing input. The hormone CCAP is modeled as an additional modulator-activated inward current, *I*<sub>MI(ccap)</sub>.

## Contents

| File | Software | Used for |
|---|---|---|
| `octave/fig2_nullclines.m` | [GNU Octave](https://octave.org/) or MATLAB | Fig. 2: components of the *V*<sub>L</sub>-nullclines and the unforced nullclines |
| `xppaut/smallCCAP.ode` | [XPPAUT](https://sites.pitt.edu/~phase/bard/bardware/xpp/xpp.html) | Figs. 3–10: simulations and phase planes |

Figures were assembled in Inkscape. Parameter values are listed in Tables 1 and 2 of the manuscript.

## Running

**Octave/MATLAB:** run `fig2_nullclines` from the `octave` folder.

**XPPAUT:** `xppaut smallCCAP.ode`. Time is in ms, and the default run length is 100 s. The file opens with the CabPK-elicited rhythm and no CCAP. Change parameters in the Parameters window (or with `par` lines in the file) as listed below.

| Condition | Parameter settings |
|---|---|
| CabPK-elicited rhythm (default) | `gs=0`, `ge=0`, `glts=5.9`, `gmi=0.8` |
| MCN1-elicited rhythm | `gs=10.5`, `ge=0.3`, `glts=0`, `gmi=0` |
| CCAP, CabPK rhythm (Fig. 6) | `gccap=0.4` (50% of `gmi`) |
| CCAP, MCN1 rhythm (Fig. 8) | `gccap=0.8` |
| No pyloric input (Fig. 5) | `gP=0` |
| Maximally forced (*p* = 1) *V*<sub>L</sub>-nullcline | `gPf=1` (XPPAUT draws nullclines at *t* = 0, where the sinusoidal term is 0) |

### Figures

| Figure | Model | Settings |
|---|---|---|
| 3, 4 | CabPK and MCN1 | defaults above |
| 5 | CabPK | `gP=0` |
| 6 | CabPK | `gccap=0` vs. `gccap=0.4` |
| 7 | CabPK | `gccap` = 0.2, 0.4, 0.6, 0.8, 1.2, 1.6 (25–200% of `gmi`) |
| 8 | MCN1 | `gccap=0` vs. `gccap=0.8` |
| 9 | MCN1 | `gccap` = 0.2, 0.4, 0.6, 0.8, 1.2, 1.6 |
| 10 | MCN1 | `ge` = 0, 0.15, 0.3, 0.45, 0.6 (0–200% of default), each with `gccap=0` and `gccap=0.8` |

### Additional options in `smallCCAP.ode` (not used in the figures)

- `maxamp`, `ton`, `toff`: a current pulse injected into LG.
- `zoff=1`: makes the MCN1–LG electrical coupling voltage-independent.
- `IextL`, `IextI`: constant current injected into LG or Int1.

## License

MIT; see [LICENSE](LICENSE).

## Model correspondence

| Manuscript | Code |
|---|---|
| ḡ<sub>LTS</sub>, *v*<sub>lts</sub>, *k*<sub>lts</sub>, *v*<sub>T,h</sub> | `glts`, `vmlts`, `kmlts`, `vthrh` |
| τ<sub>LO,lts</sub>, τ<sub>HI,lts</sub> | `tauLOh`, `tauHIh` |
| ḡ<sub>MI,cabpk</sub>, *v*<sub>mi</sub>, *k*<sub>mi</sub> | `gmi`, `vmi`, `kmi` |
| ḡ<sub>s</sub>, *v*<sub>T,s</sub> | `gs`, `vthrs` (activation `vmis`, `kmis`) |
| τ<sub>LO,mcn1</sub>, τ<sub>HI,mcn1</sub> | `tauLOs`, `tauHIs` |
| ḡ<sub>elec</sub>, *E*<sub>elec</sub>, *v*<sub>z</sub>, *k*<sub>z</sub> | `ge`, `Ee`, `vz`, `kz` |
| ḡ<sub>MI,ccap</sub> | `gccap` (activation `vccap`, `kccap`) |
| ḡ<sub>P</sub>, *E*<sub>P</sub>, *per*, *dur*, *v*<sub>q</sub>, *k*<sub>q</sub> | `gP`, `EP`, `per`, `dur`, `vq`, `kq` |
| ḡ<sub>I→L</sub>, ḡ<sub>L→I</sub> | `gIL`, `gLI` |
