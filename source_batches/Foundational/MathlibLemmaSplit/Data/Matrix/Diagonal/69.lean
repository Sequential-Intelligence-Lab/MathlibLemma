import Mathlib

lemma diag_diagonal_map [Zero α] [Zero β] {f : α → β} (hf : f 0 = 0) (d : n → α) :
    diag ((diagonal d).map f) = fun i => f (d i) := by
  sorry
