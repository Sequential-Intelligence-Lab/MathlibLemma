import Mathlib

lemma diag_intCast_fixed_2 {n : Type _} [DecidableEq n] {α : Type _} [Zero α] [AddGroupWithOne α]
    (k : ℤ) :
    (Matrix.diagonal fun _ : n => (k : α)) = fun i j : n => if i = j then (k : α) else 0 := by
  sorry