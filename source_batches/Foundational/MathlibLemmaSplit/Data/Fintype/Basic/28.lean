import Mathlib

lemma Fintype.card_prod_right {α β} [Fintype (α × β)] [Nonempty α] [DecidableEq β] :
    Fintype.card β ≤ Fintype.card (α × β) := by
  sorry
