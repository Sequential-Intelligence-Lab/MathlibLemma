import Mathlib

lemma fresh_diag_natCast [Fintype n] [DecidableEq n] [Semiring α] (k : α) :
    Matrix.diagonal (fun _ : n => k) = fun i j : n => if i = j then k else 0 := by
  sorry