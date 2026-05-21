import Mathlib

lemma Nat.gcdA_add_right (x y z : ℕ) :
    Nat.gcdA x (y + z * x) = Nat.gcdA x y + z * Nat.gcdB x y := by
  sorry
