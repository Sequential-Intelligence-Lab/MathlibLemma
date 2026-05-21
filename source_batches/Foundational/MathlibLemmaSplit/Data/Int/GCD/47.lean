import Mathlib

lemma Nat.gcdB_smul {R} [Semiring R] (x y : ℕ) (r : R) :
    (r * (Nat.gcdB x y)) = (Nat.gcdB x y) * r := by
  sorry
