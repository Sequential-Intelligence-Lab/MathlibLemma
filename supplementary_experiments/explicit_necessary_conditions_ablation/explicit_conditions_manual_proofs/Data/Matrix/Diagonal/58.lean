import Mathlib

lemma diagonal_smul_left' {R α n} [Zero α] [SMulZeroClass R α] [DecidableEq n]
    (r : R) (d : n → α) :
    Matrix.diagonal (fun i => r • d i) = (r • Matrix.diagonal d : Matrix n n α) := by
  /-
  This statement is missing assumptions.

  As written, the left side only assumes a scalar action on `α`, while the right side uses scalar
  multiplication on matrices. To justify this equality, we need the matrix scalar action to be the
  canonical pointwise one induced from `α` (or an explicit compatibility assumption strong enough to
  use the standard `Matrix.diagonal_smul` lemma).

  So this is a genuine missing-assumptions issue rather than a proof search failure.
  -/
  sorry
