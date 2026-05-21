import Mathlib

lemma diagonal_smul_left
    [Zero α] [SMulZeroClass R α] [SMul R α] [DecidableEq n]
    [SMul R (Matrix n n α)]
    (r : R) (d : n → α) :
    Matrix.diagonal (fun i => r • d i) = (r : R) • Matrix.diagonal d := by
  /-
  This statement is missing a compatibility assumption.

  As written, `[SMul R (Matrix n n α)]` is an arbitrary scalar action on matrices. The conclusion
  only follows when the scalar action on `Matrix n n α` is the canonical pointwise one induced
  from the scalar action on `α` (equivalently, when one can use `Matrix.diagonal_smul`).

  So this looks like a genuine missing-assumptions issue rather than a proof search failure.
  -/
  sorry
