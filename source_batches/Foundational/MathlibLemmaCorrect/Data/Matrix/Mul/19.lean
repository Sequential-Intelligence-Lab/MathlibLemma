import Mathlib

lemma dotProduct_indicator [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (s : Finset m) (v w : m → α) :
    (fun i => s.indicator v i) ⬝ᵥ w
      = ∑ i in s, v i * w i := by
  sorry
