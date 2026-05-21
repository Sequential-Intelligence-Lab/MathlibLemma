import Mathlib

lemma diagonal_inj' {n α : Type _} [DecidableEq n] [Zero α] :
    Function.LeftInverse
      (fun (x : n → α) => Matrix.diagonal x)
      (fun (M : Matrix n n α) => fun i => M i i) := by
  -- This statement is false as written: it asks for `Matrix.diagonal (Matrix.diag M) = M`
  -- for every matrix `M`, which would require all off-diagonal entries of `M` to be zero.
  -- So this one is blocked by a missing hypothesis such as `M.IsDiag`.
  sorry
