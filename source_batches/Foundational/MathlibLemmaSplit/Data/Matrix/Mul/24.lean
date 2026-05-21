import Mathlib

lemma dotProduct_basis_fun_apply [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (i : m) (v : m → α) :
    v ⬝ᵥ (Pi.single i 1 : m → α) = v i := by
  sorry
