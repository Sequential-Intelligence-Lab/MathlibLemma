import Mathlib

lemma Nat.exists_gcdB_eq_one_of_coprime (x y : ℕ) (h : Nat.Coprime x y) :
    ∃ b, x * Nat.gcdA x y + y * b = 1 := by
  sorry
