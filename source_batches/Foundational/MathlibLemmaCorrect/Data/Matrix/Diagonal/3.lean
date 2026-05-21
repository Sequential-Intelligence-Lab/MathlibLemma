import Mathlib

lemma diagonal_congr [Zero α] [DecidableEq n] {d₁ d₂ : n → α}
    (h : ∀ i, d₁ i = d₂ i) : diagonal d₁ = diagonal d₂ := by
  sorry
