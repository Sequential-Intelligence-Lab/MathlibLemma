import Mathlib

lemma diagonal_inj' {n α : Type _} [DecidableEq n] [Zero α] :
    Function.LeftInverse
      (fun (x : n → α) => Matrix.diagonal x)
      (fun (M : Matrix n n α) => fun i => M i i) := by
  sorry