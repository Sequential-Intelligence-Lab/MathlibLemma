import Mathlib

lemma dotProduct_ite_support [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (v w : m → α) :
    v ⬝ᵥ w =
      ∑ i in (Finset.univ.filter fun i => v i ≠ 0 ∧ w i ≠ 0), v i * w i := by
  sorry
