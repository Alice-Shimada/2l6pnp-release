# Complete Two-Loop Six-Point Nonplanar Massless Integrals

Canonical differential equations, minimal fixed-order and $S_6$-closed symbol alphabets, weight 1–4 symbols, and analytic/high-precision physical boundary values for the three nonplanar two-loop six-point massless Feynman integral families:

- **HB** — Heptagon-box (**223** UT master integrals, 141 sectors including top sector 511, 144 active letters)
- **HP** — Hexagon-pentagon (**426** UT master integrals, 204 sectors including top sector 511, 221 active letters)
- **DH** — Double-hexagon (**569** UT master integrals across all 230 proper sectors; top sector 511 excluded, 273 active letters)

Across all three families, this release delivers **1,218** uniform-transcendental (UT) master integrals, the minimal **438**-letter fixed-order alphabet and its **4,599**-letter $S_6$ closure (spanning **115** irreducible scalar square roots: 15 Källén, 10 $F_4$, and 90 $\Sigma_5$), complete weight 1–4 ordinary symbols for external ordering `123456` (11,057,735 weight-4 terms in total), and both exact generalized polylogarithm (GPL) and 50-digit numerical boundary values at the real Minkowski $2 \to 4$ physical anchor point $P_A$.

Every data file is a plain Wolfram Language expression (no `Association` wrappers and no opaque `Compress` payloads): load `.m` files directly with `Get[...]` and gzip-compressed `.m.gz` files with `Import[..., "Package"]`.

---

## Repository Structure

```text
.
├── HB/                              # Heptagon-box (223 masters, 144 letters)
│   ├── propagators.m
│   ├── UT_basis.m
│   ├── DE_letters.m
│   ├── DE_matrices.m
│   ├── symbols_w1.m
│   ├── symbols_w2.m
│   ├── symbols_w3.m
│   ├── symbols_w4.m.gz
│   ├── boundary_PA_analytic.m.gz
│   └── boundary_PA_numeric_50.m
├── HP/                              # Hexagon-pentagon (426 masters, 221 letters)
│   ├── propagators.m
│   ├── UT_basis.m
│   ├── DE_letters.m
│   ├── DE_matrices.m
│   ├── symbols_w1.m
│   ├── symbols_w2.m
│   ├── symbols_w3.m
│   ├── symbols_w4.m.gz
│   ├── boundary_PA_analytic.m.gz
│   └── boundary_PA_numeric_50.m
├── DH/                              # Double-hexagon (569 proper-sector masters, 273 letters)
│   ├── propagators.m
│   ├── UT_basis.m
│   ├── DE_letters.m
│   ├── DE_matrices.m
│   ├── symbols_w1.m
│   ├── symbols_w2.m
│   ├── symbols_w3.m
│   ├── symbols_w4.m.gz
│   ├── boundary_PA_analytic.m.gz
│   └── boundary_PA_numeric_50.m
├── kinematics/                      # Shared momentum-twistor chart and physical anchor P_A
│   ├── twistor_Z.m
│   └── PA_point.m
├── alphabet/                        # Shared 438 fixed-order, 115 roots, and 4,599 S6 alphabet
│   ├── letters_fixed.m
│   ├── definitions_fixed.m
│   ├── parity_fixed.m
│   ├── roots.m
│   ├── letters_S6.m
│   ├── definitions_S6.m
│   ├── parity_S6.m
│   ├── S6_generators.m
│   └── S6_seed_map.m
├── verify_release.wls               # Standalone Wolfram Language verification script
├── CITATION.cff
├── LICENSE
└── README.md
```

---

## Summary of Families and Data

| Family | Directory | Sectors | UT Masters ($N$) | Active Letters ($M$) | Nonzero DE Entries | Weight-4 Symbol Terms | Exact Symbol $\mathbb{Q}$-Ranks ($w=1\text{--}4$) |
|---|---|---:|---:|---:|---:|---:|---|
| Heptagon-box | `HB/` | 141 (incl. 511) | 223 | 144 | 4,067 | 1,290,326 | 12, 61, 174, 220 |
| Hexagon-pentagon | `HP/` | 204 (incl. 511) | 426 | 221 | 17,211 | 4,221,209 | 14, 84, 254, 387 |
| Double-hexagon | `DH/` | 230 (excl. 511) | 569 | 273 | 26,167 | 5,546,200 | 16, 104, 318, 515 |
| **Total** | | | **1,218** | **438 union** | **47,445** | **11,057,735** | |

---

## File Reference and `Get` Return Types

All expressions satisfy `FreeQ[expr, _Association] === True`.

### Per-family files (`<F>` = `HB`, `HP`, `DH`)

| File | Load Command | Return Type & Dimensions | Description |
|---|---|---|---|
| `<F>/propagators.m` | `Get[...]` | `List` of length `11` | `{D1, ..., D9, D10, D11}`: 9 physical propagators + 2 ISPs (matching Supplemental Material Table S1). |
| `<F>/UT_basis.m` | `Get[...]` | `List` of length `223` / `426` / `569` | Explicit UT master integrals `{{Gs[a1,...,a11], numerator}, ...}` in physical kinematics (`sp`, `Gram`, `Eps`, `prop`, `ep`). |
| `<F>/DE_letters.m` | `Get[...]` | `List` of length `144` / `221` / `273` | Ordered active letter labels (`W[...]` / `Wnp[...]`) appearing in the canonical DE, 1-to-1 with `DE_matrices.m`. |
| `<F>/DE_matrices.m` | `Get[...]` | `List` of `144` / `221` / `273` `SparseArray`s (`N × N`) | Exact rational constant matrices $R_\alpha^F$ in $\mathrm{d}J_F = \epsilon \bigl(\sum_\alpha R_\alpha^F \,\mathrm{d}\log L_\alpha\bigr) J_F$. |
| `<F>/symbols_w1.m` | `Get[...]` | `List` of length `N` | Weight-1 ordinary symbols in `S[i1]` (1-based index into the 438-letter fixed alphabet). |
| `<F>/symbols_w2.m` | `Get[...]` | `List` of length `N` | Weight-2 ordinary symbols in `S[i1, i2]`. |
| `<F>/symbols_w3.m` | `Get[...]` | `List` of length `N` | Weight-3 ordinary symbols in `S[i1, i2, i3]`. |
| `<F>/symbols_w4.m.gz` | `Import[..., "Package"]` | `List` of length `N` | Gzip-compressed weight-4 ordinary symbols in `S[i1, i2, i3, i4]`. |
| `<F>/boundary_PA_analytic.m.gz` | `Import[..., "Package"]` | 2D `List` of dims `N × 5` | Exact analytic GPL expressions at $P_A$: entry `[[i, w+1]]` is the $\epsilon^w$ ($w=0,\dots,4$) coefficient of master $i$. Column 1 gives exact rational weight-0 constants. |
| `<F>/boundary_PA_numeric_50.m` | `Get[...]` | 2D `List` of dims `N × 5` | 50-significant-digit complex boundary values at $P_A$ (exact integer `0` for vanishing entries); `[[i, w+1]]` matches `boundary_PA_analytic.m.gz`. |

### Shared kinematics (`kinematics/`)

| File | Load Command | Return Type | Description |
|---|---|---|---|
| `kinematics/twistor_Z.m` | `Get[...]` | `List` of 4 `Rule`s | `"Z"` (4×6 momentum-twistor matrix $Z(x_1,\dots,x_8)$), `"Momenta"` (6×4 outgoing four-momenta $p_1,\dots,p_6$), `"Invariants"` (exact conversion rules for all $s_{ij}$, $s_{ijk}$, $\mathrm{eps4}$, $\mathrm{tr}_+$, $\mathrm{tr}_-$), and `"SymbolDefinitions"`. |
| `kinematics/PA_point.m` | `Get[...]` | `List` of 8 `Rule`s | Real Minkowski $2\to 4$ physical anchor $P_A$: `"Momenta"`, `"TwistorCoordinates"` ($x_1,\dots,x_8$), `"TwistorZ"`, `"CyclicMandelstam"` (9 cyclic invariants), `"Mandelstam2"` (all 15 $s_{ij}$), `"Mandelstam3"` (10 independent $s_{ijk}$), `"Mandelstam3All"` (all 20 $s_{ijk}$), and `"Eps4"` (all 15 ordered $\mathrm{eps4}$, with $\mathrm{eps4}(1,2,3,4)=144000\,i$). |

### Shared alphabets (`alphabet/`)

| File | Load Command | Return Type | Description |
|---|---|---|---|
| `alphabet/letters_fixed.m` | `Get[...]` | `List` of 438 `Rule`s | Fixed-order minimal physical alphabet: `W[1..316]` (planar dlog space) followed by `Wnp[1..122]` (independent nonplanar directions). Position `k` ($1\le k\le 438$) corresponds directly to symbol slot `S[..., k, ...]`. |
| `alphabet/definitions_fixed.m` | `Get[...]` | `List` of 117 `Rule`/`RuleDelayed` | Auxiliary algebraic definitions used by `letters_fixed.m`. |
| `alphabet/parity_fixed.m` | `Get[...]` | `List` of 438 `Rule`s | Physical dlog parity (`+1` even: 313; `-1` odd: 125). |
| `alphabet/roots.m` | `Get[...]` | `List` of 115 `Rule`s | All 115 irreducible scalar square roots: `rKallen[1..15]`, `rF4[1..10]`, `rSigma[1..90]`. |
| `alphabet/letters_S6.m` | `Get[...]` | `List` of 4,599 `Rule`s | Complete $S_6$-closed alphabet `S6Letter[1..4599]` (2,799 planar-space + 1,800 outside-planar; 145 UT-prefactor orbits). |
| `alphabet/definitions_S6.m` | `Get[...]` | `List` of 489 `Rule`/`RuleDelayed` | Auxiliary seed definitions for `letters_S6.m`. |
| `alphabet/parity_S6.m` | `Get[...]` | `List` of 4,599 `Rule`s | Physical dlog parity on the $S_6$ alphabet (`+1` even: 3,285; `-1` odd: 1,314). |
| `alphabet/S6_generators.m` | `Get[...]` | `List` of 5 `SparseArray`s (`4599 × 4599`) | Exact rational generator matrices for the adjacent transpositions $(12),(23),(34),(45),(56)$ acting on row vectors as $v \mapsto v \cdot M[\sigma_k]$. |
| `alphabet/S6_seed_map.m` | `Get[...]` | `SparseArray` (`438 × 4599`) | Exact rational embedding $\mathrm{d}\log L_{\text{fixed}} = M_{\text{seed}} \cdot \mathrm{d}\log L_{S_6}$. |

---

## Conventions

- **Dimensional regularization**: Loop momenta are in $D = 4 - 2\epsilon$; external momenta $p_1,\dots,p_6$ are strictly four-dimensional, massless ($p_i^2 = 0$), and outgoing ($\sum_{i=1}^6 p_i = 0$) with Minkowski metric $\eta = \operatorname{diag}(+1,-1,-1,-1)$.
- **Normalization & prescription**: Boundary tables at $P_A$ include the standard $e^{2\gamma_E\epsilon}$ measure factor in the expansion $J_i(P_A,\epsilon) = \sum_{w=0}^4 \epsilon^w b_{i,w} + \mathcal{O}(\epsilon^5)$. Propagators carry Feynman $+i0$, so $\log(-s - i0) = \log|s| - i\pi\,\Theta(s)$. Endpoint radicals use principal values ($-\pi < \arg z \le \pi$).
- **Kinematics notation**: `sp[q]` $= q^2$, `sp[q, r]` $= q\cdot r$, `s[i, j]` $= (p_i+p_j)^2 = 2 p_i\cdot p_j$, `s[i, j, k]` $= (p_i+p_j+p_k)^2$, `Gram[A, B]` $= \det(2 A_i\cdot B_j)$, `eps4[i, j, k, l]` $= 4i\det(p_i, p_j, p_k, p_l)$, and `prop[k]` is the $k$-th squared propagator in `propagators.m`.
- **Canonical DE**: $\mathrm{d}J_F = \epsilon \Bigl(\sum_{\alpha=1}^{M_F} R_\alpha^F \,\mathrm{d}\log L_\alpha^F\Bigr) J_F$, where $L_\alpha^F$ is `DE_letters.m[[alpha]]` and $R_\alpha^F$ is `DE_matrices.m[[alpha]]`.
- **Symbols**: Symbols are expressed in `S[i1, ..., iw]` with $i_r \in \{1,\dots,438\}$ indexing `letters_fixed.m` (`1..316` $\leftrightarrow$ `W[1..316]`, `317..438` $\leftrightarrow$ `Wnp[1..122]`). The DE recurrence appends the letter index as the rightmost tensor slot.

---

## Quick Start in Mathematica

### 1. Load propagators, UT basis, canonical DE, and symbols

```wl
(* Example: Heptagon-box (replace "HB" by "HP" or "DH" for the other families) *)
props   = Get["HB/propagators.m"];
utBasis = Get["HB/UT_basis.m"];          (* Length 223 *)
letters = Get["HB/DE_letters.m"];        (* Length 144 *)
mats    = Get["HB/DE_matrices.m"];       (* 144 SparseArrays of size 223 x 223 *)
symW1   = Get["HB/symbols_w1.m"];
symW4   = Import["HB/symbols_w4.m.gz", "Package"];

(* Check weight-1 DE recurrence directly from weight-0 constants *)
fixedLetters = First /@ Get["alphabet/letters_fixed.m"];
idxMap = Dispatch[Thread[fixedLetters -> Range[438]]];
w0     = Import["HB/boundary_PA_analytic.m.gz", "Package"][[All, 1]];
symW1Check = Total[MapThread[(#1 . w0) S[#2] &, {mats, letters /. idxMap}]];
Expand[symW1 - symW1Check] === ConstantArray[0, 223]
(* True *)
```

### 2. Inspect the $S_6$ alphabet and verify Coxeter relations

```wl
gens = Get["alphabet/S6_generators.m"];  (* 5 SparseArrays of size 4599 x 4599 *)
id   = IdentityMatrix[4599, SparseArray];
AllTrue[Range[5], Length[SparseArray[gens[[#]] . gens[[#]] - id]["NonzeroValues"]] == 0 &]
(* True *)
```

### 3. Read and evaluate $P_A$ boundary values

The 50-digit numerical tables require only the Wolfram kernel:

```wl
bNum = Get["HB/boundary_PA_numeric_50.m"];   (* 223 x 5 *)
bNum[[18, 5]]                                (* Master 18, weight 4: -908.00128138373471324... *)
```

To evaluate exact analytic GPL entries numerically, install [`NumPolyLog.m`](https://github.com/munuxi/Multiple-Polylogarithm) (tested with SHA-256 `c76c7d55707dc882d0ddcc6bdbb6ca3ea7166bd5557caf7f2c530c2f4ddb602c`) on `$Path` and apply the family rule (`PAHB`ToNPL`, `PAHP`ToNPL`, or `PADH`ToNPL`):

```wl
Get["NumPolyLog.m"];
bAna = Import["HB/boundary_PA_analytic.m.gz", "Package"];  (* 223 x 5 *)
bNum = Get["HB/boundary_PA_numeric_50.m"];

(* Master 18, weight 4 (column w+1 = 5) *)
val = bAna[[18, 5]] /. PAHB`ToNPL[55];
{val, bNum[[18, 5]], Abs[val - bNum[[18, 5]]]/Max[1, Abs[bNum[[18, 5]]]]}
(* Relative difference < 10^-49 *)

(* Inspect an exact GPL formula directly (recommended for small/low-weight entries) *)
bAna[[18, 5]] /. PAHB`ToG
```

For `HP` and `DH`, replace the directory and context prefix (`PAHB` $\to$ `PAHP` or `PADH`).

---

## Verification

Run the standalone verification script from the repository root (tested with Wolfram Kernel 14.3.0 on Linux x86-64):

```bash
wolframscript -file verify_release.wls
```

To include live `NumPolyLog.m` evaluation checks of analytic GPL boundaries across all three families, set `NUMPOLYLOG_PATH` (or place `NumPolyLog.m` on `$Path`):

```bash
NUMPOLYLOG_PATH=/path/to/NumPolyLog.m wolframscript -file verify_release.wls
```

---

## Citation

If you use these results in your research, please cite:

```bibtex
@article{Liu:2026xxx,
  author        = {Liu, Yuanche and Matijasic, Antonela and Wu, Yu and Yang, Zihua and Zhang, Yang},
  title         = {Complete two-loop six-point nonplanar massless integrals},
  year          = {2026},
  eprint        = {XXXX.XXXXX},
  archivePrefix = {arXiv},
  primaryClass  = {hep-th}
}
```

See also [`CITATION.cff`](CITATION.cff).

## License

This dataset and accompanying scripts are released under the [MIT License](LICENSE).
