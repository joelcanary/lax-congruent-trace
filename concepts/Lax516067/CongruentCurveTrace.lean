import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic

/-!
---
title: What the trace of the congruent number curves is at each prime, without the rank
type: theorem
---
The congruent number curve of $n$ is $E_n : y^2 = x^3 - n^2 x$. For a prime $p$,
each $x \in \mathbb{F}_p$ contributes $1 + \chi(x^3 - n^2 x)$ affine points, where
$\chi$ is the quadratic character of $\mathbb{F}_p$ with $\chi(0) = 0$. This
concept defines

$$a_p(E_n) = -\sum_{x \in \mathbb{F}_p} \chi(x^3 - n^2 x),$$

which for $p \nmid 2n$ is the trace of Frobenius $p + 1 - \#E_n(\mathbb{F}_p)$. It is
the same definition as in the record lax-712553. Three statements about it:

1. **Vanishing at $p \equiv 3 \pmod 4$.** For every integer $n$ and every prime $p \equiv 3 \pmod 4$,
   $a_p(E_n) = 0$. For $p \nmid 2n$ this says $\#E_n(\mathbb{F}_p) = p + 1$: the curve
   is supersingular at $p$. The reason is that $x^3 - n^2 x$ is odd and $-1$ is a
   non-square modulo such $p$.
2. **The primes dividing $n$.** For every odd prime $p$ dividing $n$, the sum is
   $-\sum_x \chi(x^3) = -\sum_x \chi(x) = 0$. Here $E_n$ reduces to the singular
   curve $y^2 = x^3$, so this is a statement about the sum, not about a smooth curve.
3. **One magnitude for the whole family.** For every prime $p \nmid n$,
   $a_p(E_n)^2 = a_p(E_1)^2$: all the congruent number curves have the same
   $|a_p|$ at $p$, and only the sign, $\chi(n)$, depends on $n$.

Together they say what local arithmetic decides about these curves without touching
the rank: at half of all primes the trace is $0$ for every $n$, and at the others its
size does not depend on $n$. For example $E_1$ has rank $0$ and $E_6$ has rank $1$,
yet $|a_p(E_1)| = |a_p(E_6)|$ at every prime $p \ge 5$, so these numbers alone cannot
tell the ranks apart.
-/

namespace Lax516067.CongruentCurveTrace

/-- The trace of Frobenius of `E_n : y² = x³ − n² x` at the prime `p`, as the
character sum `−∑_x χ(x³ − n² x)`. -/
noncomputable def a_p (n : ℤ) (p : ℕ) [Fact p.Prime] : ℤ :=
  -∑ x : ZMod p, quadraticChar (ZMod p) (x ^ 3 - (n : ZMod p) ^ 2 * x)

/-- Vanishing at `p ≡ 3 (mod 4)`: `a_p(E_n) = 0` for every `n` and every prime `p ≡ 3 (mod 4)`. -/
axiom a_p_eq_zero_of_mod_four_eq_three (n : ℤ) (p : ℕ) [Fact p.Prime] (hp : p % 4 = 3) :
    a_p n p = 0

/-- At an odd prime dividing `n`, the character sum is zero. -/
axiom a_p_eq_zero_of_dvd (n : ℤ) (p : ℕ) [Fact p.Prime] (hp : p ≠ 2)
    (hn : (n : ZMod p) = 0) : a_p n p = 0

/-- All congruent number curves share `|a_p|` at every prime not dividing `n`. -/
axiom a_p_sq_eq_a_p_one_sq (n : ℤ) (p : ℕ) [Fact p.Prime] (hn : (n : ZMod p) ≠ 0) :
    a_p n p ^ 2 = a_p 1 p ^ 2

end Lax516067.CongruentCurveTrace
