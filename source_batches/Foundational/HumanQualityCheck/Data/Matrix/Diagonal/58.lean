import Mathlib


lemma diagonal_smul_left0
    [Zero α] [SMulZeroClass R α] [DecidableEq n]
    (r : R) (d : n → α) :
    Matrix.diagonal (fun i => r • d i) = (r : R) • Matrix.diagonal d := by
  simpa [Pi.smul_def] using (Matrix.diagonal_smul (n := n) (α := α) (R := R) r d)
/--
Note:
If we assume an *extra* `[SMul R α]` (which may differ from the scalar action carried by
`SMulZeroClass R α`) together with an arbitrary `[SMul R (Matrix n n α)]`, then the statement is
not true at this level of generality: the `•` on matrices could be any action, unrelated to the
pointwise action on entries.

Here we only use the canonical pointwise scalar action induced by `SMulZeroClass R α` (and hence
the induced actions on functions and matrices). Under these coherent instances, the statement
follows directly from `Matrix.diagonal_smul`.
-/
lemma diagonal_smul_left
    [Zero α] [SMulZeroClass R α] [SMul R α] [DecidableEq n]
    [SMul R (Matrix n n α)]
    (r : R) (d : n → α) :
    Matrix.diagonal (fun i => r • d i) = (r : R) • Matrix.diagonal d := by
  sorry
