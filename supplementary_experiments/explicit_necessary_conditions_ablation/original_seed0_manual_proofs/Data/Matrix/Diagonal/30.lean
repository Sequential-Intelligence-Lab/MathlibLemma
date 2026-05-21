import Mathlib

open Matrix

lemma diagonal_isHermitian_iff
    {α : Type _} [Semiring α] [Star α] [InvolutiveStar α]
    {n : Type _} [DecidableEq n]
    (d : n → α) :
    IsHermitian (diagonal d : Matrix n n α) ↔ ∀ i, star (d i) = d i := by
  /-
  The natural proof uses `Matrix.isHermitian_diagonal_iff`, but in this environment that lemma
  requires more structure on `α`, namely compatibility between `star` and addition
  (for example a `StarAddMonoid α` instance). The current statement only assumes
  `[Star α] [InvolutiveStar α] [Semiring α]`, so this is blocked by missing assumptions.
  -/
  sorry
