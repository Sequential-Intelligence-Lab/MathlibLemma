import Mathlib

lemma Nat.gcdA_eq_iff (x y : ℕ) (a : ℤ) :
    a = Nat.gcdA x y ↔ (Nat.gcd x y : ℤ) = x * a + y * Nat.gcdB x y := by
  sorry
