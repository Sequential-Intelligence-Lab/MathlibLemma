import Mathlib

lemma diag_updateRow_diag [Zero α] {n : Type _} [DecidableEq n] (d : n → α) (i : n) :
    Matrix.diag ((Matrix.diagonal d).updateRow i (Pi.single i (d i))) = d := by
  simpa using congrArg Matrix.diag (Matrix.diagonal_updateRow_single d i (d i))
