import Mathlib

lemma diag_updateRow_diag [Zero α] {n : Type _} [DecidableEq n] (d : n → α) (i : n) :
    Matrix.diag ((Matrix.diagonal d).updateRow i (Pi.single i (d i))) = d := by
  sorry