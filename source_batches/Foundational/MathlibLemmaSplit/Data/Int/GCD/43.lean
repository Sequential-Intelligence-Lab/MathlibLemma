import Mathlib

lemma Nat.gcdA_symm (x y : ℕ) :
    x * Nat.gcdA x y + y * Nat.gcdB x y =
    y * Nat.gcdA y x + x * Nat.gcdB y x := by
  sorry
