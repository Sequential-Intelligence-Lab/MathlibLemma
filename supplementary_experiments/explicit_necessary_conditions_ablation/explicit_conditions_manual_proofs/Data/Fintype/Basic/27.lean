import Mathlib

lemma Fintype.card_prod_left_fixed {α β} [Fintype α] [Fintype β] [Nonempty β] [DecidableEq α] :
    Fintype.card α ≤ Fintype.card (α × β) := by
  classical
  let b : β := Classical.choice ‹Nonempty β›
  let f : α → α × β := fun a => (a, b)
  exact Fintype.card_le_of_injective f (by intro a c h; exact congrArg Prod.fst h)
