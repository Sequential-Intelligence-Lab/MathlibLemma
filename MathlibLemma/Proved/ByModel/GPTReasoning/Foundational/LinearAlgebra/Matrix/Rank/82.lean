import Mathlib

open Matrix

lemma Matrix.rank_symm_eq_rank
    {R ι} [Field R] [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι R)
    (h : A.transpose = A) :
    A.rank = A.transpose.rank := by
  -- Rank is invariant under transpose, so the hypothesis `h` is not needed.
  simpa using (Matrix.rank_transpose (A := A)).symm