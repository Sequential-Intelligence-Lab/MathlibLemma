import Mathlib

open Matrix

lemma diagonal_comp_update [Fintype n] [DecidableEq n] [Zero α]
    (d : n → α) (i : n) (a : α) :
    Matrix.diagonal (Function.update d i a) =
      fun j k => if h : j = k then
        (Function.update d i a) j
      else
        0 := by
  sorry