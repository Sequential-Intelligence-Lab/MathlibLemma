import Mathlib

lemma diagonal_smul_right [Zero α] [SMulZeroClass R α] [DecidableEq n]
    (r : R) (d : n → α) :
    diagonal (fun i => d i • r) = diagonal d • (r : Matrix n n α) := by
  sorry
