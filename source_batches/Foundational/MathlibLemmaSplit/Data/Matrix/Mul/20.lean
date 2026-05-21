import Mathlib

lemma dotProduct_indicator_indicator [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (s : Finset m) (v w : m → α) :
    (fun i => s.indicator v i) ⬝ᵥ (fun i => s.indicator w i)
      = ∑ i in s, v i * w i := by
  sorry
