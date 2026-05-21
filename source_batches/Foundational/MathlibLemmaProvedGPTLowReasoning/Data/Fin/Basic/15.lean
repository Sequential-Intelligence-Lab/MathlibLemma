import Mathlib

lemma Fin.eq_zero_or_eq_last {n : ℕ} (i : Fin (n + 1)) (h₀ : i ≤ 0) (h₁ : Fin.last n ≤ i) :
    i = 0 ∨ i = Fin.last n := by
  -- From `i ≤ 0` and `0 ≤ i`, we get `i = 0` by antisymmetry.
  have hi0 : i = 0 := le_antisymm h₀ (Fin.zero_le _)
  exact Or.inl hi0