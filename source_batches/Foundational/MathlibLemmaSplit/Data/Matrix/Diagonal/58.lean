import Mathlib

lemma diagonal_smul_left [Zero α] [SMulZeroClass R α] [DecidableEq n]
    (r : R) (d : n → α) :
    diagonal (fun i => r • d i) = (r : Matrix n n α) • diagonal d := by
  sorry
