import Mathlib

lemma dotProduct_update_eq [Fintype m] [DecidableEq m] [NonUnitalNonAssocSemiring α]
    (v w : m → α) (i : m) (a : α) :
    (Function.update v i a) ⬝ᵥ w
      = v ⬝ᵥ w + (a - v i) * w i := by
  sorry
