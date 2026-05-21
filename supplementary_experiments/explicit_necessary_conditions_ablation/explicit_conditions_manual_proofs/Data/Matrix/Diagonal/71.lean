import Mathlib

lemma diagonal_congr' {α : Type _} {n : Type _} [Zero α] [DecidableEq n]
    (d₁ d₂ : n → α)
    (h : d₁ = d₂) : Matrix.diagonal d₁ = Matrix.diagonal d₂ := by
  simpa [h]
