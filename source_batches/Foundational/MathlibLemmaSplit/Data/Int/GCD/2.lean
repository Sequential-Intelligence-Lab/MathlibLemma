import Mathlib

lemma Nat.gcdA_succ_left (x y : ℕ) :
    Nat.gcdA (x.succ) y = Nat.gcdA x y ∨ Nat.gcdA (x.succ) y = Nat.gcdA x y + Nat.gcdB x y := by
  sorry
