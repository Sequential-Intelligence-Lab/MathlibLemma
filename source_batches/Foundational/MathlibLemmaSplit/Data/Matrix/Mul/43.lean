import Mathlib

lemma vecMulVec_mulVec_eq_scalar [NonUnitalSemiring α] [Fintype m]
    (u v : m → α) (w : n → α) :
    u ᵥ* Matrix.vecMulVec v w =
      (u ⬝ᵥ v) • w := by
  sorry
