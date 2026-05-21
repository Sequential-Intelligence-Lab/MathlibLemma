import Mathlib

lemma diagonal_mul_diagonal [Semiring α] [DecidableEq n] (d₁ d₂ : n → α) :
    diagonal d₁ ⬝ diagonal d₂ = diagonal fun i => d₁ i * d₂ i := by
  sorry
