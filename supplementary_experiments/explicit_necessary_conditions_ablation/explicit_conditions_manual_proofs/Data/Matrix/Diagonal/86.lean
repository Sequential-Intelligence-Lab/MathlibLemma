import Mathlib

lemma diagonal_comp_update_fixed''
    {n α : Type _} [Zero α] [DecidableEq n]
    (d : n → α) (i : n) (a : α) :
    Matrix.diagonal (Function.update d i a) =
      Matrix.diagonal (fun j => if h : j = i then a else d j) := by
  congr
  funext j
  by_cases hji : j = i
  · simp [Function.update, hji]
  · simp [Function.update, hji]
