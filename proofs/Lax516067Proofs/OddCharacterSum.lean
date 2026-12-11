import Mathlib.Tactic
import Lax516067.OddCharacterSum

namespace Lax516067Proofs.OddCharacterSum

/--
---
conclusion: Lax516067.OddCharacterSum.sum_quadraticChar_comp_eq_zero_of_odd
---
Reindex by `x ↦ −x` (`Equiv.neg`), use `f (−x) = −f x = (−1) · f x` and the
multiplicativity of `χ` to get `S = χ(−1) S`; with `χ(−1) = −1` this is `S = −S`.
-/
theorem sum_quadraticChar_comp_eq_zero_of_odd {F : Type*} [Field F] [Fintype F]
    [DecidableEq F] (hF : quadraticChar F (-1) = -1) {f : F → F} (hf : Function.Odd f) :
    ∑ x : F, quadraticChar F (f x) = 0 := by
  have h : ∑ x : F, quadraticChar F (f x)
      = quadraticChar F (-1) * ∑ x : F, quadraticChar F (f x) :=
    calc ∑ x : F, quadraticChar F (f x)
      _ = ∑ x : F, quadraticChar F (f (-x)) :=
          (Fintype.sum_equiv (Equiv.neg F) _ _ fun _ => rfl).symm
      _ = ∑ x : F, quadraticChar F (-1) * quadraticChar F (f x) :=
          Finset.sum_congr rfl fun x _ => by
            rw [hf x, show -f x = (-1) * f x by ring, map_mul]
      _ = quadraticChar F (-1) * ∑ x : F, quadraticChar F (f x) := (Finset.mul_sum ..).symm
  rw [hF] at h
  linarith

end Lax516067Proofs.OddCharacterSum
