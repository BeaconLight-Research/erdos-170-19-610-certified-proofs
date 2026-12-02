# Machine-Checked Certificates and Lean 4 Formalizations for Open Erdős Problems

Independently audited computational certificates, exact rational verifiers, and Lean 4 formalizations for open Erdős problems (#128, #170, #19, and #610). Each subdirectory is a self-contained archival snapshot with its manuscript (`paper.tex`, `paper.pdf`), verification record (`VERIFY.md`), SHA-256 manifest, and source code.

## Start Here — Human Verification Matrix

**Verification Coverage Summary:** **2 of 6** entries include complete Lean 4 formalizations (`0 sorry`): `erdos-610-lean4` (`Lean 4 + LaTeX PDF`) and `erdos-170-sparse-ruler` (`Lean 4 + Exact Verifier + LaTeX PDF`). The remaining **4 of 6** entries (`erdos-128-sparse-half`, `erdos-170-variational-24367`, `erdos-170-sub-290`, `erdos-19-n13`) use **`Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)`**.

Ranked by human verification speed, difficulty, and exact scope completed:

| Problem | Difficulty | Parts Completed (Full vs Partial) | Verification Coverage | Verification Method | Est. Human Audit | Zenodo DOI |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **#128** (Sparse Half of Triangle-Free Graphs, `2449/100000`) | High | Partial (Universal sparse-half bound $2449/100000 = 0.02449$ improving $491/20000 = 0.02455$ by $3/50000$, PLUS exact $1/50$ sharp bound on all weightings of Andrásfai $A_3$ and all two-pentagon mixtures; full $1/50$ conjecture open) | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | `python3 -I -S` (`50,487` leaves) + `--mutate` (exit `1`) + AST zero-float gate | ~20 min | [Release](https://github.com/idirectships/solved-conjectures/releases/tag/erdos-128-sparse-half-v1.0.0) |
| **#170** (Variational $I_*$, `2.436777`) | Medium | Partial (Unconditional two-sided exact bracket $2.434467256422 \le I_* \le 2.436776956562416\ldots$, gap $< 0.00231$; under Eriksson's $c^2 = I_*$, cuts 21.6% off remaining gap to Leech) | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | `python3 -I -S` + 5-mutant `--mutate` + AST gate (`2,000` cubic Bernstein checks + rational $\sin$ bound, ~4 s) | ~10 min | [24693372](https://doi.org/10.5281/zenodo.24693372) |
| **#610** (Clique Transversal) | Medium | Partial (Lean 4 sub-portion: $\sqrt{n}$ bound, triangle-free saving, Lemma 7 counterexample; full conjecture open) | `Lean 4 + LaTeX PDF` *(no Python/C++ script)* | Lean 4.33.1 + `leanchecker` (`19/19` decls, standard axioms only) | ~15 min | [24682042](https://doi.org/10.5281/zenodo.24682042) |
| **#170** (`2.917307` Milestone) | High | Partial (Asymptotic upper bound $\limsup F(N)^2/N \le 2.917307 < 73/25$; exact limit open) | `Lean 4 + Exact Verifier + LaTeX PDF` | `python3 -I -S` + `--mutate` (`2,700` Bernstein checks) + Lean 4.36.0 (`0 sorry · 0 native_decide`) | ~25 min | [24684277](https://doi.org/10.5281/zenodo.24684277) |
| **#170** (Sub-`2.90` Record) | Very High | Partial (Asymptotic upper bound $\le 2.898120045484704 < 2.90$ + exact single-arc LP infimum to $4\times 10^{-15}$; exact limit open) | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | `python3 -I -S` + dual `--mutate` + AST gate (zero floats/divisions) | ~35 min | [24685555](https://doi.org/10.5281/zenodo.24685555) |
| **#19** (EFL, $n = 13$) | Very High | Partial (Reduces $n = 13$ to max edge size $\le 4$ across $579\text{M}$ completions & $13\text{B}$ $\mathrm{PG}(2,3)$ refinements) | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | `python3 -I -S` + C++17 full replay (~6 min) | ~40 min | [24679328](https://doi.org/10.5281/zenodo.24679328) |

## Summary

| Problem | Directory | Result | Permanent Zenodo DOI | 1-Line Verification |
| :--- | :--- | :--- | :--- | :--- |
| **#128** (Sparse Half of Triangle-Free Graphs) | [`erdos-128-sparse-half/`](erdos-128-sparse-half/) | Certified universal bound $2449/100000 = 0.02449$ for every finite triangle-free graph (improving $491/20000 = 0.02455$ by $3/50000$ across `50,487` leaves), plus exact sharp $1/50$ bound on all weightings of the 8-vertex Andrásfai graph $A_3$ (`5,040` chains) and all convex mixtures of two uniform pentagons (`25,531` relations). | [erdos-128-sparse-half-v1.0.0](https://github.com/idirectships/solved-conjectures/releases/tag/erdos-128-sparse-half-v1.0.0) | `cd erdos-128-sparse-half && python3 -I -S hard_certificate_v2.py` |
| **#170** (Continuous Autocorrelation Variational Constant $I_*$) | [`erdos-170-variational-24367/`](erdos-170-variational-24367/) | Unconditional exact two-sided bracket $2.434467256422 \le I_* \le \frac{1559537252199946255651135943121}{640000000000000000000000000000} = 2.436776956562416\ldots$ (gap $< 0.002309700140$); conditional on Lluis Eriksson's variational equivalence $c^2 = I_*$ (`ARR-2026-10K61V251K9NX9NG`), improves `2.4374156320573504` to `2.436776956562416...` (cutting 21.6% off the remaining gap to Leech). | [10.5281/zenodo.24693372](https://doi.org/10.5281/zenodo.24693372) | `cd erdos-170-variational-24367 && python3 -I -S verify_erdos_170_variational.py` |
| **#170** (Sparse Rulers / Restricted Difference Bases) | [`erdos-170-sub-290/`](erdos-170-sub-290/) | Breaks the $2.90$ barrier: $\limsup_{N\to\infty} F(N)^2/N \le \frac{90566251421397}{31250000000000} = 2.898120045484704 < 2.90$; exact single-arc LP infimum pinned within $4 \times 10^{-15}$ (`761` outer box leaves + `7` short-arc parameter intervals). | [10.5281/zenodo.24685555](https://doi.org/10.5281/zenodo.24685555) | `cd erdos-170-sub-290 && python3 -I -S verify_erdos_170_v2.py` |
| **#170** (Earlier Milestone) | [`erdos-170-sparse-ruler/`](erdos-170-sparse-ruler/) | $\limsup_{N\to\infty} F(N)^2/N \le 2.917307 < 73/25$ via `2,700` exact integer Bernstein inequalities and Lean 4.36.0 rational threshold checks (`0 sorry`, `0 native_decide`). | [10.5281/zenodo.24684277](https://doi.org/10.5281/zenodo.24684277) | `cd erdos-170-sparse-ruler && python3 -I -S verify_erdos_170.py` |
| **#19** (Erdős–Faber–Lovász, $n = 13$) | [`erdos-19-n13/`](erdos-19-n13/) | Every $13$-vertex linear hypergraph with maximum edge size $\ge 5$ has chromatic index $\le 13$, reducing $n = 13$ to maximum edge size $\le 4$ (`579,284,315` canonical completions + `13,060,694,016` $\mathrm{PG}(2,3)$ refinements). | [10.5281/zenodo.24679328](https://doi.org/10.5281/zenodo.24679328) | `cd erdos-19-n13 && python3 -I -S verify_plane_indices.py` |
| **#610** (Clique Transversal Number, Lean 4) | [`erdos-610-lean4/`](erdos-610-lean4/) | Lean 4.33.1 formalization across 6 modules (`19/19` `leanchecker`-verified declarations using only standard axioms `[propext, Classical.choice, Quot.sound]`), including the all-graphs $\sqrt{n}$ bound, triangle-free logarithmic saving, conditional reductions, and a formal counterexample to Lemma 7. | [10.5281/zenodo.24682042](https://doi.org/10.5281/zenodo.24682042) | `cd erdos-610-lean4 && lake build && lake env leanchecker --verbose Erdos610` |

## Quick Verification

Run the bundled verification script from the repository root to execute the exact-arithmetic Python verifiers (in isolated mode `-I -S`, standard library only, zero floating-point operations) together with their `--mutate` negative controls and the archived plane-split certificate check for #19:

```sh
bash verify_all.sh
```

## Full Replays (C++ and Lean 4)

- **Erdős #19 (full C++17 + Python replay, ~6 min):**
  ```sh
  cd erdos-19-n13 && ./replay_overnight.sh
  ```
- **Erdős #170 earlier milestone (Lean 4.36.0):**
  ```sh
  cd erdos-170-sparse-ruler && lean Challenge/Basic.lean
  ```
- **Erdős #610 (Lean 4.33.1 + `leanchecker`):**
  ```sh
  cd erdos-610-lean4
  shasum -a 256 -c SHA256SUMS
  lake build
  lake env lean -DwarningAsError=true Erdos610.lean
  lake env leanchecker --verbose Erdos610
  ```

See each subdirectory's `VERIFY.md` for SHA-256 manifests, expected transcripts, and theorem locations.

---

## Quick Facts & Verification

| Field | Value |
|---|---|
| **MSC2020** | `05C35` (Extremal graph theory), `05C65` (Hypergraphs), `05C15` (Graph/hypergraph coloring), `11B13` (Additive bases), `68V20` (Formalization of mathematics) |
| **Target Problems** | Open Erdős problems `#128` (sparse half of triangle-free graphs), `#170` (sparse rulers / restricted difference bases & variational constant $I_*$), `#19` (Erdős–Faber–Lovász at $n=13$), and `#610` (clique transversal number) |
| **Established Bounds** | `#128`: $\beta(G) \le 2449/100000$ + exact $1/50$ on weighted $A_3$ and two-pentagon mixtures; `#170`: $\limsup F(N)^2/N \le 2.898120045484704 < 2.90$ and $2.434467256422 \le I_* \le 2.436776956562416\ldots$; `#19`: $n=13$ reduced to max edge size $\le 4$; `#610`: Lean 4.33.1 formalization of $\sqrt{n}$ bound, triangle-free saving, and Lemma 7 counterexample |
| **Scope Boundary** | All four problems are **partial-regime / sub-portion** results; the full conjectures (`#128` at $1/50$, `#170` exact limit, `#19` for $n=13$ with max edge size $\le 4$, and full `#610`) remain open |
| **Formal & Exact Verification** | Isolated stdlib Python (`python3 -I -S`, zero floats, `--mutate` negative controls), C++17 full replay (`#19`), and Lean 4.33.1 / 4.36.0 (`#610`, `#170`, `0 sorry`, `0 native_decide`, standard axioms `{propext, Classical.choice, Quot.sound}`) |
| **One-Command Check** | `bash verify_all.sh` |

---

## For Mathematicians & Referees — Independent Validation

Independent verification, certificate audits, and counterexample reports are welcomed.

- **Report issues or counterexamples:** Open a [GitHub Issue](https://github.com/BeaconLight-Research/erdos-170-19-610-certified-proofs/issues) or email **Drew Garman** at `dru@drewgarman.dev`.
- **2027 Lean 4 Preprints Hub:** [BeaconLight-Research/beaconlight-lean4-preprints-2027](https://github.com/BeaconLight-Research/beaconlight-lean4-preprints-2027)
- **Sibling Mathematical Repositories:**
  - [idirectships/solved-conjectures](https://github.com/idirectships/solved-conjectures) — Archival monorepo across 51 open-problem bundles
  - [BeaconLight-Research/alan-lew-conjecture-1-5](https://github.com/BeaconLight-Research/alan-lew-conjecture-1-5) — Alan Lew's Conjecture 1.5 (Lean 4.33.1 + 12 exact certificates)
  - [BeaconLight-Research/spectral-graph-and-simplicial-theorems](https://github.com/BeaconLight-Research/spectral-graph-and-simplicial-theorems) — Spectral graph, simplicial, and Steklov theorems
  - [BeaconLight-Research/general-relativity-black-hole-theorems](https://github.com/BeaconLight-Research/general-relativity-black-hole-theorems) — 15 black-hole theorems in mathematical general relativity
  - [BeaconLight-Research/quantum-mub10-ame84-and-borsuk4](https://github.com/BeaconLight-Research/quantum-mub10-ame84-and-borsuk4) — Discrete geometry (Borsuk $d=4,5,6$), quantum information (`AME(8,4)`, $\mathbb{C}^{10}$ MUBs), and $\mathrm{CAT}(0)$ tensor rank
