import Mathlib

lemma Fintype.card_prod_left_fixed {α β} [Fintype α] [Fintype β] [Nonempty β] [DecidableEq α] :
    Fintype.card α ≤ Fintype.card (α × β) := by
  sorry