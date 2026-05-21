import Mathlib

lemma vecMul_pow [Semiring α] [Fintype n] [DecidableEq n]
    (A : Matrix n n α) (v : n → α) (k : ℕ) :
    v ᵥ* (A ^ k) =
      ∑ i in Finset.range (k.succ), (v ᵥ* (A ^ i)) := by
  sorry
