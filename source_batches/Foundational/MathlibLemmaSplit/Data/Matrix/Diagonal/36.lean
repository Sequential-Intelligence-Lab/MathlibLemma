import Mathlib

lemma diag_injective [Zero α] [DecidableEq n] :
    Function.Injective (diag : Matrix n n α → n → α) := by
  sorry
