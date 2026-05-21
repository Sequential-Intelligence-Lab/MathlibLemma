import Mathlib

lemma diag_eq_iff [Zero α] [DecidableEq n] (A B : Matrix n n α) :
    Matrix.diag A = Matrix.diag B ↔ ∀ i, A i i = B i i := by
  constructor
  · intro h i
    simpa [Matrix.diag] using congrArg (fun f : n → α => f i) h
  · intro h
    funext i
    simpa [Matrix.diag] using h i
