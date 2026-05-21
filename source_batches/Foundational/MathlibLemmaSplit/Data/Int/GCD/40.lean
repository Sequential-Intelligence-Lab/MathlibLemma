import Mathlib

lemma Nat.gcdB_eq_iff (x y : ℕ) (b : ℤ) :
    b = Nat.gcdB x y ↔ (Nat.gcd x y : ℤ) = x * Nat.gcdA x y + y * b := by
  sorry
