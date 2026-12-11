import Mathlib.Algebra.Group.EvenFunction
import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic

/-!
---
title: The quadratic character sum of an odd function vanishes when −1 is a non-square
type: theorem
---
Let $F$ be a finite field and $\chi$ its quadratic character, with $\chi(0) = 0$.
If $f : F \to F$ is odd, $f(-x) = -f(x)$, then reindexing the sum by the bijection
$x \mapsto -x$ and using that $\chi$ is multiplicative gives

$$\sum_{x \in F} \chi(f(x)) = \chi(-1) \sum_{x \in F} \chi(f(x)).$$

So if $-1$ is not a square in $F$, that is $\chi(-1) = -1$, the sum equals its own
negative and is $0$. Nothing about $f$ is used except that it is odd: the statement
is not specific to elliptic curves, and the curves of the second concept are one
instance of it.
-/

namespace Lax516067.OddCharacterSum

/-- Over a finite field in which `−1` is a non-square, the quadratic character sum
of any odd function is zero. -/
axiom sum_quadraticChar_comp_eq_zero_of_odd {F : Type*} [Field F] [Fintype F]
    [DecidableEq F] (hF : quadraticChar F (-1) = -1) {f : F → F} (hf : Function.Odd f) :
    ∑ x : F, quadraticChar F (f x) = 0

end Lax516067.OddCharacterSum
