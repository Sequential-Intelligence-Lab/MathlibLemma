import Mathlib

lemma Nat.gcdB_add_left (x y z : ℕ) :
    Nat.gcdB (x + z * y) y = Nat.gcdB x y + z * Nat.gcdA x y := by
  sorry
