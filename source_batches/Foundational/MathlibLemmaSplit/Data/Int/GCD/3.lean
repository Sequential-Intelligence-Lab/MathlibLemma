import Mathlib

lemma Nat.gcdB_succ_right (x y : ℕ) :
    Nat.gcdB x (y.succ) = Nat.gcdB x y ∨ Nat.gcdB x (y.succ) = Nat.gcdA x y + Nat.gcdB x y := by
  sorry
