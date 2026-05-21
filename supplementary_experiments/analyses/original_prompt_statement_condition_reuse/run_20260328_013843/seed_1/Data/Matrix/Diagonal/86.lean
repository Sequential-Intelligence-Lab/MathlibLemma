import Mathlib

lemma diagonal_comp_update
    [Fintype n] [DecidableEq n] [Zero α]
    (d : n → α) (i : n) (a : α) :
    Matrix.diagonal (Function.update d i a) =
      Matrix.updateColumn (Matrix.diagonal d) i (Pi.single i a) := by
  sorry