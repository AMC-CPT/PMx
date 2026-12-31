# Errata for the first edition

*한국어 설명은 [README.ko.md](README.ko.md) 에 있습니다.*

Kyun-Seop Bae, *Pharmacometrics with NONMEM and R* (『계량약리학 with NONMEM and
R』), first edition. Issued 2026-12-31.

"Ko p." is a page of the Korean edition and "En p." a page of the English
edition. Within each language the e-book, the paperback and the hardcover have
the same page numbers.

The corrections below will be made in the second edition. They concern the text
of Chapters 8 and 11 only. No code, control stream, output or figure in this
repository is affected, and everything in it is left exactly as printed in the
first edition.

| | What is corrected | Where |
|---|---|---|
| 1 | The curvature term of the FOCE-I and Laplacian objective functions | Sections 8.3 to 8.5 |
| 2 | The description of the linearization used by CWRES | Section 11.6 |

## 1. The curvature term of FOCE-I and the Laplacian (Chapter 8)

### What is wrong

The individual objective function of FOCE-I in Section 8.3 and the "exact
curvature term" of Section 8.4 leave out the derivative of the residual
variance $`V`$ with respect to $`\boldsymbol{\eta}`$. They are correct only when
the residual error is additive. The NONMEM results quoted in the book are
right; what is wrong is the formula given for what NONMEM computes, and the
numbers quoted from the R re-implementation (the R package `nmw` up to version
0.6.0 had the same omission).

### The FOCE-I objective function (Section 8.3; Ko p. 103, En p. 113)

Printed:

```math
O_i=q_i(\hat{\boldsymbol{\eta}}_i)+\log|\boldsymbol{\Omega}|
+\log\bigl|\boldsymbol{\Omega}^{-1}+\mathbf{G}_i^{\mathsf T}\operatorname{diag}(V_i)^{-1}\mathbf{G}_i\bigr|
```

Correct:

```math
O_i=q_i(\hat{\boldsymbol{\eta}}_i)+\log|\boldsymbol{\Omega}|
+\log\Bigl|\boldsymbol{\Omega}^{-1}+\sum_j\Bigl(\frac{1}{V_{ij}}
+\frac{V_{ij}'^{\,2}}{2V_{ij}^{2}}\Bigr)\mathbf{g}_{ij}\mathbf{g}_{ij}^{\mathsf T}\Bigr|,
\qquad V_{ij}'=\frac{\partial V_{ij}}{\partial F_{ij}}
```

Here $`\mathbf{g}_{ij}=\partial F_{ij}/\partial\boldsymbol{\eta}`$ is row $`j`$ of
$`\mathbf{G}_i`$. The third term is the curvature of $`\tfrac12 q_i`$ at the mode
with its expectation over the observations taken.

The item "**First-order Hessian.** The curvature term uses $`\mathbf{G}_i`$,
that is only the first derivative of $`F`$. The second derivative is discarded.
The Laplacian of the next section restores it" should read: **Expected
Hessian.** The curvature term is the Hessian of $`\tfrac12 q_i`$ with its
expectation taken. Terms proportional to the residual have expectation zero, so
the second derivative of $`F`$ disappears and only the first derivatives of
$`F`$ and $`V`$ remain. The Laplacian of the next section uses the Hessian
itself.

### The exact curvature term (Section 8.4; Ko pp. 103-104, En p. 114)

Printed: the contribution of each observation and the Laplacian Hessian are

```math
\frac{\mathbf{g}_{ij}\mathbf{g}_{ij}^{\mathsf T}-r_{ij}\,\mathbf{D}_{ij}}{V_{ij}},
\qquad
\mathbf{H}^{\text{sum}}_i=\boldsymbol{\Omega}^{-1}
+\sum_j\frac{\mathbf{g}_{ij}\mathbf{g}_{ij}^{\mathsf T}-r_{ij}\mathbf{D}_{ij}}{V_{ij}}
```

Correct, with $`r=Y-F`$, $`V'=\partial V/\partial F`$ and
$`V''=\partial^2V/\partial F^2`$:

```math
\mathbf{H}^{\text{sum}}_i=\boldsymbol{\Omega}^{-1}
+\sum_j\bigl(a_{2,ij}\,\mathbf{g}_{ij}\mathbf{g}_{ij}^{\mathsf T}+a_{1,ij}\,\mathbf{D}_{ij}\bigr)
```

```math
a_1=\frac12\Bigl(\frac{V'}{V}-\frac{2r}{V}-\frac{r^2V'}{V^2}\Bigr),
\qquad
a_2=\frac1V+\frac12\Bigl(\frac{V''}{V}-\frac{V'^2}{V^2}\Bigr)
+\frac{2rV'}{V^2}-\frac{r^2V''}{2V^2}+\frac{r^2V'^2}{V^3}
```

For an additive error $`a_1=-r/V`$ and $`a_2=1/V`$, which is the printed form.
The remark in parentheses about "the literal second derivative of
$`r_{ij}^2/V_{ij}`$" applies to that case.

Accordingly:

- "A single term separates FOCE-I from the Laplacian" should read: FOCE-I and
  the Laplacian differ in the curvature term. The Laplacian uses the Hessian
  itself where FOCE-I uses its expectation.
- "**FOCE-I is this with $`-\,r_{ij}\mathbf{D}_{ij}`$ omitted.**" should read:
  FOCE-I is this with $`a_1`$ and $`a_2`$ replaced by their expectations. Since
  $`E(r)=0`$ and $`E(r^2)=V`$, $`E(a_1)=0`$ and $`E(a_2)=1/V+V'^2/(2V^2)`$, and
  $`\mathbf{D}_{ij}`$ disappears.

### The comparison of the three methods (Section 8.5; Ko p. 104, En p. 115)

| | FO | FOCE-I | Laplacian |
|---|---|---|---|
| Curvature term uses, printed | none | $`\mathbf{G}`$ only | $`\mathbf{G}`$ and $`\mathbf{D}`$ |
| Curvature term uses, correct | none | $`\mathbf{G}`$ and $`V'`$ (expected Hessian) | $`\mathbf{G}`$, $`\mathbf{D}`$, $`V'`$ and $`V''`$ (exact Hessian) |

The sentence "the step from FOCE-I to the Laplacian restores one term,
$`-\,r_{ij}\mathbf{D}_{ij}/V_{ij}`$, to the Hessian" should read: the step from
FOCE-I to the Laplacian puts the Hessian itself back in place of its
expectation.

### Numerical agreement with an R re-implementation (Section 8.5; Ko p. 107, En p. 117)

| | R, printed | R, corrected | NONMEM |
|---|---:|---:|---:|
| OFV, FO | 57.32106 | 57.32106 | 57.321 |
| OFV, FOCE-I | 92.22 | 92.831 | 92.831 |
| OFV, Laplacian-I | 93.69 | 93.559 | 93.559 |
| $`K_a`$, Laplacian-I | 1.483 | 1.505 | 1.51 |
| Interindividual variance of $`K_a`$, Laplacian-I | 0.428 | 0.437 | 0.437 |

The corrected values were obtained with R 4.6.2 and `nmw` 0.6.1; the printed
ones are those of R 4.6.1 and `nmw` 0.6.0, as the box says. With the correction
the objective function values of FOCE-I and Laplacian-I agree with NONMEM to
printing precision, and the parameters agree to the third significant digit or
differ by one in it. The differences of 0.6 and 0.13 in the printed objective
function values came from the missing term, not from implementation detail.
The observation in the box that a different version of R moves $`K_a`$ and its
interindividual variance by about 1% was made with `nmw` 0.6.0.

## 2. The linearization used by CWRES (Chapter 11)

Section 11.6 (Ko p. 160, En p. 176) says that CWRES is "a marginal diagnostic
referenced to the population while still using the conditional linearization
FOCE-I actually minimizes". The last part should read: while still using the
linearization expanded at the same point (the EBE) as FOCE-I.

When the residual variance depends on $`\boldsymbol{\eta}`$, the objective
function that NONMEM minimizes with FOCE-I is not the extended least squares
objective of that linearization. For the theophylline data with the combined
error model (the example behind the numbers of Section 8.5), putting $`E(\mathbf{y})`$ and $`\mathbf{C}`$ of CWRES into the extended least
squares objective gives 88.19 at the final estimates, while the FOCE-I
objective function value is 92.83. The two coincide for an additive error. The
definition and the use of CWRES are not affected.

## A note on Appendix A

Appendix A (Ko p. 383, En p. 421) describes `nmw` 0.6.0. The reporting
functions used in Chapter 11 are the same in `nmw` 0.6.1. The estimation
functions of `nmw` 0.6.0 carry the omission described in section 1; it is
corrected in `nmw` 0.6.1.

## Reference

Wang Y. Derivation of various NONMEM estimation methods. *J Pharmacokinet
Pharmacodyn* 2007;34:575-593. Erratum 2008;35:249.
