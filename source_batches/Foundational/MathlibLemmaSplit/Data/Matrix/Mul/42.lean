import Mathlib

lemma mulVec_vecMulVec_eq_scalar [NonUnitalSemiring α] [Fintype n]
    (u : m → α) (v w : n → α) :
    (Matrix.vecMulVec u v) *ᵥ w =
      MulOpposite.op (v ⬝ᵥ w) • u := by
  sorry
