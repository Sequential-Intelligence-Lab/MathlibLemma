import Mathlib

lemma dotProduct_apply_basis_fun [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (i : m) (v : m → α) :
    (Pi.single i 1 : m → α) ⬝ᵥ v = v i := by
  sorry
