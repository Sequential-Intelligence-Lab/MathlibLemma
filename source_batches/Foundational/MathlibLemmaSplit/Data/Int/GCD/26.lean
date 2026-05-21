import Mathlib

lemma Nat.gcdA_mul_gcd (x y : ℕ) :
    Nat.gcdA x y * Nat.gcd x y = (Nat.gcd x y).gcdA (x / Nat.gcd x y) := by
  sorry
