import Mathlib

lemma diagonal_comp_update [Zero α] [DecidableEq n]
    (d : n → α) (i : n) (a : α) :
    diagonal (Function.update d i a) =
      (diagonal d).updateColumn i (Pi.single i a) := by
  sorry
