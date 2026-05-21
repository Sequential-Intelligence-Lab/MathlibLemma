import Mathlib

lemma Nat.gcdA_eq_of_mul_eq_gcd {x y a : ℕ} (h : x * a + y * Nat.gcdB x y = Nat.gcd x y) :
    a = Nat.gcdA x y := by
  sorry
