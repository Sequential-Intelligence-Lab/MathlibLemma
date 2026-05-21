import Mathlib

lemma diag_eq_iff' {α n} [Zero α] [DecidableEq n] (A B : Matrix n n α) :
    Matrix.diag A = Matrix.diag B ↔ ∀ i, A i i = B i i := by
  constructor
  · intro h i
    exact congrFun h i
  · intro h
    exact funext h
