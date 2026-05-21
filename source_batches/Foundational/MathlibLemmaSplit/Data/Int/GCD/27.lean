import Mathlib

lemma Nat.gcdB_mul_gcd (x y : ℕ) :
    Nat.gcdB x y * Nat.gcd x y = (Nat.gcd x y).gcdB (y / Nat.gcd x y) := by
  sorry
