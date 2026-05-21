import Mathlib

lemma Nat.gcdB_mul_right_cancel (x y k : ℕ) (hk : k ≠ 0) :
    Nat.gcdB (x * k) (y * k) = Nat.gcdB x y := by
  sorry
