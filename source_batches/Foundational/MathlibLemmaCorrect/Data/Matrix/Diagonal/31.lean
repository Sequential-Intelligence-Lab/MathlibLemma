import Mathlib

lemma diag_scalar [Semiring α] (a : α) :
    diag (Matrix.scalar n a) = fun _ : n => a := by
  sorry
