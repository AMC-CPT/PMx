# Pharmacometrics with NONMEM and R · Lean 4

[![Lean](https://github.com/AMC-CPT/PMx/actions/workflows/lean.yml/badge.svg)](https://github.com/AMC-CPT/PMx/actions/workflows/lean.yml) · [한국어](README.ko.md)

The proofs cover selected equations and model properties. They can be checked without R or NONMEM. They do not certify either program, fitted data or clinical use.

Open a chapter to see the Lean file for this book. Follow a theorem name to the first line of its proof in the [shared library](https://github.com/AMC-CPT/Lean/tree/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d). The 10 chapters refer to 25 distinct library theorems, counting each theorem once across chapters.

## Check the proofs

Install Elan, Git and Python 3.9 or later. If you already have this repository, start on the third line from its `Lean` directory.

```sh
git clone https://github.com/AMC-CPT/PMx.git
cd PMx/Lean
lake exe cache get
lake build
lake env python verify.py
```

Use `lake env python3 verify.py` if your Python command is `python3`. Open this directory in VS Code with the Lean 4 extension to inspect the proof steps.

`alias` gives a shared theorem a chapter-specific name. `lake build` compiles the examples as well. For each named theorem and alias, `verify.py` checks that any axioms used belong to the set `propext`, `Classical.choice` and `Quot.sound`.

## Proofs by chapter

| Chapter | Location | Topic | Shared proofs |
|---|---|---|---|
| [6](PMx/Chapter06.lean) | 6 | Time-order checks after all conversions return missing values | [`missing_times`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Time.lean#L16), [`all_parse_failed`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Time.lean#L21), [`reversal_control`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Time.lean#L31) |
| [8](PMx/Chapter08.lean) | 8.1–8.3 | Individual concentrations and combined error | [`concentration_parameterization`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L92), [`individual_positive`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L13), [`proportional_error`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L15), [`combined_error`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Likelihood.lean#L122) |
| [8](PMx/Chapter08.lean) | 8.5–8.8 | Concentration and rate sensitivities, with mixed derivatives under C² smoothness | [`concentration_sensitivity`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L18), [`bateman_solution`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L75), [`bateman_equal`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PK.lean#L84), [`rate_sensitivities`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L24), [`clairaut_C2`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Calculus.lean#L36) |
| [11](PMx/Chapter11.lean) | 11.1 | Residual algebra | [`proportional_error`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L15) |
| [13](PMx/Chapter13.lean) | 13 | Bounds of the corrected permutation p-value only | [`permutation_p_bounds`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L141) |
| [16](PMx/Chapter16.lean) | 16.1–16.2 | Variability factors and mixture bounds | [`variability_factors`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L35), [`mixture_bounds`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L38) |
| [17](PMx/Chapter17.lean) | 17.1–17.2 | Inhibitory effect, NRS range and ordered cumulative probabilities | [`inhibitory_half`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/Foundations.lean#L137), [`nrs_range`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L42), [`logistic_order`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L45) |
| [18](PMx/Chapter18.lean) | 18.1 | Time-varying turnover and the zero-input equilibrium | [`turnover`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L53), [`turnover_baseline`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L65) |
| [20](PMx/Chapter20.lean) | 20.1–20.3 | Survival, censoring and Poisson log mass | [`survival_model`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L78), [`censoring_likelihood`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L88), [`poisson_logpmf`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L92) |
| [21](PMx/Chapter21.lean) | 21.1 | Half maturation at the reference weight | [`maturation_half`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L105) |
| [22](PMx/Chapter22.lean) | 22.2 | Symmetry of the FO information contribution | [`fim_symmetric`](https://github.com/AMC-CPT/Lean/blob/5812d6e5039ddcb79daf1275c6e63e57c01bfc1d/Series/PMx.lean#L152) |
