import Mathlib

lemma diagonal_congr' {n α : Type _} [Zero α] [DecidableEq n] {d₁ d₂ : n → α}
    (h : ∀ i, d₁ i = d₂ i) : Matrix.diagonal d₁ = Matrix.diagonal d₂ := by
  ext i j
  by_cases hij : i = j
  · subst hij
    simp [h]
  · simp [hij]
