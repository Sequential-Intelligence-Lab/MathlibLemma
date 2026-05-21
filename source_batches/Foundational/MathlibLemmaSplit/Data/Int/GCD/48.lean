import Mathlib

lemma Nat.gcdA_eq_gcdA_mul_right (x y k : ℕ) (hk : Nat.Coprime k (Nat.gcd x y)) :
    Nat.gcdA (x * k) (y * k) = Nat.gcdA x y := by
  sorry
