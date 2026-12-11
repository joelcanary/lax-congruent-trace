import Mathlib.Tactic
import Lax516067.CongruentCurveTrace
import Lax516067Proofs.OddCharacterSum

namespace Lax516067Proofs.CongruentCurveTrace

open Lax516067.CongruentCurveTrace

private theorem quadraticChar_neg_one_of_mod_four_eq_three (p : ℕ) [Fact p.Prime]
    (hp : p % 4 = 3) : quadraticChar (ZMod p) (-1) = -1 := by
  have hF : ringChar (ZMod p) ≠ 2 := by rw [ZMod.ringChar_zmod_n]; omega
  rw [quadraticChar_neg_one hF, ZMod.card p, ZMod.χ₄_nat_three_mod_four hp]

private theorem quadraticChar_cube (p : ℕ) [Fact p.Prime] (x : ZMod p) :
    quadraticChar (ZMod p) (x ^ 3) = quadraticChar (ZMod p) x := by
  rw [show x ^ 3 = x * x * x by ring, map_mul, map_mul]
  rcases eq_or_ne x 0 with h | h
  · simp [h]
  · rcases quadraticChar_dichotomy h with h' | h' <;> rw [h'] <;> norm_num

/-- The substitution `x = n t` (the quadratic twist identity). -/
private theorem twist (n : ℤ) (p : ℕ) [Fact p.Prime] (hn : (n : ZMod p) ≠ 0) :
    a_p n p = quadraticChar (ZMod p) (n : ZMod p) * a_p 1 p := by
  have hcube : quadraticChar (ZMod p) ((n : ZMod p) ^ 3)
      = quadraticChar (ZMod p) (n : ZMod p) := quadraticChar_cube p _
  unfold a_p
  have hbij : ∑ x : ZMod p, quadraticChar (ZMod p) (x ^ 3 - (n : ZMod p) ^ 2 * x)
      = ∑ t : ZMod p, quadraticChar (ZMod p)
          (((n : ZMod p) * t) ^ 3 - (n : ZMod p) ^ 2 * ((n : ZMod p) * t)) :=
    (Equiv.sum_comp (Equiv.mulLeft₀ (n : ZMod p) hn)
      (fun x => quadraticChar (ZMod p) (x ^ 3 - (n : ZMod p) ^ 2 * x))).symm
  rw [hbij]
  have hstep : ∀ t : ZMod p,
      quadraticChar (ZMod p) (((n : ZMod p) * t) ^ 3 - (n : ZMod p) ^ 2 * ((n : ZMod p) * t))
        = quadraticChar (ZMod p) (n : ZMod p) * quadraticChar (ZMod p) (t ^ 3 - t) := by
    intro t
    have heq : ((n : ZMod p) * t) ^ 3 - (n : ZMod p) ^ 2 * ((n : ZMod p) * t)
        = (n : ZMod p) ^ 3 * (t ^ 3 - t) := by ring
    rw [heq, map_mul, hcube]
  simp_rw [hstep]
  rw [← Finset.mul_sum]
  ring

/--
---
conclusion: Lax516067.CongruentCurveTrace.a_p_eq_zero_of_mod_four_eq_three
---
`x³ − n²x` is odd and `χ(−1) = −1` for `p ≡ 3 (mod 4)` (Mathlib's `quadraticChar_neg_one`
with `ZMod.χ₄_nat_three_mod_four`), so the sum vanishes by the odd-function lemma.
-/
theorem a_p_eq_zero_of_mod_four_eq_three (n : ℤ) (p : ℕ) [Fact p.Prime] (hp : p % 4 = 3) :
    a_p n p = 0 := by
  rw [a_p, Lax516067Proofs.OddCharacterSum.sum_quadraticChar_comp_eq_zero_of_odd
      (quadraticChar_neg_one_of_mod_four_eq_three p hp) fun x => by ring, neg_zero]

/--
---
conclusion: Lax516067.CongruentCurveTrace.a_p_eq_zero_of_dvd
---
With `n = 0` in `ZMod p` the summand is `χ(x³) = χ(x)³ = χ(x)`, and the quadratic
character sums to zero over a field of odd characteristic (`quadraticChar_sum_zero`).
-/
theorem a_p_eq_zero_of_dvd (n : ℤ) (p : ℕ) [Fact p.Prime] (hp : p ≠ 2)
    (hn : (n : ZMod p) = 0) : a_p n p = 0 := by
  have hF : ringChar (ZMod p) ≠ 2 := by rw [ZMod.ringChar_zmod_n]; exact hp
  have h : ∀ x : ZMod p, quadraticChar (ZMod p) (x ^ 3 - (n : ZMod p) ^ 2 * x)
      = quadraticChar (ZMod p) x := by
    intro x
    rw [hn, show x ^ 3 - (0 : ZMod p) ^ 2 * x = x ^ 3 by ring, quadraticChar_cube]
  unfold a_p
  simp_rw [h]
  rw [quadraticChar_sum_zero hF, neg_zero]

/--
---
conclusion: Lax516067.CongruentCurveTrace.a_p_sq_eq_a_p_one_sq
---
By the twist identity `a_p(E_n) = χ(n) a_p(E_1)` (substitute `x = n t`) and
`χ(n)² = 1` for `n ≠ 0` in `ZMod p` (`quadraticChar_sq_one`).
-/
theorem a_p_sq_eq_a_p_one_sq (n : ℤ) (p : ℕ) [Fact p.Prime] (hn : (n : ZMod p) ≠ 0) :
    a_p n p ^ 2 = a_p 1 p ^ 2 := by
  rw [twist n p hn, mul_pow, quadraticChar_sq_one hn, one_mul]

end Lax516067Proofs.CongruentCurveTrace
