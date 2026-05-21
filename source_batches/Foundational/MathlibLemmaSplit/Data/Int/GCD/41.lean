import Mathlib

lemma Nat.gcdA_mul_right_cancel (x y k : ℕ) (hk : k ≠ 0) :
    Nat.gcdA (x * k) (y * k) = Nat.gcdA x y := by
  sorry
