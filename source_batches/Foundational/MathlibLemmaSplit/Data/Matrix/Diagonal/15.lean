import Mathlib

lemma diag_diagonal_mul [Semiring α] [DecidableEq n] (d₁ d₂ : n → α) :
    diag (diagonal d₁ ⬝ diagonal d₂) = fun i => d₁ i * d₂ i := by
  sorry
