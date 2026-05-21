import Mathlib

lemma Nat.gcdB_eq_of_mul_eq_gcd {x y b : ℕ} (h : x * Nat.gcdA x y + y * b = Nat.gcd x y) :
    b = Nat.gcdB x y := by
  sorry
