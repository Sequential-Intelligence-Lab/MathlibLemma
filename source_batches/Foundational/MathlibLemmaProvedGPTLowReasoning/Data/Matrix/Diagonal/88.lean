import Mathlib

open Matrix

lemma diag_updateColumn_diag
    {α : Type _} {n : Type _} [DecidableEq n] [Zero α]
    (d : n → α) (i : n) :
    (Matrix.updateCol (Matrix.diagonal d) i (Pi.single i (d i))).diag = d := by
  funext j
  -- Unfold diag: it's just the matrix evaluated at (j, j)
  change Matrix.updateCol (Matrix.diagonal d) i (Pi.single i (d i)) j j = d j
  by_cases hji : j = i
  · subst hji
    -- Now we are at the (i, i) entry of the updated matrix
    simp [Matrix.updateCol, Matrix.diagonal, Matrix.diag, Pi.single]
  · -- Off the updated column: we keep the original diagonal entry
    simp [Matrix.updateCol, Matrix.diagonal, Matrix.diag, hji, Pi.single]