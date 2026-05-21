import Mathlib

lemma Nat.gcdB_eq_one_of_coprime_right {x y : ℕ} (h : Nat.Coprime x y) :
    Nat.gcdB x y ≡ Nat.gcdB 1 y [ZMOD x] := by
  sorry
