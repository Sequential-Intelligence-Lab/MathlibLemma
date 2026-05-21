import Mathlib

lemma Nat.gcdA_eq_one_of_coprime_left {x y : ℕ} (h : Nat.Coprime x y) :
    Nat.gcdA x y ≡ Nat.gcdA x 1 [ZMOD y] := by
  sorry
