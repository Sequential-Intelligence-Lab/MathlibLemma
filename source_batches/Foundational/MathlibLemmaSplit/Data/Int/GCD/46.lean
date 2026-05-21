import Mathlib

lemma Nat.gcdA_smul {R} [Semiring R] (x y : ℕ) (r : R) :
    (r * (Nat.gcdA x y)) = (Nat.gcdA x y) * r := by
  sorry
