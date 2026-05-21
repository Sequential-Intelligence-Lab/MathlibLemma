import Mathlib

lemma Nat.gcdB_eq_gcdB_mul_right (x y k : ℕ) (hk : Nat.Coprime k (Nat.gcd x y)) :
    Nat.gcdB (x * k) (y * k) = Nat.gcdB x y := by
  sorry
