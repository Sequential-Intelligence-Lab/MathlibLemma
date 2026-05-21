import Mathlib

lemma dotProduct_restrict [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (s : Finset m) (v w : m → α) :
    (fun i => if i ∈ s then v i else 0) ⬝ᵥ
      (fun i => if i ∈ s then w i else 0)
      = ∑ i in s, v i * w i := by
  sorry
