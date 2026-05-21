import Mathlib

open Matrix

variable {n : Type _} [DecidableEq n] [Fintype n]
variable {α : Type _} [AddMonoidWithOne α]

lemma diag_natCast (k : ℕ) :
    Matrix.diagonal (fun _ : n => (k : α))
      = Matrix.diagonal (fun _ : n => (k : α)) := by
  sorry