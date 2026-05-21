import Mathlib

lemma diag_updateColumn_diag [Zero α] (d : n → α) (i : n) :
    diag (Matrix.diagonal d).updateColumn i (Pi.single i (d i)) = d := by
  sorry
