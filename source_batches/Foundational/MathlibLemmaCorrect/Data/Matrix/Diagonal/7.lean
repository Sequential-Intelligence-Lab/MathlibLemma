import Mathlib

lemma diagonal_eq_scalar [Zero α] [DecidableEq n] (a : α) :
    diagonal (fun _ : n => a) = Matrix.scalar n a := by
  sorry
