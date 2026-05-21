import Mathlib

lemma diag_updateColumn_diag_fixed'''' {α : Type _} {n : Type _}
    [Fintype n] [DecidableEq n] [Zero α]
    (d : n → α) (i : n) :
    Matrix.diag ((Matrix.diagonal d).updateCol i (fun _ => d i)) = d := by
  ext j
  by_cases h : j = i
  · subst h
    simp [Matrix.updateCol]
  · simp [Matrix.updateCol, h]
