import Mathlib

lemma mulVec_pow [Semiring α] [Fintype n] [DecidableEq n]
    (A : Matrix n n α) (v : n → α) (k : ℕ) :
    (A ^ k) *ᵥ v =
      ∑ i in Finset.range (k.succ), ((A ^ i) *ᵥ v) := by
  sorry
