import Mathlib

lemma diag_updateRow_diag [Zero α] (d : n → α) (i : n) :
    diag (Matrix.diagonal d).updateRow i (Pi.single i (d i)) = d := by
  sorry
