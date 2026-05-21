import Mathlib

lemma diag_updateRow_self_fix [DecidableEq n] [Zero α] (A : Matrix n n α) (i : n) (r : n → α) :
    Matrix.diag (A.updateRow i r) i = r i := by
  simp [Matrix.diag, Matrix.updateRow_self]
